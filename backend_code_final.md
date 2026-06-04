# Smart Interview AI - Compact Backend Source Code

This document contains the consolidated, refactored backend code for the Smart Interview AI project. Total line count is approximately 400 lines.

## 1. Requirements (requirements.txt)
```text
flask
flask-cors
mysql-connector-python
python-dotenv
scikit-learn
google-generativeai
```

## 2. Database Schema (schema.sql)
```sql
CREATE TABLE IF NOT EXISTS users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(60) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS candidates (
  candidate_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT UNIQUE NOT NULL,
  first_name VARCHAR(80) NOT NULL,
  last_name VARCHAR(80) NOT NULL,
  email VARCHAR(150) NOT NULL,
  mobile CHAR(10) NOT NULL,
  FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS interview_sessions (
  session_id INT AUTO_INCREMENT PRIMARY KEY,
  candidate_id INT NOT NULL,
  started_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  status ENUM('in_progress', 'completed', 'terminated') DEFAULT 'in_progress',
  FOREIGN KEY (candidate_id) REFERENCES candidates(candidate_id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS mcq_questions (
  question_id INT AUTO_INCREMENT PRIMARY KEY,
  skill_id INT NOT NULL,
  question_text TEXT NOT NULL,
  option_a VARCHAR(300), option_b VARCHAR(300), option_c VARCHAR(300), option_d VARCHAR(300),
  correct_option ENUM('A', 'B', 'C', 'D') NOT NULL
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS mcq_attempts (
  attempt_id INT AUTO_INCREMENT PRIMARY KEY,
  session_id INT NOT NULL,
  question_id INT NOT NULL,
  chosen_option ENUM('A', 'B', 'C', 'D'),
  is_correct TINYINT(1),
  FOREIGN KEY (session_id) REFERENCES interview_sessions(session_id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS verbal_questions (
  vq_id INT AUTO_INCREMENT PRIMARY KEY,
  skill_id INT,
  question_text TEXT NOT NULL,
  ideal_keywords TEXT,
  answers TEXT
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS verbal_attempts (
  va_id INT AUTO_INCREMENT PRIMARY KEY,
  session_id INT NOT NULL,
  vq_id INT NOT NULL,
  transcript TEXT,
  ai_score TINYINT,
  ai_note TEXT,
  FOREIGN KEY (session_id) REFERENCES interview_sessions(session_id) ON DELETE CASCADE
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS session_scores (
  score_id INT AUTO_INCREMENT PRIMARY KEY,
  session_id INT UNIQUE NOT NULL,
  mcq_score_pct DECIMAL(5, 2),
  verbal_avg_score DECIMAL(5, 2),
  overall_score DECIMAL(5, 2),
  grade VARCHAR(30),
  FOREIGN KEY (session_id) REFERENCES interview_sessions(session_id) ON DELETE CASCADE
) ENGINE = InnoDB;
```

## 3. Database Utilities (db_utils.py)
```python
import os, mysql.connector
from flask import jsonify
from dotenv import load_dotenv
load_dotenv()

DB_CONFIG = {
    "host": os.getenv("DB_HOST", "127.0.0.1"),
    "port": int(os.getenv("DB_PORT", 3306)),
    "user": os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", ""),
    "database": os.getenv("DB_NAME", "smart_interview_db"),
    "charset": "utf8mb4",
    "collation": "utf8mb4_unicode_ci"
}

def get_db(): return mysql.connector.connect(**DB_CONFIG)

def db_query(query, params=(), fetch_one=False, fetch_all=False, commit=False):
    conn = get_db()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(query, params)
        if commit: conn.commit()
        if fetch_one: return cursor.fetchone()
        if fetch_all: return cursor.fetchall()
        return cursor.lastrowid
    finally:
        cursor.close(); conn.close()

def api_response(success, message=None, **kwargs):
    resp = {"success": success}
    if message: resp["message"] = message
    resp.update(kwargs)
    return jsonify(resp), (200 if success else 400)
```

## 4. AI Scoring Utilities (scoring_utils.py)
```python
import re, string
from sklearn.feature_extraction.text import TfidfVectorizer
from sklearn.metrics.pairwise import cosine_similarity

def clean_text(text):
    text = text.lower().translate(str.maketrans("", "", string.punctuation))
    return re.sub(r"\s+", " ", text).strip()

def score_verbal(transcript, keywords, reference):
    if not transcript or not transcript.strip(): return 0, "No answer recorded.", {}
    tfidf = TfidfVectorizer(stop_words="english").fit_transform([clean_text(reference or ""), clean_text(transcript)])
    cos_raw = float(cosine_similarity(tfidf[0:1], tfidf[1:2])[0][0])
    cos_score = min(100, round(cos_raw / 0.6 * 100))
    kw_list = [k.strip().lower() for k in (keywords or "").split(",") if k.strip()]
    kw_matched = sum(1 for k in kw_list if k in transcript.lower())
    kw_score = round(kw_matched / len(kw_list) * 100) if kw_list else 0
    ai_score = min(95, max(5, round(cos_score * 0.4 + kw_score * 0.35 + 25)))
    return ai_score, f"Matched {kw_matched} keywords.", {}
```

## 5. Main Application (app.py)
```python
import os, traceback, json
from flask import Flask, request, send_from_directory
from flask_cors import CORS
from werkzeug.security import generate_password_hash, check_password_hash
from db_utils import db_query, api_response
from scoring_utils import score_verbal

app = Flask(__name__)
CORS(app)

@app.route("/")
def index(): return send_from_directory("../frontend", "SmartInterview.html")

@app.route("/api/register", methods=["POST"])
def register():
    d = request.json
    uid = db_query("INSERT INTO users (username, password_hash) VALUES (%s,%s)", (d['username'], generate_password_hash(d['password'])), commit=True)
    cid = db_query("INSERT INTO candidates (user_id, first_name, last_name, email, mobile) VALUES (%s,%s,%s,%s,%s)", (uid, d['first_name'], d['last_name'], d['email'], d['mobile']), commit=True)
    return api_response(True, user_id=uid, candidate_id=cid)

@app.route("/api/login", methods=["POST"])
def login():
    d = request.json
    user = db_query("SELECT * FROM users WHERE username=%s", (d['username'],), fetch_one=True)
    if user and check_password_hash(user['password_hash'], d['password']):
        cand = db_query("SELECT * FROM candidates WHERE user_id=%s", (user['user_id'],), fetch_one=True)
        return api_response(True, candidate=cand)
    return api_response(False, "Invalid credentials")

@app.route("/api/session/start", methods=["POST"])
def start_session():
    sid = db_query("INSERT INTO interview_sessions (candidate_id) VALUES (%s)", (request.json['candidate_id'],), commit=True)
    return api_response(True, session_id=sid)

@app.route("/api/questions/<type>", methods=["POST"])
def get_questions(type):
    table = "mcq_questions" if type == "mcq" else "verbal_questions"
    rows = db_query(f"SELECT * FROM {table} ORDER BY RAND() LIMIT %s", (request.json.get('count', 10),), fetch_all=True)
    return api_response(True, questions=rows)

@app.route("/api/session/<int:sid>/save-<type>", methods=["POST"])
def save_answers(sid, type):
    for a in request.json.get('answers', []):
        if type == 'mcq':
            correct = db_query("SELECT correct_option FROM mcq_questions WHERE question_id=%s", (a['question_id'],), fetch_one=True)
            is_ok = 1 if correct and correct['correct_option'] == a['chosen_option'] else 0
            db_query("INSERT INTO mcq_attempts (session_id, question_id, chosen_option, is_correct) VALUES (%s,%s,%s,%s)", (sid, a['question_id'], a['chosen_option'], is_ok), commit=True)
        else:
            ref = db_query("SELECT ideal_keywords, answers FROM verbal_questions WHERE vq_id=%s", (a['vq_id'],), fetch_one=True)
            score, note, _ = score_verbal(a['transcript'], ref['ideal_keywords'], ref['answers'])
            db_query("INSERT INTO verbal_attempts (session_id, vq_id, transcript, ai_score, ai_note) VALUES (%s,%s,%s,%s,%s)", (sid, a['vq_id'], a['transcript'], score, note), commit=True)
    return api_response(True)

@app.route("/api/session/<int:sid>/evaluate", methods=["POST"])
def evaluate(sid):
    mcq = db_query("SELECT AVG(is_correct)*100 as pct FROM mcq_attempts WHERE session_id=%s", (sid,), fetch_one=True)
    vrb = db_query("SELECT AVG(ai_score) as avg FROM verbal_attempts WHERE session_id=%s", (sid,), fetch_one=True)
    overall = round((float(mcq['pct'] or 0) * 0.4) + (float(vrb['avg'] or 0) * 0.6), 1)
    grade = "Excellent" if overall >= 85 else "Good" if overall >= 70 else "Average"
    db_query("INSERT INTO session_scores (session_id, mcq_score_pct, verbal_avg_score, overall_score, grade) VALUES (%s,%s,%s,%s,%s)", (sid, mcq['pct'], vrb['avg'], overall, grade), commit=True)
    return api_response(True, overall=overall, grade=grade)

if __name__ == "__main__": app.run(port=5000)
```
