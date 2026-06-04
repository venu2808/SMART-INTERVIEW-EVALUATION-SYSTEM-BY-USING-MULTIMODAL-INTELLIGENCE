# Smart Interview Project - Full Frontend Code

This file contains the complete frontend source code for the Smart Interview Evaluation System, including the candidate portal, admin dashboard, and global styles.

---

## 1. Candidate Interview Portal (`frontend/SmartInterview.html`)
```html
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>SmartInterview.AI — Powered by Flask + MySQL</title>
  <meta name="description"
    content="AI-powered smart interview system: register, take MCQ + verbal rounds, get scored — all stored in MySQL." />
  <link href="/public/fonts/fonts.css" rel="stylesheet" />
  <script src="/public/js/tf.min.js"></script>
  <script src="/public/js/coco-ssd.min.js"></script>
  <!-- face-api.js loaded dynamically when needed for faster startup -->
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0
    }

    :root {
      --bg: #07090f;
      --s1: #0d1117;
      --s2: #141b26;
      --s3: #1c2535;
      --b1: rgba(255, 255, 255, 0.06);
      --b2: rgba(255, 255, 255, 0.12);
      --ac: #38bdf8;
      --ac2: #818cf8;
      --ok: #34d399;
      --warn: #fbbf24;
      --bad: #f87171;
      --tx: #eef2ff;
      --mu: #7c8db5;
    }

    body {
      font-family: 'Inter', sans-serif;
      background: var(--bg);
      color: var(--tx);
      min-height: 100vh;
      overflow-x: hidden;
      font-size: 15px;
      line-height: 1.6;
      -webkit-font-smoothing: antialiased;
      -moz-osx-font-smoothing: grayscale
    }

    body::before {
      content: '';
      position: fixed;
      inset: 0;
      z-index: 0;
      pointer-events: none;
      background:
        radial-gradient(ellipse 70% 50% at 10% 20%, rgba(56, 189, 248, .08) 0%, transparent 60%),
        radial-gradient(ellipse 50% 50% at 90% 80%, rgba(129, 140, 248, .07) 0%, transparent 60%)
    }

    /* PAGES */
    .pg {
      display: none;
      position: relative;
      z-index: 1;
      min-height: 100vh;
      padding: 1.5rem 1rem;
      align-items: center;
      justify-content: center;
      flex-direction: column
    }

    .pg.on {
      display: flex
    }

    @keyframes fadeUp {
      from {
        opacity: 0;
        transform: translateY(16px)
      }

      to {
        opacity: 1;
        transform: translateY(0)
      }
    }

    /* CARD */
    .card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 22px;
      padding: 2.2rem;
      width: 100%;
      max-width: 620px;
      position: relative;
      overflow: hidden;
      animation: fadeUp .4s ease both;
      box-shadow: 0 16px 48px rgba(0, 0, 0, .35)
    }

    .card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 1px;
      background: linear-gradient(90deg, transparent, rgba(56, 189, 248, .4), transparent)
    }

    .card.wide {
      max-width: 800px
    }

    /* LOGO */
    .logo {
      display: flex;
      align-items: center;
      gap: .6rem;
      margin-bottom: 1.5rem
    }

    .logo-ic {
      width: 38px;
      height: 38px;
      background: linear-gradient(135deg, var(--ac), var(--ac2));
      border-radius: 10px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-family: 'Syne', sans-serif;
      font-weight: 800;
      font-size: 13px;
      color: #07090f;
      flex-shrink: 0
    }

    .logo-tx {
      font-family: 'Syne', sans-serif;
      font-weight: 700;
      font-size: 1rem;
      background: linear-gradient(90deg, var(--ac), var(--ac2));
      -webkit-background-clip: text;
      background-clip: text;
      -webkit-text-fill-color: transparent
    }

    .badge {
      display: inline-flex;
      align-items: center;
      gap: 4px;
      background: rgba(52, 211, 153, .08);
      border: 1px solid rgba(52, 211, 153, .25);
      color: var(--ok);
      font-size: .72rem;
      padding: .18rem .7rem;
      border-radius: 99px;
      font-weight: 600;
      margin-bottom: .9rem
    }

    /* STEP BAR */
    .sbar {
      display: flex;
      gap: 4px;
      margin-bottom: 1.5rem
    }

    .sb {
      height: 3px;
      flex: 1;
      border-radius: 99px;
      background: var(--b2);
      transition: .3s
    }

    .sb.done {
      background: var(--ac)
    }

    .sb.act {
      background: linear-gradient(90deg, var(--ac), var(--ac2))
    }

    h2 {
      font-family: 'Syne', sans-serif;
      font-size: 1.55rem;
      font-weight: 700;
      margin-bottom: .4rem;
      letter-spacing: -0.01em
    }

    .sub {
      color: var(--mu);
      font-size: .9rem;
      margin-bottom: 1.3rem;
      line-height: 1.6
    }

    .sec-lbl {
      font-size: .68rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: .12em;
      color: var(--ac);
      margin: 1rem 0 .4rem
    }

    .r2 {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: .75rem;
      margin-bottom: .75rem
    }

    .fw {
      margin-bottom: .75rem
    }

    label {
      display: block;
      font-size: .82rem;
      color: var(--mu);
      margin-bottom: .3rem;
      font-weight: 600
    }

    input[type=text],
    input[type=email],
    input[type=tel],
    input[type=number],
    input[type=password] {
      width: 100%;
      background: var(--s2);
      border: 1px solid var(--b2);
      border-radius: 9px;
      padding: .7rem 1rem;
      color: var(--tx);
      font-size: .92rem;
      font-family: 'Inter', sans-serif;
      outline: none;
      transition: .2s
    }

    input:focus {
      border-color: var(--ac);
      box-shadow: 0 0 0 3px rgba(56, 189, 248, .1)
    }

    input.err-inp {
      border-color: var(--bad) !important
    }

    /* BUTTONS */
    .btn {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: .4rem;
      background: linear-gradient(135deg, var(--ac), var(--ac2));
      color: #07090f;
      border: none;
      border-radius: 10px;
      padding: .78rem 1.6rem;
      font-size: .95rem;
      font-weight: 700;
      font-family: 'Inter', sans-serif;
      cursor: pointer;
      width: 100%;
      margin-top: .5rem;
      transition: .2s
    }

    .btn:hover:not(:disabled) {
      transform: translateY(-2px);
      box-shadow: 0 8px 24px rgba(56, 189, 248, .3)
    }

    .btn:disabled {
      opacity: .35;
      cursor: not-allowed;
      transform: none;
      box-shadow: none
    }

    .btn-sec {
      background: transparent;
      border: 1px solid var(--b2);
      color: var(--mu)
    }

    .btn-sec:hover:not(:disabled) {
      border-color: var(--ac);
      color: var(--ac);
      box-shadow: none;
      transform: none
    }

    .btn-hist {
      background: linear-gradient(135deg, #8b5cf6, #6d28d9);
      color: #fff
    }

    .btn-hist:hover:not(:disabled) {
      box-shadow: 0 8px 24px rgba(139, 92, 246, .35)
    }

    /* Previous Scores Page */
    .prev-wrap {
      width: 100%;
      max-width: 800px;
      animation: fadeUp .4s ease both
    }

    .prev-hdr {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1.5rem
    }

    .prev-hdr h2 {
      font-family: 'Syne', sans-serif
    }

    .ses-card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 16px;
      padding: 1.5rem;
      margin-bottom: 1.2rem;
      position: relative;
      overflow: hidden
    }

    .ses-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 2px;
      background: linear-gradient(90deg, var(--ac), var(--ac2))
    }

    .ses-top {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 1rem;
      flex-wrap: wrap;
      gap: .5rem
    }

    .ses-score {
      font-size: 2rem;
      font-weight: 800;
      font-family: 'Syne', sans-serif
    }

    .ses-grade {
      display: inline-block;
      padding: .25rem .8rem;
      border-radius: 99px;
      font-size: .75rem;
      font-weight: 700
    }

    .ses-meta {
      font-size: .78rem;
      color: var(--mu)
    }

    .ses-skills {
      display: flex;
      flex-wrap: wrap;
      gap: .5rem;
      margin: .8rem 0
    }

    .ses-sk {
      background: var(--s2);
      border: 1px solid var(--b2);
      border-radius: 8px;
      padding: .3rem .7rem;
      font-size: .75rem
    }

    .ses-sk b {
      color: var(--ac)
    }

    .ses-toggle {
      background: var(--s2);
      border: 1px solid var(--b2);
      color: var(--mu);
      border-radius: 8px;
      padding: .4rem 1rem;
      font-size: .8rem;
      cursor: pointer;
      transition: .2s;
      margin-top: .5rem
    }

    .ses-toggle:hover {
      border-color: var(--ac);
      color: var(--ac)
    }

    .ses-details {
      display: none;
      margin-top: 1rem;
      padding-top: 1rem;
      border-top: 1px solid var(--b1)
    }

    .ses-details.open {
      display: block
    }

    .sd-sect {
      margin-bottom: 1rem
    }

    .sd-sect h4 {
      font-size: .85rem;
      color: var(--ac);
      margin-bottom: .5rem;
      font-family: 'Syne', sans-serif
    }

    .sd-item {
      background: var(--s2);
      border-radius: 8px;
      padding: .7rem;
      margin-bottom: .4rem;
      font-size: .82rem
    }

    .sd-item small {
      color: var(--mu)
    }

    .no-hist {
      text-align: center;
      color: var(--mu);
      padding: 3rem 1rem;
      font-size: 1rem
    }

    .btn-sm {
      padding: .42rem 1rem;
      font-size: .8rem;
      width: auto;
      margin-top: 0
    }

    .brow {
      display: flex;
      gap: .6rem;
      margin-top: .8rem
    }

    /* MESSAGE */
    .msg {
      font-size: .8rem;
      margin-top: .4rem;
      padding: .5rem .8rem;
      border-radius: 7px;
      display: none
    }

    .msg.on {
      display: block
    }

    .msg.err {
      background: rgba(248, 113, 113, .1);
      border: 1px solid rgba(248, 113, 113, .3);
      color: var(--bad)
    }

    .msg.ok {
      background: rgba(52, 211, 153, .08);
      border: 1px solid rgba(52, 211, 153, .25);
      color: var(--ok)
    }

    /* CHIPS */
    .chips {
      display: flex;
      flex-wrap: wrap;
      gap: .4rem;
      margin-bottom: .4rem
    }

    .chip {
      background: var(--s2);
      border: 1px solid var(--b2);
      border-radius: 8px;
      padding: .38rem .65rem;
      font-size: .78rem;
      cursor: pointer;
      transition: .2s;
      user-select: none
    }

    .chip:hover {
      border-color: var(--mu)
    }

    .chip.on {
      background: rgba(56, 189, 248, .12);
      border-color: var(--ac);
      color: var(--ac);
      font-weight: 600
    }

    /* SELECT */
    select {
      background: var(--s3);
      border: 1px solid var(--b2);
      color: var(--tx);
      border-radius: 7px;
      padding: .3rem .7rem;
      font-size: .82rem;
      font-family: inherit;
      cursor: pointer;
      outline: none
    }

    select:focus {
      border-color: var(--ac)
    }

    .lvr {
      display: flex;
      align-items: center;
      justify-content: space-between;
      background: var(--s2);
      border: 1px solid var(--b1);
      border-radius: 9px;
      padding: .6rem .95rem;
      margin-bottom: .4rem
    }

    .lvr span {
      font-size: .88rem;
      font-weight: 500
    }

    /* RADIO opts */
    .radios {
      display: flex;
      gap: .6rem;
      margin-bottom: .75rem
    }

    .ropt {
      flex: 1;
      background: var(--s2);
      border: 1px solid var(--b2);
      border-radius: 9px;
      padding: .65rem;
      cursor: pointer;
      text-align: center;
      font-size: .83rem;
      transition: .2s;
      user-select: none
    }

    .ropt.on {
      background: rgba(56, 189, 248, .1);
      border-color: var(--ac);
      color: var(--ac);
      font-weight: 600
    }

    /* PROJECT ENTRY */
    .pe {
      background: var(--s2);
      border: 1px solid var(--b1);
      border-radius: 10px;
      padding: .9rem;
      margin-bottom: .6rem;
      position: relative
    }

    .rmbtn {
      position: absolute;
      top: .5rem;
      right: .5rem;
      background: rgba(248, 113, 113, .1);
      border: 1px solid rgba(248, 113, 113, .25);
      color: var(--bad);
      border-radius: 6px;
      padding: .15rem .5rem;
      cursor: pointer;
      font-size: .72rem;
      font-family: inherit
    }

    /* RESUME */
    .resume {
      background: #fff;
      color: #111;
      border-radius: 12px;
      padding: 1.9rem 2.2rem;
      font-family: 'Georgia', serif;
      line-height: 1.55;
      font-size: .86rem
    }

    .rn {
      font-size: 1.7rem;
      font-weight: 700;
      color: #0a1628;
      margin-bottom: .1rem
    }

    .rc {
      font-size: .78rem;
      color: #555;
      display: flex;
      flex-wrap: wrap;
      gap: 0 .8rem;
      margin-bottom: .15rem
    }

    .rc span {
      padding-left: .8rem;
      position: relative
    }

    .rc span::before {
      content: '·';
      position: absolute;
      left: 0
    }

    .rc span:first-child {
      padding-left: 0
    }

    .rc span:first-child::before {
      display: none
    }

    hr.rd {
      border: none;
      border-top: 2px solid #0a1628;
      margin: .4rem 0
    }

    .rs {
      font-size: .72rem;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: .09em;
      color: #0a1628;
      margin: .75rem 0 .3rem
    }

    .rsk {
      font-size: .81rem;
      margin-bottom: .2rem
    }

    .rp {
      margin-bottom: .45rem;
      font-size: .81rem
    }

    .rp b {
      display: block;
      color: #0a1628;
      margin-bottom: .06rem
    }

    /* PERMISSION */
    .perm-box {
      background: rgba(56, 189, 248, .04);
      border: 1px solid rgba(56, 189, 248, .12);
      border-radius: 10px;
      padding: .95rem 1.1rem;
      margin-bottom: .95rem;
      font-size: .83rem;
      color: var(--mu);
      line-height: 1.8
    }

    .perm-box strong {
      color: var(--tx)
    }

    #vid-prev {
      width: 100%;
      border-radius: 10px;
      background: #0a0e18;
      aspect-ratio: 16/9;
      object-fit: cover;
      margin-bottom: .85rem;
      border: 1px solid var(--b1)
    }

    #cam-st {
      font-size: .82rem;
      margin-bottom: .8rem;
      color: var(--warn)
    }

    /* ══ MCQ ══ */
    #pg-mcq {
      justify-content: flex-start;
      align-items: center;
      padding: 1.5rem 1rem
    }

    .mcq-wrap {
      width: 100%;
      max-width: 800px;
      display: flex;
      flex-direction: column;
      gap: 14px
    }

    .mcq-header {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 18px;
      padding: 1.2rem 1.6rem;
      display: flex;
      justify-content: space-between;
      align-items: center
    }

    .mcq-header h2 {
      margin: 0;
      font-size: 1.1rem
    }

    .mcq-prog-tx {
      font-size: .78rem;
      color: var(--mu);
      text-align: right
    }

    .mcq-bar {
      height: 4px;
      background: var(--s3);
      border-radius: 2px;
      overflow: hidden;
      margin-top: .5rem;
      flex: 1;
      margin-left: 1rem
    }

    .mcq-bf {
      height: 100%;
      background: linear-gradient(90deg, var(--ac), var(--ac2));
      border-radius: 2px;
      transition: .4s
    }

    .mcq-body {
      display: grid;
      grid-template-columns: 1fr 200px;
      gap: 14px;
      align-items: start
    }

    .mcq-main {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 18px;
      padding: 1.5rem 1.8rem
    }

    .skill-pill {
      display: inline-block;
      background: rgba(56, 189, 248, .12);
      border: 1px solid rgba(56, 189, 248, .28);
      color: var(--ac);
      font-size: .7rem;
      padding: .2rem .75rem;
      border-radius: 99px;
      font-weight: 600;
      margin-bottom: .75rem
    }

    .mcq-q {
      font-family: 'Syne', sans-serif;
      font-size: 1rem;
      font-weight: 700;
      line-height: 1.6;
      margin-bottom: 1rem;
      padding-left: .75rem;
      border-left: 3px solid var(--ac);
      white-space: normal;
      word-wrap: break-word
    }

    .cheat-alert {
      position: fixed;
      top: 0;
      left: 0;
      right: 0;
      z-index: 9998;
      background: rgba(248, 113, 113, .95);
      color: #fff;
      padding: 12px 20px;
      font-size: .9rem;
      font-weight: 700;
      text-align: center;
      animation: fadeUp .3s ease;
      display: none
    }

    .cheat-alert.on {
      display: block
    }

    .mcq-opts {
      display: flex;
      flex-direction: column;
      gap: .45rem
    }

    .mcq-opt {
      background: var(--s2);
      border: 1px solid var(--b2);
      border-radius: 10px;
      padding: .7rem 1rem;
      cursor: pointer;
      display: flex;
      align-items: center;
      gap: .7rem;
      font-size: .87rem;
      transition: .2s;
      user-select: none
    }

    .mcq-opt:hover:not(.locked) {
      border-color: var(--mu);
      background: var(--s3)
    }

    .mcq-opt.sel {
      border-color: var(--ac);
      background: rgba(56, 189, 248, .08);
      color: var(--ac)
    }

    .mcq-opt.ok {
      border-color: var(--ok) !important;
      background: rgba(52, 211, 153, .1) !important;
      color: var(--ok) !important
    }

    .mcq-opt.ng {
      border-color: var(--bad) !important;
      background: rgba(248, 113, 113, .09) !important;
      color: var(--bad) !important
    }

    .oltr {
      width: 25px;
      height: 25px;
      border-radius: 6px;
      background: var(--s3);
      border: 1px solid var(--b2);
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: .75rem;
      font-weight: 700;
      flex-shrink: 0;
      transition: .2s
    }

    .mcq-opt.sel .oltr {
      background: var(--ac);
      color: #07090f;
      border-color: var(--ac)
    }

    .mcq-opt.ok .oltr {
      background: var(--ok);
      color: #07090f;
      border-color: var(--ok)
    }

    .mcq-opt.ng .oltr {
      background: var(--bad);
      color: #07090f;
      border-color: var(--bad)
    }

    .mcq-exp {
      background: var(--s2);
      border: 1px solid var(--b1);
      border-radius: 8px;
      padding: .7rem 1rem;
      font-size: .81rem;
      color: var(--mu);
      line-height: 1.6;
      margin-top: .65rem;
      display: none
    }

    .mcq-exp.show {
      display: block
    }

    .mcq-nav {
      display: flex;
      justify-content: flex-end;
      margin-top: .9rem;
      gap: .55rem
    }

    .cam-side {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 14px;
      overflow: hidden
    }

    .cam-hdr {
      padding: .65rem 1rem;
      border-bottom: 1px solid var(--b1);
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-size: .77rem
    }

    .rec-dot {
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background: var(--bad);
      animation: rp 1.2s ease infinite
    }

    @keyframes rp {

      0%,
      100% {
        opacity: 1
      }

      50% {
        opacity: .3
      }
    }

    #mcq-cam {
      width: 100%;
      aspect-ratio: 4/3;
      background: #000;
      object-fit: cover;
      display: block
    }

    .mcq-summary {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 14px;
      padding: 1rem 1.5rem;
      display: flex;
      gap: 1.2rem;
      align-items: center;
      flex-wrap: wrap
    }

    .ms {
      text-align: center;
      flex: 1;
      min-width: 55px
    }

    .ms-n {
      font-family: 'Syne', sans-serif;
      font-size: 1.4rem;
      font-weight: 800
    }

    .ms-l {
      font-size: .66rem;
      color: var(--mu);
      text-transform: uppercase;
      letter-spacing: .06em
    }

    .mcq-timer {
      background: rgba(248, 113, 113, .1);
      border: 1px solid rgba(248, 113, 113, .3);
      color: var(--bad);
      font-size: 1.1rem;
      font-weight: 800;
      padding: .4rem .8rem;
      border-radius: 12px;
      font-family: 'Syne', sans-serif;
      display: flex;
      align-items: center;
      gap: 6px;
      min-width: 80px;
      justify-content: center
    }

    .mcq-timer.warn {
      background: rgba(251, 191, 36, .1);
      border-color: rgba(251, 191, 36, .3);
      color: var(--warn);
      animation: t-blink .8s infinite alternate
    }

    @keyframes t-blink {
      from {
        opacity: 1
      }

      to {
        opacity: .5
      }
    }

    /* ══ VERBAL ══ */
    #pg-iv {
      justify-content: flex-start;
      padding: 0;
      align-items: stretch
    }

    .iv-lay {
      display: grid;
      grid-template-columns: 260px 1fr;
      width: 100%;
      max-width: 1100px;
      margin: 0 auto;
      padding: 20px 16px;
      gap: 16px;
      position: relative;
      z-index: 1;
      align-items: start
    }

    .av-panel {
      display: flex;
      flex-direction: column;
      gap: 12px;
      position: sticky;
      top: 20px
    }

    .av-card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 18px;
      overflow: hidden
    }

    .av-inn {
      position: relative;
      aspect-ratio: 3/4;
      background: linear-gradient(160deg, #131c2e, #090d18);
      overflow: hidden
    }

    .av-inn svg {
      width: 100%;
      height: 100%;
      position: absolute
    }

    .av-inn.tk .av-g {
      animation: nod .85s ease-in-out infinite
    }

    @keyframes nod {

      0%,
      100% {
        transform: translateY(0)
      }

      50% {
        transform: translateY(-2px)
      }
    }

    .np {
      position: absolute;
      bottom: 8px;
      left: 50%;
      transform: translateX(-50%);
      background: rgba(7, 9, 15, .88);
      border: 1px solid var(--b1);
      border-radius: 7px;
      padding: 4px 12px;
      text-align: center;
      white-space: nowrap
    }

    .np b {
      font-size: 11px;
      font-family: 'Syne', sans-serif;
      display: block
    }

    .np span {
      font-size: 9px;
      color: var(--mu)
    }

    .wvs {
      display: flex;
      align-items: center;
      gap: 3px;
      padding: 7px 12px;
      background: var(--s2);
      border-top: 1px solid var(--b1);
      min-height: 34px
    }

    .bv {
      width: 3px;
      border-radius: 2px;
      background: var(--ac);
      height: 5px;
      opacity: .2
    }

    .wvs.on .bv {
      opacity: 1
    }

    .wvs.on .bv:nth-child(1) {
      animation: wb .5s .00s infinite alternate
    }

    .wvs.on .bv:nth-child(2) {
      animation: wb .5s .08s infinite alternate
    }

    .wvs.on .bv:nth-child(3) {
      animation: wb .5s .04s infinite alternate
    }

    .wvs.on .bv:nth-child(4) {
      animation: wb .5s .12s infinite alternate
    }

    .wvs.on .bv:nth-child(5) {
      animation: wb .5s .06s infinite alternate
    }

    .wvs.on .bv:nth-child(6) {
      animation: wb .5s .16s infinite alternate
    }

    @keyframes wb {
      from {
        height: 4px
      }

      to {
        height: 20px
      }
    }

    .wl {
      font-size: 10px;
      color: var(--mu);
      margin-left: 6px
    }

    .prog-card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 13px;
      padding: 13px 15px
    }

    .prog-lbl {
      font-size: .66rem;
      color: var(--mu);
      text-transform: uppercase;
      letter-spacing: .5px;
      margin-bottom: 5px
    }

    .prog-bar {
      width: 100%;
      height: 4px;
      background: var(--s3);
      border-radius: 2px;
      overflow: hidden
    }

    .prog-fill {
      height: 100%;
      background: linear-gradient(90deg, var(--ac), var(--ac2));
      border-radius: 2px;
      transition: width .5s
    }

    .prog-nums {
      display: flex;
      justify-content: space-between;
      margin-top: 4px;
      font-size: 10px;
      color: var(--mu)
    }

    .iv-right {
      display: flex;
      flex-direction: column;
      gap: 12px
    }

    .q-card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 14px;
      padding: 18px 22px;
      border-left: 4px solid var(--ac)
    }

    .q-lbl {
      font-size: .66rem;
      color: var(--ac);
      text-transform: uppercase;
      letter-spacing: 1px;
      font-weight: 700;
      margin-bottom: 6px
    }

    #q-txt {
      font-family: 'Syne', sans-serif;
      font-size: 1rem;
      font-weight: 600;
      line-height: 1.65;
      min-height: 44px
    }

    #q-txt.typing::after {
      content: '|';
      animation: blink .7s step-end infinite;
      color: var(--ac)
    }

    @keyframes blink {

      0%,
      100% {
        opacity: 1
      }

      50% {
        opacity: 0
      }
    }

    .cam-card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 14px;
      overflow: hidden
    }

    .cam-card-hdr {
      padding: 10px 14px;
      border-bottom: 1px solid var(--b1);
      display: flex;
      justify-content: space-between;
      align-items: center;
      font-size: 11px;
      font-weight: 500
    }

    .rdot {
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background: var(--mu)
    }

    .rdot.live {
      background: var(--bad);
      animation: rp 1.2s ease infinite
    }

    #cv {
      width: 100%;
      aspect-ratio: 16/9;
      background: #000;
      display: block;
      object-fit: cover
    }

    .txb {
      background: var(--s2);
      border: 1px solid var(--b1);
      border-radius: 6px;
      padding: 7px 10px;
      font-size: 11px;
      color: var(--mu);
      font-style: italic;
      min-height: 30px;
      margin: 8px;
      line-height: 1.5
    }

    .ctrl {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 13px;
      padding: 11px 15px;
      display: flex;
      gap: 7px;
      flex-wrap: wrap;
      align-items: center
    }

    .ib {
      border: 1px solid var(--b2);
      background: var(--s2);
      color: var(--tx);
      font-family: 'Inter', sans-serif;
      font-size: 11px;
      font-weight: 500;
      padding: 6px 13px;
      border-radius: 8px;
      cursor: pointer;
      transition: .15s;
      white-space: nowrap
    }

    .ib:hover:not(:disabled) {
      background: rgba(255, 255, 255, .05)
    }

    .ib:disabled {
      opacity: .3;
      cursor: not-allowed
    }

    .ib-pr {
      background: linear-gradient(135deg, var(--ac), var(--ac2));
      color: #07090f;
      border: none;
      font-weight: 700
    }

    .ib-pr:hover:not(:disabled) {
      box-shadow: 0 5px 16px rgba(56, 189, 248, .2);
      transform: translateY(-1px)
    }

    .ib-rc {
      color: var(--ok);
      border-color: rgba(52, 211, 153, .28)
    }

    .ib-st {
      color: var(--bad);
      border-color: rgba(248, 113, 113, .28)
    }

    .ib-nx {
      color: var(--ac2);
      border-color: rgba(129, 140, 248, .28)
    }

    .sp {
      flex: 1
    }

    .tmr {
      font-size: 11px;
      color: var(--mu);
      font-variant-numeric: tabular-nums
    }

    .ans-card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 13px;
      padding: 14px 18px;
      display: none
    }

    .a-item {
      padding: 8px 0;
      border-bottom: 1px solid var(--b1);
      font-size: 11px;
      line-height: 1.55
    }

    .a-item:last-child {
      border-bottom: none;
      padding-bottom: 0
    }

    .a-item small {
      display: block;
      font-size: 9px;
      color: var(--ac);
      margin-bottom: 2px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: .5px
    }

    /* ══ SCORE ══ */
    #pg-score {
      justify-content: flex-start;
      padding: 2rem 1rem;
      align-items: center
    }

    .sw {
      width: 100%;
      max-width: 760px;
      display: flex;
      flex-direction: column;
      gap: 18px
    }

    .sh {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 22px;
      padding: 2rem 2.2rem;
      text-align: center;
      position: relative;
      overflow: hidden
    }

    .sh::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 1px;
      background: linear-gradient(90deg, transparent, rgba(56, 189, 248, .4), transparent)
    }

    .sh h2 {
      font-family: 'Syne', sans-serif;
      font-size: 1.45rem;
      margin-bottom: .25rem
    }

    .ring-w {
      display: flex;
      flex-direction: column;
      align-items: center;
      margin: 1.1rem 0
    }

    .ring-svg {
      width: 140px;
      height: 140px
    }

    .ring-bg {
      fill: none;
      stroke: var(--s3);
      stroke-width: 10
    }

    .ring-fg {
      fill: none;
      stroke-width: 10;
      stroke-linecap: round;
      transform: rotate(-90deg);
      transform-origin: 50% 50%;
      transition: stroke-dashoffset 1.5s ease
    }

    .ring-n {
      font-family: 'Syne', sans-serif;
      font-size: 2rem;
      font-weight: 800;
      fill: var(--tx)
    }

    .ring-l {
      font-size: .63rem;
      fill: var(--mu)
    }

    .gbadge {
      display: inline-block;
      padding: .3rem 1rem;
      border-radius: 99px;
      font-weight: 700;
      font-size: .84rem;
      margin-top: .4rem
    }

    .sc-card {
      background: var(--s1);
      border: 1px solid var(--b1);
      border-radius: 18px;
      padding: 1.5rem 1.8rem
    }

    .sc-card h3 {
      font-family: 'Syne', sans-serif;
      font-size: 1rem;
      font-weight: 700;
      margin-bottom: 1rem
    }

    .sk-row {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 10px
    }

    .sk-nm {
      font-size: .82rem;
      font-weight: 500;
      min-width: 130px
    }

    .sk-bw {
      flex: 1;
      height: 6px;
      background: var(--s3);
      border-radius: 3px;
      overflow: hidden
    }

    .sk-bf {
      height: 100%;
      border-radius: 3px;
      transition: width 1.2s ease
    }

    .sk-pc {
      font-size: .78rem;
      font-weight: 600;
      min-width: 34px;
      text-align: right
    }

    .fbi {
      display: flex;
      gap: 9px;
      margin-bottom: .8rem;
      align-items: flex-start
    }

    .fbi-ic {
      font-size: 1rem;
      flex-shrink: 0;
      margin-top: 1px
    }

    .fbi-tx {
      font-size: .82rem;
      color: var(--mu);
      line-height: 1.6
    }

    .fbi-tx strong {
      color: var(--tx)
    }

    .mcq-item {
      padding: .6rem 0;
      border-bottom: 1px solid var(--b1);
      font-size: .8rem;
      line-height: 1.55
    }

    .mcq-item:last-child {
      border-bottom: none;
      padding-bottom: 0
    }

    .mcq-item .qi {
      color: var(--mu);
      margin-bottom: .2rem
    }

    .qa-row {
      display: flex;
      gap: 5px;
      align-items: flex-start;
      margin-top: .2rem;
      flex-wrap: wrap
    }

    .qa-chip {
      font-size: .72rem;
      padding: .13rem .5rem;
      border-radius: 5px;
      font-weight: 600;
      white-space: nowrap
    }

    .chip-ok {
      background: rgba(52, 211, 153, .15);
      color: var(--ok);
      border: 1px solid rgba(52, 211, 153, .3)
    }

    .chip-bad {
      background: rgba(248, 113, 113, .12);
      color: var(--bad);
      border: 1px solid rgba(248, 113, 113, .3)
    }

    .verb-item {
      background: var(--s2);
      border: 1px solid var(--b1);
      border-radius: 9px;
      padding: .85rem 1rem;
      margin-bottom: .6rem
    }

    .verb-q {
      font-size: .8rem;
      font-weight: 600;
      margin-bottom: .3rem
    }

    .verb-ans {
      font-size: .77rem;
      color: var(--mu);
      line-height: 1.5;
      margin-bottom: .35rem;
      font-style: italic
    }

    .verb-pill {
      font-size: .71rem;
      font-weight: 700;
      padding: .13rem .6rem;
      border-radius: 99px
    }

    .verb-note {
      font-size: .74rem;
      color: var(--mu);
      line-height: 1.45;
      margin-top: .3rem;
      padding-top: .3rem;
      border-top: 1px solid var(--b1)
    }

    /* LOADERS */
    #page-loader {
      position: fixed;
      inset: 0;
      z-index: 9999;
      background: var(--bg);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-direction: column;
      gap: 1rem;
      transition: opacity .5s
    }

    #page-loader.hide {
      opacity: 0;
      pointer-events: none
    }

    .spin {
      width: 42px;
      height: 42px;
      border: 3px solid var(--b2);
      border-top-color: var(--ac);
      border-radius: 50%;
      animation: spin .8s linear infinite
    }

    @keyframes spin {
      to {
        transform: rotate(360deg)
      }
    }

    .ldr-logo {
      font-family: 'Syne', sans-serif;
      font-size: 1.3rem;
      font-weight: 800;
      background: linear-gradient(90deg, var(--ac), var(--ac2));
      -webkit-background-clip: text;
      background-clip: text;
      -webkit-text-fill-color: transparent
    }

    .ldr-sub {
      font-size: .78rem;
      color: var(--mu)
    }

    #eval-loader {
      position: fixed;
      inset: 0;
      z-index: 9999;
      background: var(--bg);
      display: none;
      flex-direction: column;
      align-items: center;
      justify-content: center;
      gap: 1.2rem
    }

    .load-steps {
      display: flex;
      flex-direction: column;
      gap: .4rem;
      width: 280px;
      margin-top: .5rem
    }

    .ls {
      font-size: .78rem;
      color: var(--mu);
      display: flex;
      align-items: center;
      gap: .45rem;
      transition: .3s
    }

    .ls.done {
      color: var(--ok)
    }

    .ls.act {
      color: var(--ac)
    }

    .ld {
      width: 6px;
      height: 6px;
      border-radius: 50%;
      background: currentColor;
      flex-shrink: 0
    }

    ::-webkit-scrollbar {
      width: 5px
    }

    ::-webkit-scrollbar-track {
      background: var(--bg)
    }

    ::-webkit-scrollbar-thumb {
      background: var(--b2);
      border-radius: 3px
    }

    @media(max-width:700px) {
      .r2 {
        grid-template-columns: 1fr
      }

      .iv-lay,
      .mcq-body {
        grid-template-columns: 1fr
      }

      .av-panel {
        position: static
      }

      .card {
        padding: 1.4rem 1.2rem
      }
    }
  </style>
</head>

<body>

  <!-- ══ PAGE LOADER ══ -->
  <div id="page-loader">
    <div class="spin"></div>
    <div class="ldr-logo">SmartInterview.AI</div>
    <div class="ldr-sub">Connecting to database…</div>
  </div>

  <!-- ══ EVAL LOADER ══ -->
  <div id="eval-loader" style="display:none;flex-direction:column">
    <div class="spin"></div>
    <p style="font-family:'Syne',sans-serif;font-size:1rem;font-weight:700;color:var(--tx)">Saving results to Local Database…</p>
    <div class="load-steps">
      <div class="ls" id="ls-0">
        <div class="ld"></div>Saving MCQ answers…
      </div>
      <div class="ls" id="ls-1">
        <div class="ld"></div>Saving verbal transcripts…
      </div>
      <div class="ls" id="ls-2">
        <div class="ld"></div>Keyword scoring from DB…
      </div>
      <div class="ls" id="ls-3">
        <div class="ld"></div>Computing skill scores…
      </div>
      <div class="ls" id="ls-4">
        <div class="ld"></div>Generating report…
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 0 — WELCOME SPLASH (IMAGE)
══════════════════════════════════════ -->
  <div class="pg" id="pg-welcome" style="background-color:#f2f7f9;">
    <div style="position:relative; width:100%; max-width:1000px;">
      <img src="/public/images/welcome.png" alt="Smart Interview Evaluation System" style="width:100%; display:block; border-radius:12px; box-shadow:0 4px 20px rgba(0,0,0,0.1);">
    </div>
    <button onclick="showPg('pg-role')" style="margin-top:1.5rem; padding:0.5rem 2rem; font-size:0.9rem; background:#0b2447; color:#fff; border:none; border-radius:8px; cursor:pointer; font-family:'Inter',sans-serif; letter-spacing:0.5px; transition:0.3s; box-shadow:0 3px 10px rgba(0,0,0,0.2);" onmouseover="this.style.background='#1a3a6b'" onmouseout="this.style.background='#0b2447'">Next →</button>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 0a — ROLE SELECTION
══════════════════════════════════════ -->
  <div class="pg" id="pg-role">
    <div class="card" style="max-width:420px;text-align:center">
      <div class="logo" style="justify-content:center;margin-bottom:2rem">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <h2 style="margin-top:1rem;font-size:1.6rem">Welcome!</h2>
      <p class="sub" style="margin-bottom:2rem">Please select your portal to continue</p>
      <div style="display:flex;flex-direction:column;gap:1.2rem;">
        <button class="btn"
          style="background:var(--s2);border:1px solid var(--ac);color:var(--tx);font-size:1.1rem;padding:1.2rem"
          onclick="showPg('pg-login')">🎓 Candidate Portal</button>
        <button class="btn"
          style="background:var(--s2);border:1px solid var(--b2);color:var(--tx);font-size:1.1rem;padding:1.2rem"
          onclick="showPg('pg-login-admin')">👨‍💼 Admin Portal</button>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 0b — REGISTER
══════════════════════════════════════ -->
  <div class="pg" id="pg-reg">
    <div style="position:fixed; top:2rem; right:2rem; z-index:9999;">
      <button class="btn" onclick="showPg('pg-role')" style="background:var(--ac); color:#fff; border:2px solid #fff; box-shadow:0 0 20px rgba(59,130,246,0.5);">← Back to Roles</button>
    </div>
    <div class="card" style="position:relative;">
      <div style="position:absolute; top:1rem; right:1rem;">
         <button class="btn-sec" onclick="showPg('pg-role')" style="font-size:0.7rem; padding:0.3rem 0.7rem; border-radius:15px;">← Back</button>
      </div>
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <div class="badge" id="db-badge-reg">⏳ Checking database...</div>
      <h2>Create Your Account</h2>
      <p class="sub">Register once — your interview data is saved to the Local Database</p>
      <div class="sbar">
        <div class="sb act"></div>
        <div class="sb"></div>
        <div class="sb"></div>
        <div class="sb"></div>
        <div class="sb"></div>
        <div class="sb"></div>
      </div>

      <div class="r2">
        <div class="fw"><label>First Name *</label><input type="text" id="r-fn" placeholder="e.g. Ravi" /></div>
        <div class="fw"><label>Last Name *</label><input type="text" id="r-ln" placeholder="e.g. Kumar" /></div>
      </div>
      <div class="fw"><label>Email *</label><input type="email" id="r-em" placeholder="ravi@example.com" /></div>
      <div class="fw"><label>Mobile (10 digits) *</label><input type="tel" id="r-mob" placeholder="9876543210"
          maxlength="10" /></div>
      <div class="r2">
        <div class="fw"><label>College</label><input type="text" id="r-col" placeholder="e.g. JNTU Hyderabad" /></div>
        <div class="fw"><label>Degree &amp; Branch</label><input type="text" id="r-deg" placeholder="e.g. B.Tech CSE" />
        </div>
      </div>
      <div class="fw"><label>Graduation Year</label><input type="number" id="r-yr" placeholder="2026" min="2020"
          max="2030" /></div>
      <div style="height:1px;background:var(--b1);margin:.75rem 0"></div>
      <div class="fw"><label>Username *</label><input type="text" id="r-user" placeholder="Choose a username" /></div>
      <div class="fw"><label>Password *</label><input type="password" id="r-pass" placeholder="At least 6 characters" />
      </div>
      <div id="r-msg" class="msg err"></div>
      <button class="btn" id="reg-btn" onclick="doRegister()">Register &amp; Continue →</button>
      <p style="text-align:center;margin-top:.9rem;font-size:.78rem;color:var(--mu)">Already have an account? <span
          style="color:var(--ac);cursor:pointer;font-weight:500" onclick="showPg('pg-login')">Sign in here</span></p>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 0c — CANDIDATE LOGIN
══════════════════════════════════════ -->
  <div class="pg" id="pg-login">
    <div style="position:fixed; top:2rem; right:2rem; z-index:9999;">
      <button class="btn" onclick="showPg('pg-role')" style="background:var(--ac); color:#fff; border:2px solid #fff; box-shadow:0 0 20px rgba(59,130,246,0.5);">← Back to Roles</button>
    </div>
    <div class="card" style="max-width:420px; position:relative;">
      <div style="position:absolute; top:1rem; right:1rem;">
         <button class="btn-sec" onclick="showPg('pg-role')" style="font-size:0.7rem; padding:0.3rem 0.7rem; border-radius:15px;">← Back</button>
      </div>
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <div class="badge" id="db-badge-login">⏳ Checking database...</div>
      <h2>Welcome Back</h2>
      <p class="sub">Sign in to start or continue your interview</p>
      <div class="fw"><label>Username</label><input type="text" id="l-user" placeholder="Your username"
          autocomplete="username" /></div>
      <div class="fw"><label>Password</label><input type="password" id="l-pass" placeholder="Your password"
          autocomplete="current-password" /></div>
      <div id="l-msg" class="msg err"></div>
      <button class="btn" id="login-btn" onclick="doLogin()">Sign In →</button>
      <div style="display:flex;justify-content:space-between;margin-top:.9rem">
        <span style="font-size:.78rem;color:var(--mu);cursor:pointer" onclick="showPg('pg-role')">← Back to Roles</span>
        <span style="font-size:.78rem;color:var(--mu)">No account? <span
            style="color:var(--ac);cursor:pointer;font-weight:500" onclick="showPg('pg-reg')">Register</span></span>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 0d — ADMIN LOGIN
══════════════════════════════════════ -->
  <div class="pg" id="pg-login-admin">
    <div class="card" style="max-width:420px; position:relative;">
      <div style="position:absolute; top:1rem; right:1rem;">
         <button class="btn-sec" onclick="showPg('pg-role')" style="font-size:0.7rem; padding:0.3rem 0.7rem; border-radius:15px;">← Back</button>
      </div>
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">Admin Portal</div>
      </div>
      <h2 style="margin-top:1.5rem">Admin Sign In</h2>
      <p class="sub">Access the dashboard and reports</p>
      <div class="fw"><label>Email</label><input type="email" id="ad-em" placeholder="admin@smartinterview.ai" /></div>
      <div class="fw"><label>Password</label><input type="password" id="ad-pw" placeholder="Admin password" /></div>
      <div id="ad-msg" class="msg err"></div>
      <button class="btn" id="ad-login-btn" onclick="doAdminLogin()">Login to Dashboard →</button>
      <div style="position:fixed; top:2rem; right:2rem; z-index:9999;">
         <button class="btn" onclick="showPg('pg-role')" style="background:var(--ac); color:#fff; border:2px solid #fff; box-shadow:0 0 20px rgba(59,130,246,0.5);">← Back to Roles</button>
      </div>
    </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 0c — WELCOME BACK
══════════════════════════════════════ -->
  <div class="pg" id="pg-welcome-back">
    <div style="position:fixed; top:2rem; right:2rem; z-index:9999;">
      <button class="btn" onclick="showPg('pg-role')" style="background:var(--ac); color:#fff; border:2px solid #fff; box-shadow:0 0 20px rgba(59,130,246,0.5);">← Back to Home</button>
    </div>
    <div class="card" style="max-width:500px;text-align:center; position:relative;">
      <div style="position:absolute; top:1rem; right:1rem;">
         <button class="btn-sec" onclick="showPg('pg-role')" style="font-size:0.7rem; padding:0.3rem 0.7rem; border-radius:15px;">← Home</button>
      </div>
      <div class="logo" style="justify-content:center">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <h2 style="margin-top:1rem">Welcome back, <span id="wb-name"></span>!</h2>
      <p class="sub" style="margin-bottom:2rem">You previously interviewed for roles with the following
        skills:<br><strong id="wb-skills"
          style="color:var(--ac);font-size:1rem;display:block;margin-top:.5rem"></strong></p>
      <div style="display:flex;flex-direction:column;gap:1rem;">
        <button class="btn" onclick="startWithPreviousSkills()">Start Interview with these skills →</button>
        <button class="btn btn-hist" onclick="viewPreviousScores()">📊 View Previous Score</button>
        <button class="btn btn-sec" onclick="showPg('pg-skills')">Update Skills</button>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE — PREVIOUS SCORES
══════════════════════════════════════ -->
  <div class="pg" id="pg-prev-scores">
    <div class="prev-wrap">
      <div class="prev-hdr">
        <h2>📊 Your Interview History</h2>
        <button class="btn btn-sec btn-sm" onclick="showPg('pg-welcome-back')">← Back</button>
      </div>
      <div id="prev-loading" style="text-align:center;color:var(--mu);padding:2rem">⏳ Loading your past results...</div>
      <div id="prev-list"></div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 1 — SKILLS
══════════════════════════════════════ -->
  <div class="pg" id="pg-skills">
    <div style="position:absolute; top:2rem; right:2rem; z-index:100;">
      <button class="btn-sec" onclick="showPg('pg-role')" style="padding:0.5rem 1rem; font-size:0.8rem; border-radius:20px;">← Back to Home</button>
    </div>
    <div class="card wide">
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <div class="sbar">
        <div class="sb done"></div>
        <div class="sb act"></div>
        <div class="sb"></div>
        <div class="sb"></div>
        <div class="sb"></div>
        <div class="sb"></div>
      </div>
      <h2>Select Your Skills</h2>
      <p class="sub">Questions are pulled <strong>randomly from Local Database</strong> for your selected skills</p>
      <div class="badge">🗄️ Skills loaded from database</div>
      <div class="sec-lbl">Programming Languages</div>
      <div class="chips" id="g-prog"></div>
      <div class="sec-lbl">Web &amp; Databases</div>
      <div class="chips" id="g-web"></div>
      <div class="sec-lbl">Data Science &amp; AI</div>
      <div class="chips" id="g-ds"></div>
      <div class="sec-lbl">Tools &amp; Platforms</div>
      <div class="chips" id="g-tools"></div>
      <div class="sec-lbl">CS Theory</div>
      <div class="chips" id="g-theory"></div>
      <div id="s-msg" class="msg err">Please select at least one skill.</div>
      <button class="btn" style="margin-top:1rem" onclick="goToLevels()">Set Proficiency Levels →</button>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 2 — PROFICIENCY
══════════════════════════════════════ -->
  <div class="pg" id="pg-levels">
    <div class="card">
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <div class="sbar">
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb act"></div>
        <div class="sb"></div>
        <div class="sb"></div>
        <div class="sb"></div>
      </div>
      <h2>Proficiency Levels</h2>
      <p class="sub">Questions from MySQL are matched to your level</p>
      <div id="lvl-con"></div>
      <div class="brow">
        <button class="btn btn-sec" onclick="showPg('pg-skills')">← Back</button>
        <button class="btn" onclick="goToProjects()">Projects &amp; Experience →</button>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 3 — PROJECTS
══════════════════════════════════════ -->
  <div class="pg" id="pg-projects">
    <div class="card">
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <div class="sbar">
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb act"></div>
        <div class="sb"></div>
        <div class="sb"></div>
      </div>
      <h2>Projects &amp; Experience</h2>
      <p class="sub">These are saved to the database and discussed during interviews</p>
      <div class="radios">
        <div class="ropt on" id="py" onclick="togProj(true)">Yes, I have projects</div>
        <div class="ropt" id="pn" onclick="togProj(false)">No projects yet</div>
      </div>
      <div id="psec">
        <div id="pl"></div>
        <button class="btn btn-sec btn-sm" onclick="addProj()" style="width:auto;margin-top:0">+ Add Project</button>
      </div>
      <div style="height:1px;background:var(--b1);margin:.8rem 0"></div>
      <div class="fw"><label>Internship / Experience (optional)</label><input type="text" id="p-exp"
          placeholder="e.g. Python Intern at TCS – 2 months" /></div>
      <div class="fw"><label>Career Objective (optional)</label><input type="text" id="p-obj"
          placeholder="e.g. Aspiring full-stack developer" /></div>
      <div class="brow">
        <button class="btn btn-sec" onclick="showPg('pg-levels')">← Back</button>
        <button class="btn" onclick="goToResume()">Generate Resume →</button>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 4 — RESUME
══════════════════════════════════════ -->
  <div class="pg" id="pg-resume">
    <div class="card wide">
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <div class="sbar">
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb act"></div>
        <div class="sb"></div>
      </div>
      <h2>Your Auto-Generated Resume</h2>
      <p class="sub">Saved to the database — reviewed in your verbal round</p>
      <div id="res-out" class="resume"></div>
      <div class="brow" style="margin-top:1rem">
        <button class="btn btn-sec" onclick="showPg('pg-projects')">← Edit</button>
        <button class="btn" onclick="goToPermissions()">Proceed to Setup →</button>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     PAGE 5 — PERMISSIONS
══════════════════════════════════════ -->
  <div class="pg" id="pg-perm">
    <div class="card">
      <div class="logo">
        <div class="logo-ic">SI</div>
        <div class="logo-tx">SmartInterview.AI</div>
      </div>
      <div class="sbar">
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb done"></div>
        <div class="sb act"></div>
      </div>
      <h2>Camera &amp; Microphone Setup</h2>
      <p class="sub">Required for the interview — session is recorded in MySQL</p>
      <video id="vid-prev" autoplay muted playsinline></video>
      <div class="perm-box" style="text-align:left; line-height:1.7;">
        <h3 style="color:var(--ac); margin-bottom:.5rem; font-family:'Syne', sans-serif;">📖 Interview Process & Instructions</h3>
        📋 <strong>Round 1: MCQ Test</strong><br>
        You will answer multiple-choice questions for your selected skills. You have exactly <strong>60 seconds</strong> per question.<br><br>

        🎤 <strong>Round 2: Verbal Interview</strong><br>
        You will speak your answers aloud. The AI will analyze your speech and score your technical depth using a keyword-matching algorithm.<br><br>

        <h3 style="color:var(--bad); margin-bottom:.5rem; margin-top:1rem; font-family:'Syne', sans-serif;">⚠️ Strict AI Proctoring Rules</h3>
        Our AI system <strong>continuously monitors</strong> your video and audio during both rounds. Violations will trigger warnings and automatic termination:<br><br>
        📱 <strong>No Electronic Devices:</strong> If a device is detected for 3 seconds → warning. <strong>3 warnings, 4th time = Terminated.</strong><br>
        👥 <strong>No Multiple Persons:</strong> If another person appears for 3 seconds → warning. <strong>3 warnings, 4th time = Terminated.</strong><br>
        👄 <strong>No Murmuring:</strong> Lip movement when not answering → warning. <strong>3 warnings, 4th time = Terminated.</strong><br>
        👁️ <strong>Keep Eyes on Screen:</strong> Looking away for more than 3 seconds → warning. <strong>2 warnings, 3rd time = Terminated.</strong><br>
        🚫 <strong>No Tab Switching:</strong> Switching browser tabs will terminate the session <strong>immediately</strong>.
      </div>
      <div id="perm-agree-box"
        style="margin: 1rem 0; text-align: left; background: var(--s2); padding: 1rem; border-radius: 9px; border: 1px solid var(--b2);">
        <label
          style="display: flex; align-items: flex-start; gap: 0.5rem; cursor: pointer; color: var(--tx); margin: 0;">
          <input type="checkbox" id="agree-chk" onchange="togglePermBtn()"
            style="width: 18px; height: 18px; margin-top: 2px;">
          <span style="font-size: .85rem;">I have read all instructions and agree to the strict AI proctoring rules. I
            understand that rule violations will terminate my interview.</span>
        </label>
      </div>
      <div id="cam-st" style="display: none; margin-bottom: 1rem;">Requesting camera &amp; microphone…</div>
      <button class="btn" id="req-perm-btn" onclick="requestPermissions()" disabled>Grant Camera &amp; Microphone
        Permissions</button>
      <button class="btn" id="begin-btn" onclick="startMCQ()" style="display: none;">I Understand — Begin MCQ Round
        →</button>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     MCQ ROUND
══════════════════════════════════════ -->
  <div class="pg" id="pg-mcq">
    <div class="mcq-wrap">
      <div class="mcq-header">
        <div style="flex:1">
          <h2>MCQ Round</h2>
          <div style="display:flex;align-items:center;gap:8px;margin-top:4px">
            <div class="mcq-bar">
              <div class="mcq-bf" id="mcq-bf" style="width:0%"></div>
            </div>
            <div class="mcq-prog-tx" id="mcq-prog">1 / —</div>
          </div>
        </div>
        <div style="text-align:right;margin-left:1rem;display:flex;flex-direction:column;align-items:flex-end;gap:8px">
          <div class="mcq-timer" id="mcq-timer">60s</div>
          <div class="mcq-prog-tx" id="mcq-live" style="color:var(--ok)">Score: 0</div>
        </div>
      </div>
      <div class="mcq-body">
        <div class="mcq-main" id="mcq-main">
          <div class="skill-pill" id="mcq-pill">—</div>
          <div class="mcq-q" id="mcq-q">Loading from database…</div>
          <div class="mcq-opts" id="mcq-opts"></div>
          <div class="mcq-exp" id="mcq-exp"></div>
          <div class="mcq-nav">
            <button class="btn btn-sec btn-sm" id="mcq-sub" onclick="submitMCQ()" style="width:auto;margin-top:0">Submit
              Answer</button>
            <button class="btn btn-sm" id="mcq-nxt" onclick="nextMCQ()"
              style="display:none;width:auto;margin-top:0">Next →</button>
          </div>
        </div>
        <div class="cam-side">
          <div class="cam-hdr"><span>Live Feed</span>
            <div style="display:flex;align-items:center;gap:5px;font-size:.72rem;color:var(--mu)">
              <div class="rec-dot"></div><span>REC</span>
            </div>
          </div>
          <video id="mcq-cam" autoplay muted playsinline></video>
        </div>
      </div>
      <div class="mcq-summary" id="mcq-summary" style="display:none">
        <div class="ms">
          <div class="ms-n" id="ms-c" style="color:var(--ok)">0</div>
          <div class="ms-l">Correct</div>
        </div>
        <div class="ms">
          <div class="ms-n" id="ms-w" style="color:var(--bad)">0</div>
          <div class="ms-l">Wrong</div>
        </div>
        <div class="ms">
          <div class="ms-n" id="ms-t">0</div>
          <div class="ms-l">Total</div>
        </div>
        <div class="ms">
          <div class="ms-n" id="ms-p" style="color:var(--ac)">0%</div>
          <div class="ms-l">Score</div>
        </div>
        <button class="btn" style="flex:2;min-width:150px;margin-top:0" onclick="startVerbal()">Verbal Interview
          →</button>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     VERBAL INTERVIEW
══════════════════════════════════════ -->
  <div class="pg" id="pg-iv">
    <div class="iv-lay">
      <div class="av-panel">
        <div class="av-card">
          <div class="av-inn" id="av-inn">
            <svg viewBox="0 0 280 370" xmlns="http://www.w3.org/2000/svg">
              <g class="av-g" id="av-g">
                <rect x="30" y="226" width="220" height="150" rx="16" fill="#1b2340" />
                <polygon points="140,226 112,262 140,286 168,262" fill="#e8eaf0" />
                <polygon points="140,232 133,262 140,288 147,262" fill="#38bdf8" />
                <polygon points="112,226 30,256 46,380 112,266" fill="#232f50" />
                <polygon points="168,226 250,256 234,380 168,266" fill="#232f50" />
                <ellipse cx="140" cy="152" rx="66" ry="72" fill="#d4976c" />
                <ellipse cx="140" cy="196" rx="50" ry="34" fill="#d4976c" />
                <ellipse cx="140" cy="96" rx="66" ry="40" fill="#1a1008" />
                <ellipse cx="96" cy="114" rx="26" ry="32" fill="#1a1008" />
                <ellipse cx="184" cy="114" rx="26" ry="32" fill="#1a1008" />
                <ellipse cx="76" cy="158" rx="11" ry="15" fill="#c8926b" />
                <ellipse cx="204" cy="158" rx="11" ry="15" fill="#c8926b" />
                <ellipse cx="118" cy="140" rx="14" ry="11" fill="white" />
                <ellipse cx="162" cy="140" rx="14" ry="11" fill="white" />
                <ellipse cx="118" cy="141" rx="8" ry="9" fill="#111" />
                <ellipse cx="162" cy="141" rx="8" ry="9" fill="#111" />
                <circle cx="122" cy="138" r="2.5" fill="white" />
                <circle cx="166" cy="138" r="2.5" fill="white" />
                <rect x="118" y="184" width="44" height="48" rx="9" fill="#c8926b" />
                <g transform="translate(140,198)">
                  <path d="M-20,0 Q-8,-6 0,-4 Q8,-6 20,0 Q8,3 0,2 Q-8,3 -20,0Z" fill="#a0503c" />
                  <path id="av-lower" d="M-20,0 Q0,5 20,0 Q8,3 0,2 Q-8,3 -20,0Z" fill="#b8604c" />
                </g>
              </g>
            </svg>
            <div class="np"><b>Mr. Arjun Sharma</b><span>HR Manager · TechCorp</span></div>
          </div>
          <div class="wvs" id="wvs">
            <div class="bv"></div>
            <div class="bv"></div>
            <div class="bv"></div>
            <div class="bv"></div>
            <div class="bv"></div>
            <div class="bv"></div>
            <span class="wl" id="wl">Waiting…</span>
          </div>
        </div>
        <div class="prog-card">
          <div class="prog-lbl">Interview Progress</div>
          <div class="prog-bar">
            <div class="prog-fill" id="prog-fill" style="width:0%"></div>
          </div>
          <div class="prog-nums"><span>Q <strong id="pq">0</strong>/<strong id="ptot">0</strong></span><span
              id="ppct">0%</span></div>
        </div>
      </div>
      <div class="iv-right">
        <div style="display:flex;justify-content:space-between;align-items:center">
          <span class="skill-pill" id="iv-pill">Introduction</span>
          <span style="font-size:.78rem;color:var(--mu)" id="iv-qc">Question 1</span>
        </div>
        <div class="q-card">
          <div class="q-lbl">Current Question — from MySQL Database</div>
          <div id="q-txt">Starting…</div>
        </div>
        <div class="cam-card">
          <div class="cam-card-hdr">
            <span>Candidate — Live Feed</span>
            <div style="display:flex;align-items:center;gap:4px;font-size:10px;color:var(--mu)">
              <div class="rdot" id="rdot"></div><span id="rlbl">Camera on</span>
            </div>
          </div>
          <video id="cv" autoplay muted playsinline></video>
          <div class="txb" id="txb">Your spoken answer will appear here…</div>
        </div>
        <div class="ctrl">
          <button class="ib ib-pr" id="iv-start">▶ Start</button>
          <button class="ib" id="iv-speak" disabled>🔊 Replay</button>
          <button class="ib ib-rc" id="iv-rec" disabled>⏺ Record</button>
          <button class="ib ib-st" id="iv-stp" disabled>⏹ Stop</button>
          <button class="ib" id="iv-undo" disabled style="color:var(--warn);border-color:rgba(251,191,36,.28)">↩
            Undo</button>
          <div class="sp"></div>
          <span class="tmr" id="tmr">00:00</span>
          <button class="ib ib-nx" id="iv-nxt" disabled>Next →</button>
        </div>
        <div class="ans-card" id="ans-card">
          <div style="font-size:11px;font-weight:600;margin-bottom:9px">Saved Responses</div>
          <div id="ans-list"></div>
        </div>
      </div>
    </div>
  </div>

  <!-- ══════════════════════════════════════
     SCORE REPORT
══════════════════════════════════════ -->
  <div class="pg" id="pg-score">
    <div class="sw">
      <div class="sh">
        <div class="logo" style="justify-content:center;margin-bottom:.4rem">
          <div class="logo-ic">SI</div>
          <div class="logo-tx">SmartInterview.AI</div>
        </div>
        <h2>Interview Score Report</h2>
        <p class="sub" style="margin-bottom:0">MCQ + Verbal results saved to MySQL</p>
        <div class="ring-w">
          <svg class="ring-svg" viewBox="0 0 140 140">
            <circle class="ring-bg" cx="70" cy="70" r="56" />
            <circle class="ring-fg" id="ring-fg" cx="70" cy="70" r="56" stroke-dasharray="351.86"
              stroke-dashoffset="351.86" />
            <text class="ring-n" x="70" y="62" text-anchor="middle" dominant-baseline="middle" id="ring-n">0%</text>
            <text class="ring-l" x="70" y="80" text-anchor="middle" id="ring-l">Overall Score</text>
          </svg>
          <div class="gbadge" id="gbadge">—</div>
        </div>
        <p style="font-size:.8rem;color:var(--mu)" id="cand-sum"></p>
      </div>

      <div class="sc-card">
        <h3>📋 MCQ Round — Questions from MySQL</h3>
        <div style="display:flex;gap:1.4rem;margin-bottom:1rem;flex-wrap:wrap">
          <div class="ms">
            <div class="ms-n" id="f-cor" style="color:var(--ok)">0</div>
            <div class="ms-l">Correct</div>
          </div>
          <div class="ms">
            <div class="ms-n" id="f-wrg" style="color:var(--bad)">0</div>
            <div class="ms-l">Wrong</div>
          </div>
          <div class="ms">
            <div class="ms-n" id="f-pct" style="color:var(--ac)">0%</div>
            <div class="ms-l">MCQ Score</div>
          </div>
        </div>
        <div id="mcq-detail"></div>
      </div>

      <div class="sc-card">
        <h3>🎤 Verbal — Keyword-Matched from MySQL</h3>
        <div class="badge" style="margin-bottom:1rem">🗄️ Answers scored against DB ideal_keywords</div>
        <div id="verb-detail"></div>
      </div>

      <div class="sc-card">
        <h3>📊 Skill-wise Scores</h3>
        <div id="skill-rows"></div>
      </div>

      <div class="sc-card">
        <h3>🎯 Feedback &amp; Recommendations</h3>
        <div id="fb-list"></div>
      </div>

      <button class="btn" style="max-width:260px;margin:0 auto" onclick="location.reload()">🔄 New Interview</button>
    </div>
  </div>

  <!-- ══════════════════════════════════════════════════════
     JAVASCRIPT — Full Flask + MySQL connected logic
══════════════════════════════════════════════════════ -->
  <script>
    /* ── CONFIG ── */
    const API = '';  // same origin — Flask serves both

    /* ── STATE ── */
    let U = {}, selSkills = [], skillLvl = {}, projs = [], hasProj = true;
    let dbSkills = [], allMCQ = [], mcqIdx = 0, mcqRes = [], mcqOk = 0, mcqLocked = false;
    let mcqTimeLeft = 60, mcqTimer = null;
    let allQ = [], qIdx = 0, savedAns = [], listening = false, anticheat = false;
    let mediaStream = null, recog = null, timerIv = null, timerSec = 0, pCount = 0;
    let candidateId = null, sessionId = null, dbConnected = false;

    const catMap = {
      'Programming': 'g-prog',
      'Web & Databases': 'g-web',
      'Data Science & AI': 'g-ds',
      'Tools & Platforms': 'g-tools',
      'CS Theory': 'g-theory'
    };

    /* ── HELPERS ── */
    const delay = ms => new Promise(r => setTimeout(r, ms));
    const $ = id => document.getElementById(id);

    function showPg(id) {
      document.querySelectorAll('.pg').forEach(p => p.classList.remove('on'));
      $(id).classList.add('on');
      window.scrollTo(0, 0);
    }

    async function api(method, path, body) {
      const r = await fetch(API + path, {
        method, headers: { 'Content-Type': 'application/json' },
        body: body ? JSON.stringify(body) : undefined
      });
      return r.json();
    }

    function showMsg(id, text, type = 'err') {
      const el = $(id);
      el.textContent = text;
      el.className = 'msg on ' + type;
    }
    function hideMsg(id) { $(id).className = 'msg'; }

    function setBtnLoad(id, loading, label) {
      const b = $(id);
      b.disabled = loading;
      b.textContent = loading ? '⏳ Please wait…' : label;
    }

    /* ── INIT — fetch skills from Flask API ── */
    function setDbBadge(ok, info) {
      const txt = ok ? '✅ DB Connected: ' + info : '❌ DB Disconnected';
      const bg = ok ? 'rgba(52,211,153,.08)' : 'rgba(248,113,113,.1)';
      const bc = ok ? 'rgba(52,211,153,.25)' : 'rgba(248,113,113,.3)';
      const fg = ok ? 'var(--ok)' : 'var(--bad)';
      ['db-badge-reg', 'db-badge-login'].forEach(id => {
        const el = $(id); if (!el) return;
        el.textContent = txt; el.style.background = bg;
        el.style.borderColor = bc; el.style.color = fg;
      });
    }
    (async function init() {
      const ldr = $('page-loader');
      if (ldr) { ldr.style.display = 'none'; }
      showPg('pg-welcome');

      try {
        api('GET', '/api/health').then(res => {
          if (res && res.status === 'ok') {
            dbConnected = true;
            setDbBadge(true, res.database);
          }
        });
        fetch('/api/skills').then(r => r.json()).then(data => {
          if (data && data.skills) { dbSkills = data.skills; buildChips(); }
        });
      } catch (e) { }
      addProj();
    })();

    /* ── BUILD CHIPS ── */
    function buildChips() {
      Object.values(catMap).forEach(id => { const el = $(id); if (el) el.innerHTML = ''; });
      dbSkills.forEach(sk => {
        let gid = catMap[sk.category];
        if (!gid) {
          for (const [cat, g] of Object.entries(catMap)) {
            if (sk.category.startsWith(cat.split(' ')[0])) { gid = g; break; }
          }
          if (!gid) gid = 'g-theory';
        }
        const g = $(gid); if (!g) return;
        const d = document.createElement('div');
        d.className = 'chip'; d.dataset.s = sk.skill_name; d.dataset.id = sk.skill_id;
        d.textContent = sk.skill_name;
        d.onclick = () => d.classList.toggle('on');
        g.appendChild(d);
      });
    }

    /* ── REGISTER ── */
    async function doRegister() {
      const v = id => $(id).value.trim();
      const mob = v('r-mob');
      if (!v('r-fn') || !v('r-ln') || !v('r-em') || !mob || !v('r-user') || !v('r-pass')) {
        return showMsg('r-msg', 'Please fill all required fields.');
      }
      if (!/^\d{10}$/.test(mob)) return showMsg('r-msg', 'Mobile must be exactly 10 digits.');
      if (v('r-pass').length < 6) return showMsg('r-msg', 'Password must be at least 6 characters.');
      hideMsg('r-msg');
      setBtnLoad('reg-btn', true, 'Register & Continue →');

      const payload = {
        username: v('r-user'), password: v('r-pass'),
        first_name: v('r-fn'), last_name: v('r-ln'),
        email: v('r-em'), mobile: mob,
        college: v('r-col'), degree: v('r-deg'),
        grad_year: v('r-yr') ? parseInt(v('r-yr')) : null
      };

      // Store for resume building
      U = { fn: v('r-fn'), ln: v('r-ln'), em: v('r-em'), mob, col: v('r-col'), deg: v('r-deg'), yr: v('r-yr') };

      try {
        const data = await api('POST', '/api/register', payload);
        if (!data.success) { showMsg('r-msg', data.message); return; }
        candidateId = data.candidate_id;
        showMsg('r-msg', '✅ ' + data.message + ' (ID: ' + candidateId + ')', 'ok');
        await delay(800);
        showPg('pg-skills');
      } catch (e) {
        showMsg('r-msg', 'Server error: ' + e.message);
      } finally {
        setBtnLoad('reg-btn', false, 'Register & Continue →');
      }
    }

    /* ── LOGIN ── */
    async function doLogin() {
      const u = $('l-user').value.trim(), p = $('l-pass').value;
      if (!u || !p) return showMsg('l-msg', 'Enter username and password.');
      hideMsg('l-msg');
      setBtnLoad('login-btn', true, 'Sign In →');
      try {
        const data = await api('POST', '/api/login', { username: u, password: p });
        if (!data.success) { showMsg('l-msg', data.message); return; }

        candidateId = data.candidate_id;
        const c = data.candidate || {};

        U = {
          fn: c.first_name || '', ln: c.last_name || '', em: c.email || '', mob: c.mobile || '',
          col: c.college || '', deg: c.degree || '', yr: c.grad_year || ''
        };

        if (data.previous_skills && data.previous_skills.length > 0) {
          selSkills = data.previous_skills;
          $('wb-name').textContent = U.fn;
          $('wb-skills').textContent = selSkills.join(', ');
          showPg('pg-welcome-back');
        } else {
          showPg('pg-skills');
        }
      } catch (e) {
        showMsg('l-msg', 'Server error: ' + e.message);
      } finally {
        setBtnLoad('login-btn', false, 'Sign In →');
      }
    }

    /* ── SKILLS → LEVELS ── */
    function goToLevels() {
      selSkills = Array.from(document.querySelectorAll('.chip.on')).map(d => d.dataset.s);
      if (!selSkills.length) { showMsg('s-msg', 'Please select at least one skill.'); $('s-msg').className = 'msg on err'; return; }
      $('s-msg').className = 'msg';
      const c = $('lvl-con'); c.innerHTML = '';
      selSkills.forEach(s => {
        const k = 'lv_' + s.replace(/\W/g, '_');
        c.innerHTML += `<div class="lvr"><span>${s}</span><select id="${k}"><option>Beginner</option><option selected>Intermediate</option><option>Advanced</option></select></div>`;
      });
      showPg('pg-levels');
    }

    /* ── WELCOME BACK FAST TRACK ── */
    function startWithPreviousSkills() {
      selSkills.forEach(s => skillLvl[s] = 'Intermediate');
      projs = [];
      goToPermissions();
    }

    /* ── VIEW PREVIOUS SCORES ── */
    async function viewPreviousScores() {
      showPg('pg-prev-scores');
      $('prev-loading').style.display = 'block';
      $('prev-list').innerHTML = '';
      try {
        const data = await api('GET', '/api/candidate/' + candidateId + '/previous-scores');
        $('prev-loading').style.display = 'none';
        if (!data.success || !data.sessions || !data.sessions.length) {
          $('prev-list').innerHTML = '<div class="no-hist">📭 No previous interview records found.<br><small>Complete an interview to see your results here.</small></div>';
          return;
        }
        let html = '';
        data.sessions.forEach((ses, idx) => {
          const ov = ses.overall_score != null ? Math.round(ses.overall_score) : '—';
          const grade = ses.grade || '—';
          const gcol = ov >= 85 ? 'var(--ok)' : ov >= 70 ? 'var(--ac)' : ov >= 55 ? 'var(--warn)' : 'var(--bad)';
          const gbg = ov >= 85 ? 'rgba(52,211,153,.12)' : ov >= 70 ? 'rgba(56,189,248,.12)' : ov >= 55 ? 'rgba(251,191,36,.12)' : 'rgba(248,113,113,.12)';
          const mcqPct = ses.mcq_score_pct != null ? Math.round(ses.mcq_score_pct) + '%' : '—';
          const vAvg = ses.verbal_avg_score != null ? Math.round(ses.verbal_avg_score) + '%' : '—';
          const date = ses.started_at ? new Date(ses.started_at).toLocaleString() : '—';
          const status = ses.status === 'completed' ? '✅ Completed' : ses.status === 'terminated' ? '❌ Terminated' : '⏳ In Progress';
          const roleStr = ses.assigned_role ? ` | 🏆 Shortlisted for: <strong>${ses.assigned_role}</strong>` : '';

          // Skill bars
          let skillHtml = '';
          if (ses.skill_scores && Object.keys(ses.skill_scores).length) {
            for (const [sk, sc] of Object.entries(ses.skill_scores)) {
              const ssc = Math.round(sc);
              const scol = ssc >= 70 ? 'var(--ok)' : ssc >= 50 ? 'var(--warn)' : 'var(--bad)';
              skillHtml += `<div class="ses-sk">${sk}: <b style="color:${scol}">${ssc}%</b></div>`;
            }
          }

          // MCQ detail
          let mcqHtml = '';
          if (ses.mcq_detail && ses.mcq_detail.length) {
            ses.mcq_detail.forEach((d, i) => {
              const icon = d.is_correct ? '✅' : '❌';
              mcqHtml += `<div class="sd-item">${icon} <strong>Q${i + 1}</strong> <small>[${d.skill_name}]</small> ${d.question_text.substring(0, 80)}…<br><small>Your: ${d.chosen_option || '—'} | Correct: ${d.correct_option}</small></div>`;
            });
          }

          // Verbal detail
          let verHtml = '';
          if (ses.verbal_detail && ses.verbal_detail.length) {
            ses.verbal_detail.forEach((v, i) => {
              const sc = v.ai_score || 0;
              const scol = sc >= 70 ? 'var(--ok)' : sc >= 45 ? 'var(--warn)' : 'var(--bad)';
              verHtml += `<div class="sd-item"><strong>Q${i + 1}</strong> <small>[${v.skill_name}]</small> ${v.question_text.substring(0, 80)}…<br><small style="color:${scol}">Score: ${sc}/100</small> — <small>${(v.transcript || '[No answer]').substring(0, 100)}${(v.transcript || '').length > 100 ? '…' : ''}</small></div>`;
            });
          }

          // Feedback
          let fbHtml = '';
          if (ses.feedback && ses.feedback.length) {
            ses.feedback.forEach(f => {
              fbHtml += `<div class="sd-item">${f.icon || '📌'} <strong>${f.title}</strong><br><small>${f.body}</small></div>`;
            });
          }

          html += `<div class="ses-card">
        <div class="ses-top">
          <div>
            <div class="ses-score" style="color:${gcol}">${ov}%</div>
            <span class="ses-grade" style="background:${gbg};color:${gcol}">${grade}</span>
          </div>
          <div style="text-align:right">
            <div class="ses-meta">${status}${roleStr}</div>
            <div class="ses-meta">📅 ${date}</div>
            <div class="ses-meta">Session #${ses.session_id} | MCQ: ${mcqPct} | Verbal: ${vAvg}</div>
          </div>
        </div>
        ${skillHtml ? '<div class="ses-skills">' + skillHtml + '</div>' : ''}
        <button class="ses-toggle" onclick="this.nextElementSibling.classList.toggle('open');this.textContent=this.nextElementSibling.classList.contains('open')?'▲ Hide Details':'▼ View Details'">▼ View Details</button>
        <div class="ses-details">
          ${mcqHtml ? '<div class="sd-sect"><h4>📝 MCQ Results (' + ses.mcq_correct + '/' + ses.mcq_total + ' correct)</h4>' + mcqHtml + '</div>' : ''}
          ${verHtml ? '<div class="sd-sect"><h4>🎤 Verbal Results</h4>' + verHtml + '</div>' : ''}
          ${fbHtml ? '<div class="sd-sect"><h4>💬 AI Feedback</h4>' + fbHtml + '</div>' : ''}
        </div>
      </div>`;
        });
        $('prev-list').innerHTML = html;
      } catch (e) {
        $('prev-loading').style.display = 'none';
        $('prev-list').innerHTML = '<div class="no-hist">❌ Error loading results: ' + e.message + '</div>';
      }
    }

    /* ── ADMIN LOGIN ── */
    async function doAdminLogin() {
      const e = $('ad-em').value.trim(), p = $('ad-pw').value;
      if (!e || !p) return showMsg('ad-msg', 'Enter email and password');
      $('ad-login-btn').disabled = true; $('ad-login-btn').textContent = 'Verifying...';
      hideMsg('ad-msg');

      try {
        const data = await api('POST', '/api/admin/login', { email: e, password: p });
        if (!data.success) { showMsg('ad-msg', data.message); return; }

        localStorage.setItem('ad_tkn', data.token);
        window.location.href = '/admin';
      } catch (e) {
        showMsg('ad-msg', 'Server error: ' + e.message);
      } finally {
        $('ad-login-btn').disabled = false; $('ad-login-btn').textContent = 'Login to Dashboard →';
      }
    }

    /* ── LEVELS → PROJECTS ── */
    function goToProjects() {
      selSkills.forEach(s => { skillLvl[s] = $('lv_' + s.replace(/\W/g, '_')).value; });
      showPg('pg-projects');
    }

    /* ── PROJECT HELPERS ── */
    function togProj(y) {
      hasProj = y;
      $('py').classList.toggle('on', y); $('pn').classList.toggle('on', !y);
      $('psec').style.display = y ? 'block' : 'none';
    }
    function addProj() {
      pCount++;
      const id = 'p' + pCount, d = document.createElement('div');
      d.className = 'pe'; d.id = id;
      d.innerHTML = `<button class="rmbtn" onclick="$('${id}').remove()">✕</button>
    <div class="fw" style="margin-bottom:.35rem"><label>Project Name</label><input type="text" id="${id}n" placeholder="e.g. Student Attendance System"/></div>
    <div class="fw" style="margin-bottom:0"><label>Description</label><input type="text" id="${id}d" placeholder="e.g. Python + Flask + MySQL"/></div>`;
      $('pl').appendChild(d);
    }

    /* ── PROJECTS → RESUME ── */
    function goToResume() {
      projs = [];
      if (hasProj) {
        document.querySelectorAll('.pe').forEach(e => {
          const n = e.querySelectorAll('input')[0].value.trim();
          const d = e.querySelectorAll('input')[1].value.trim();
          if (n) projs.push({ n, d });
        });
      }
      U.exp = $('p-exp').value.trim();
      U.obj = $('p-obj').value.trim();
      buildResume();
      showPg('pg-resume');
    }

    /* ── BUILD RESUME ── */
    function buildResume() {
      const catSkills = {};
      dbSkills.forEach(sk => {
        if (selSkills.includes(sk.skill_name)) {
          if (!catSkills[sk.category]) catSkills[sk.category] = [];
          catSkills[sk.category].push(sk.skill_name);
        }
      });
      // if no dbSkills loaded, fallback
      if (!Object.keys(catSkills).length) catSkills['Skills'] = selSkills;

      let h = `<div class="rn">${U.fn} ${U.ln}</div>
    <div class="rc"><span>${U.em}</span><span>+91 ${U.mob}</span>`;
      if (U.col) h += `<span>${U.col}</span>`;
      if (U.deg) h += `<span>${U.deg}</span>`;
      if (U.yr) h += `<span>Class of ${U.yr}</span>`;
      h += `</div><hr class="rd">`;
      if (U.obj) h += `<div class="rs">Career Objective</div><div style="font-style:italic;font-size:.83rem;color:#333">${U.obj}</div>`;
      if (U.col || U.deg) h += `<div class="rs">Education</div><div style="font-size:.83rem"><strong>${U.deg || 'Degree'}</strong><br>${U.col || ''} ${U.yr ? '| Class of ' + U.yr : ''}</div>`;
      h += `<div class="rs">Technical Skills</div>`;
      for (const [cat, skills] of Object.entries(catSkills))
        h += `<div class="rsk"><strong>${cat}:</strong> ${skills.map(s => `${s} (${skillLvl[s] || 'Intermediate'})`).join(' · ')}</div>`;
      if (projs.length) {
        h += `<div class="rs">Projects</div>`;
        projs.forEach((p, i) => h += `<div class="rp"><b>${i + 1}. ${p.n}</b>${p.d || 'See interview for details.'}</div>`);
      }
      if (U.exp) h += `<div class="rs">Experience</div><div style="font-size:.83rem">${U.exp}</div>`;
      h += `<div class="rs">Languages</div><div style="font-size:.83rem">English · Telugu · Hindi</div>`;
      $('res-out').innerHTML = h;
    }

    function togglePermBtn() {
      const btn = $('req-perm-btn');
      if (btn) btn.disabled = !$('agree-chk').checked;
    }

    /* ── PERMISSIONS ── */
    async function goToPermissions() {
      showPg('pg-perm');
      $('vid-prev').style.display = 'none';
      $('agree-chk').checked = false;
      $('perm-agree-box').style.display = 'block';
      $('req-perm-btn').style.display = 'inline-flex';
      $('req-perm-btn').disabled = true;
      $('begin-btn').style.display = 'none';
      $('cam-st').style.display = 'none';
      loadDetector(); // Load AI monitoring only when we reach the camera setup page
    }

    async function requestPermissions() {
      $('req-perm-btn').disabled = true;
      $('cam-st').style.display = 'block';
      $('cam-st').textContent = 'Requesting camera & microphone…';
      $('cam-st').style.color = 'var(--tx)';
      try {
        mediaStream = await navigator.mediaDevices.getUserMedia({ video: true, audio: true });
        $('vid-prev').srcObject = mediaStream;
        $('vid-prev').style.display = 'block';
        $('cam-st').textContent = '✅ Camera & Microphone ready!';
        $('cam-st').style.color = 'var(--ok)';
        $('req-perm-btn').style.display = 'none';
        $('perm-agree-box').style.display = 'none';
        $('begin-btn').style.display = 'inline-flex';
        $('begin-btn').disabled = false;
      } catch (e) {
        $('cam-st').textContent = '❌ Access denied — camera & microphone are required.';
        $('cam-st').style.color = 'var(--bad)';
        $('req-perm-btn').disabled = false;
      }
    }

    /* ── MCQ — fetch random questions from Flask/MySQL ── */
    async function startMCQ() {
      $('begin-btn').disabled = true;
      $('begin-btn').textContent = '⏳ Creating session & loading questions…';

      // Create interview session in DB
      try {
        const sess = await api('POST', '/api/session/start', {
          candidate_id: candidateId, skills: selSkills, levels: skillLvl
        });
        if (sess.success) sessionId = sess.session_id;
      } catch (e) { console.warn('Session start failed:', e); }

      // Fetch MCQ questions from Flask → MySQL
      try {
        const data = await api('POST', '/api/questions/mcq', {
          skills: selSkills,
          count: Math.max(10, selSkills.length * 3)
        });
        if (!data.success || !data.questions.length) {
          alert('No MCQ questions found in DB. Check that data.sql was imported.');
          $('begin-btn').disabled = false;
          $('begin-btn').textContent = 'I Understand — Begin MCQ Round →';
          return;
        }
        allMCQ = data.questions.map(q => ({
          question_id: q.question_id,
          skill: q.skill_name,
          q: q.question_text,
          opts: [q.option_a, q.option_b, q.option_c, q.option_d],
          ans: ['A', 'B', 'C', 'D'].indexOf(q.correct_option),
          correct_option: q.correct_option,
          exp: q.explanation || ''
        }));
      } catch (e) {
        alert('Error fetching questions: ' + e.message);
        $('begin-btn').disabled = false;
        $('begin-btn').textContent = 'I Understand — Begin MCQ Round →';
        return;
      }

      mcqRes = []; mcqOk = 0; mcqIdx = 0; mcqLocked = false;
      $('mcq-cam').srcObject = mediaStream;
      showPg('pg-mcq');
      setTimeout(() => { anticheat = true; startFaceDetection($('mcq-cam'), 2); }, 2000);
      renderMCQ();
    }

    function renderMCQ() {
      if (mcqIdx >= allMCQ.length) { endMCQ(); return; }
      const cur = allMCQ[mcqIdx]; mcqLocked = false;
      $('mcq-bf').style.width = Math.round((mcqIdx / allMCQ.length) * 100) + '%';
      $('mcq-prog').textContent = `${mcqIdx + 1} / ${allMCQ.length}`;
      $('mcq-pill').textContent = cur.skill || 'General';
      // Sanitize question text — remove \r\n, trim, ensure visible
      const qText = (cur.q || 'Question not available').replace(/\r\n/g, ' ').replace(/\n/g, ' ').trim();
      $('mcq-q').textContent = qText;
      $('mcq-exp').className = 'mcq-exp';
      $('mcq-sub').style.display = '';
      $('mcq-nxt').style.display = 'none';
      const opts = $('mcq-opts'); opts.innerHTML = '';
      ['A', 'B', 'C', 'D'].forEach((l, i) => {
        const optText = (cur.opts[i] || '').toString().trim();
        if (!optText) return;
        const d = document.createElement('div');
        d.className = 'mcq-opt'; d.dataset.i = i;
        // Use createElement + textContent to safely display HTML tags like <nav>, <div> etc.
        const lbl = document.createElement('span');
        lbl.className = 'oltr'; lbl.textContent = l;
        const txt = document.createElement('span');
        txt.textContent = optText;  // textContent escapes HTML — so <nav> shows as "<nav>"
        d.appendChild(lbl); d.appendChild(txt);
        d.onclick = () => {
          if (mcqLocked) return;
          document.querySelectorAll('.mcq-opt').forEach(o => o.classList.remove('sel'));
          d.classList.add('sel');
        };
        opts.appendChild(d);
      });
      startMcqTimer();
    }

    function startMcqTimer() {
      if (mcqTimer) clearInterval(mcqTimer);
      mcqTimeLeft = 60;
      const el = $('mcq-timer');
      el.textContent = '60s';
      el.classList.remove('warn');

      mcqTimer = setInterval(() => {
        mcqTimeLeft--;
        el.textContent = mcqTimeLeft + 's';
        if (mcqTimeLeft <= 10) el.classList.add('warn');

        if (mcqTimeLeft <= 0) {
          clearInterval(mcqTimer);
          handleMcqTimeout();
        }
      }, 1000);
    }

    function handleMcqTimeout() {
      if (mcqLocked) return;
      mcqLocked = true;
      const cur = allMCQ[mcqIdx];

      // Mark as timed out (wrong)
      document.querySelectorAll('.mcq-opt').forEach((o, i) => {
        o.classList.add('locked');
        if (i === cur.ans) o.classList.add('ok');
      });

      const exp = $('mcq-exp');
      exp.textContent = '⏰ Time up! Moving to next...';
      exp.className = 'mcq-exp show';

      mcqRes.push({
        question_id: cur.question_id,
        skill: cur.skill,
        q: cur.q,
        opts: cur.opts,
        chosen: -1, // -1 means timed out
        correct: cur.ans,
        isOk: false,
        chosenTxt: '[Timed Out]',
        correctTxt: cur.opts[cur.ans]
      });

      $('mcq-live').textContent = `Saved ${mcqIdx + 1}/${allMCQ.length}`;
      $('mcq-sub').style.display = 'none';
      $('mcq-nxt').style.display = '';
    }

    function submitMCQ() {
      if (mcqLocked) return;
      const sel = document.querySelector('.mcq-opt.sel');
      if (!sel) { alert('Please select an answer.'); return; }
      if (mcqTimer) clearInterval(mcqTimer);
      mcqLocked = true;
      const chosen = parseInt(sel.dataset.i);
      const cur = allMCQ[mcqIdx];
      const isOk = chosen === cur.ans;
      if (isOk) mcqOk++;
      document.querySelectorAll('.mcq-opt').forEach((o, i) => {
        o.classList.add('locked');
      });
      const exp = $('mcq-exp');
      exp.textContent = '✅ Answer saved.';
      exp.className = 'mcq-exp show';
      mcqRes.push({
        question_id: cur.question_id, skill: cur.skill, q: cur.q, opts: cur.opts,
        chosen, correct: cur.ans, isOk, chosenTxt: cur.opts[chosen], correctTxt: cur.opts[cur.ans]
      });
      $('mcq-live').textContent = `Saved ${mcqIdx + 1}/${allMCQ.length}`;
      $('mcq-sub').style.display = 'none'; $('mcq-nxt').style.display = '';
    }

    function nextMCQ() { mcqIdx++; if (mcqIdx >= allMCQ.length) { endMCQ(); return; } renderMCQ(); }

    function endMCQ() {
      if (mcqTimer) clearInterval(mcqTimer);
      const tot = allMCQ.length, pct = Math.round((mcqOk / tot) * 100);
      $('mcq-bf').style.width = '100%';
      $('ms-c').textContent = mcqOk; $('ms-w').textContent = tot - mcqOk;
      $('ms-t').textContent = tot; $('ms-p').textContent = pct + '%';
      $('mcq-summary').style.display = 'flex';
      $('mcq-main').style.display = 'none';
    }

    /* ── ANTI-CHEAT: tab switch + object detection ── */
    let cheatWarnings = 0;
    function showCheatAlert(msg) {
      let al = $('cheat-alert');
      if (!al) { al = document.createElement('div'); al.id = 'cheat-alert'; al.className = 'cheat-alert'; document.body.appendChild(al); }
      cheatWarnings++;
      al.textContent = '\u26a0\ufe0f WARNING ' + cheatWarnings + '/2: ' + msg;
      al.classList.add('on');
      setTimeout(() => al.classList.remove('on'), 4000);

      // Determine event_type for DB
      let evType = 'tab_switch';
      if (msg.toLowerCase().includes('device') || msg.toLowerCase().includes('phone') || msg.toLowerCase().includes('laptop'))
        evType = 'audio_anomaly';  // using audio_anomaly for device detection
      else if (msg.toLowerCase().includes('no person') || msg.toLowerCase().includes('no face'))
        evType = 'face_absent';
      else if (msg.toLowerCase().includes('persons detected'))
        evType = 'multiple_faces';
      else if (msg.toLowerCase().includes('tab'))
        evType = 'tab_switch';

      // Save to DB
      const isTerminated = cheatWarnings >= 2;
      if (sessionId) {
        if (isTerminated) {
          api('POST', '/api/session/' + sessionId + '/terminate', { message: msg })
            .catch(e => console.warn('Termination save failed:', e));
        } else {
          api('POST', '/api/session/' + sessionId + '/cheat-event', {
            event_type: evType,
            message: msg,
            warning_count: cheatWarnings
          }).catch(e => console.warn('Cheat event save failed:', e));
        }
      }

      if (isTerminated) {
        anticheat = false; stopRec(); speechSynthesis.cancel();
        stopFaceDetection();
        if (mediaStream) mediaStream.getTracks().forEach(t => t.stop());
        setTimeout(() => { alert('INTERVIEW TERMINATED: ' + msg + '\\nYour interview has been terminated due to violating the rules. An email has been sent to you regarding this.'); location.reload(); }, 500);
      }
    }
    document.addEventListener('visibilitychange', () => {
      if (!anticheat) return;
      if (document.visibilityState === 'hidden') {
        showCheatAlert('Tab switch detected! Stay on this page.');
      }
    });

    // Object + Face detection using TensorFlow.js COCO-SSD
    let faceDetectorActive = false, faceCheckInterval = null, cocoModel = null, faceApiLoaded = false;

    function terminateInterviewCustom(msg, evType) {
      let al = $('cheat-alert');
      if (!al) { al = document.createElement('div'); al.id = 'cheat-alert'; al.className = 'cheat-alert'; document.body.appendChild(al); }
      al.textContent = '⛔ INTERVIEW TERMINATED: ' + msg;
      al.classList.add('on');

      if (sessionId) {
        api('POST', '/api/session/' + sessionId + '/terminate', { message: msg })
          .catch(e => console.warn('Termination save failed:', e));
      }

      anticheat = false; stopRec(); speechSynthesis.cancel();
      stopFaceDetection();
      if (mediaStream) mediaStream.getTracks().forEach(t => t.stop());
      setTimeout(() => { alert('INTERVIEW TERMINATED: ' + msg + '\\nYour interview has been terminated due to violating the rules.'); location.reload(); }, 500);
    }

    let transientTimeout = null;
    function showTransientWarning(msg) {
      let al = $('cheat-alert');
      if (!al) { al = document.createElement('div'); al.id = 'cheat-alert'; al.className = 'cheat-alert'; document.body.appendChild(al); }
      al.textContent = '⚠️ WARNING: ' + msg;
      al.classList.add('on');
      if (transientTimeout) clearTimeout(transientTimeout);
      transientTimeout = setTimeout(() => {
        if (al.textContent.includes(msg)) al.classList.remove('on');
      }, 3000);
    }

    async function loadDetector() {
      try {
        if (!cocoModel && window.cocoSsd) {
          console.log('Loading COCO-SSD model...');
          try {
            cocoModel = await cocoSsd.load({ modelUrl: '/public/models/coco-ssd/model.json' });
          } catch (err) {
            console.warn('Local model failed, falling back to online...', err);
            cocoModel = await cocoSsd.load({ base: 'mobilenet_v2' });
          }
          console.log('COCO-SSD model loaded!');
        }
      } catch (e) { console.warn('COCO-SSD load failed:', e); }

      // Dynamically load face-api.js script (only when needed — not at startup)
      if (!window.faceapi && !faceApiLoaded) {
        try {
          await new Promise((resolve, reject) => {
            const s = document.createElement('script');
            s.src = '/public/js/face-api.min.js';
            s.onload = resolve;
            s.onerror = reject;
            document.head.appendChild(s);
          });
          console.log('face-api.js script loaded dynamically');
        } catch (e) { console.warn('face-api.js script load failed:', e); }
      }

      // Load face-api.js models for lip movement & gaze detection (LOCAL — works offline)
      if (!faceApiLoaded && window.faceapi) {
        try {
          const MODEL_URL = '/public/models/face-api';
          await Promise.all([
            faceapi.nets.tinyFaceDetector.loadFromUri(MODEL_URL),
            faceapi.nets.faceLandmark68Net.loadFromUri(MODEL_URL)
          ]);
          faceApiLoaded = true;
          console.log('Face-API models loaded (TinyFaceDetector + FaceLandmark68Net)');
        } catch (e) { console.warn('Face-API model load failed:', e); }
      }
    }

    async function startFaceDetection(videoEl) {
      if (faceCheckInterval) clearInterval(faceCheckInterval);
      faceDetectorActive = true;
      await loadDetector();
      if (!cocoModel) { console.warn('Detection model NOT loaded yet'); return; }

      if (videoEl.paused) try { await videoEl.play(); } catch (e) { }

      const BANNED = ['cell phone', 'laptop', 'tv', 'remote', 'keyboard', 'mouse', 'tablet', 'book', 'bottle', 'scissors'];

      // Timers (ms accumulated while violation is continuously detected)
      let deviceTime = 0;       // electrical device on screen timer
      let personTime = 0;       // multiple persons on screen timer
      let gazeTime = 0;         // looking away timer
      let missingTime = 0;      // candidate not visible timer

      // Strike counters
      let deviceStrikes = 0;    // 3 warnings → 4th = terminate
      let personStrikes = 0;    // 3 warnings → 4th = terminate
      let lipStrikes = 0;       // 3 warnings → 4th = terminate
      let gazeStrikes = 0;      // 2 warnings → 3rd = terminate

      let missingAlerted = false;

      // Lip movement tracking
      let lastMouthOpen = false;
      let lipChanges = 0;
      let lipCheckTimer = 0;

      faceCheckInterval = setInterval(async () => {
        if (!faceDetectorActive || !anticheat) { clearInterval(faceCheckInterval); return; }
        if (!videoEl || videoEl.paused || videoEl.ended) return;

        try {
          const preds = await cocoModel.detect(videoEl);
          const persons = preds.filter(p => p.class === 'person' && p.score > 0.45);
          const devices = preds.filter(p => BANNED.includes(p.class) && p.score > 0.25);

          // ═══════════════════════════════════════════
          // 1. ELECTRICAL DEVICE DETECTION
          //    3 seconds on screen → strike
          //    3 warnings, 4th time = TERMINATE
          // ═══════════════════════════════════════════
          if (devices.length > 0) {
            deviceTime += 300;
            if (deviceTime >= 3000) {
              deviceStrikes++;
              deviceTime = 0; // reset timer for next violation
              if (deviceStrikes === 1) {
                showTransientWarning('⚠️ Alert 1/3: An electronic device has been detected! Remove it from the screen within 3 seconds or serious actions will be taken.');
              } else if (deviceStrikes === 2) {
                showTransientWarning('⚠️ Alert 2/3: Device detected AGAIN! This is your second warning. Remove it immediately.');
              } else if (deviceStrikes === 3) {
                showTransientWarning('🚨 Alert 3/3: LAST WARNING! Electronic device detected. Next violation will TERMINATE your interview.');
              } else {
                terminateInterviewCustom('Session terminated: Electronic device detected repeatedly (4th violation).', 'audio_anomaly');
              }
            }
          } else {
            deviceTime = Math.max(0, deviceTime - 300);
          }

          // ═══════════════════════════════════════════
          // 2. MULTIPLE PERSONS DETECTION
          //    3 seconds with >1 person → strike
          //    3 warnings, 4th time = TERMINATE
          // ═══════════════════════════════════════════
          if (persons.length > 1) {
            personTime += 300;
            if (personTime >= 3000) {
              personStrikes++;
              personTime = 0;
              if (personStrikes === 1) {
                showTransientWarning('⚠️ Alert 1/3: Multiple people detected on screen! Clear everyone from the room immediately.');
              } else if (personStrikes === 2) {
                showTransientWarning('⚠️ Alert 2/3: Another person detected AGAIN! Serious actions will be taken if this happens again.');
              } else if (personStrikes === 3) {
                showTransientWarning('🚨 Alert 3/3: LAST WARNING! You must be completely alone. Next violation will TERMINATE your interview.');
              } else {
                terminateInterviewCustom('Session terminated: Multiple persons detected repeatedly (4th violation).', 'multiple_faces');
              }
            }
          } else {
            personTime = Math.max(0, personTime - 300);
          }

          // ═══════════════════════════════════════════
          // 3. CANDIDATE NOT VISIBLE
          //    3 seconds missing → alert, 5 more seconds → terminate
          // ═══════════════════════════════════════════
          if (persons.length === 0) {
            missingTime += 300;
            if (missingTime >= 3000 && !missingAlerted) {
              showTransientWarning('⚠️ Candidate is missing! Return to the screen immediately. You have 5 seconds.');
              missingAlerted = true;
            }
            if (missingTime >= 8000) {
              terminateInterviewCustom('Session terminated: Candidate was not visible for too long.', 'face_absent');
            }
          } else {
            missingTime = 0;
            missingAlerted = false;
          }

          // ═══════════════════════════════════════════
          // FACE-API: LIP MOVEMENT & GAZE TRACKING
          // ═══════════════════════════════════════════
          if (faceApiLoaded && persons.length === 1) {
            const detection = await faceapi.detectSingleFace(videoEl, new faceapi.TinyFaceDetectorOptions()).withFaceLandmarks();
            if (detection) {
              const positions = detection.landmarks.positions;

              // ─── A. LOOKING AWAY / GAZE DETECTION ───
              //     3 seconds looking away → strike
              //     2 warnings, 3rd time = TERMINATE
              const nose = positions[30];
              const leftEdge = positions[0];
              const rightEdge = positions[16];
              const leftDist = Math.abs(nose.x - leftEdge.x);
              const rightDist = Math.abs(rightEdge.x - nose.x);
              const ratio = leftDist / rightDist;

              if (ratio > 2.5 || ratio < 0.4) {
                gazeTime += 300;
                if (gazeTime >= 3000) {
                  gazeStrikes++;
                  gazeTime = 0;
                  if (gazeStrikes === 1) {
                    showTransientWarning('⚠️ Alert 1/2: You are looking away from the screen! Please keep your eyes on the screen.');
                  } else if (gazeStrikes === 2) {
                    showTransientWarning('🚨 Alert 2/2: LAST WARNING! Looking away again will TERMINATE your interview.');
                  } else {
                    terminateInterviewCustom('Session terminated: Looking away from the screen repeatedly (3rd violation).', 'gaze_away');
                  }
                }
              } else {
                gazeTime = Math.max(0, gazeTime - 300);
              }

              // ─── B. LIP MOVEMENT / MURMURING ───
              //     Only checked when NOT answering (listening = false)
              //     3 warnings, 4th time = TERMINATE
              if (!listening) {
                const upperLip = positions[62];
                const lowerLip = positions[66];
                const mouthDist = Math.abs(lowerLip.y - upperLip.y);
                const isMouthOpen = mouthDist > 4;

                if (isMouthOpen !== lastMouthOpen) {
                  lipChanges++;
                  lastMouthOpen = isMouthOpen;
                }

                lipCheckTimer += 300;
                if (lipCheckTimer >= 3000) { // evaluate every 3 seconds
                  if (lipChanges > 3) { // significant lip movement detected
                    lipStrikes++;
                    if (lipStrikes === 1) {
                      showTransientWarning('⚠️ Alert 1/3: Lip movement/murmuring detected! Please remain completely silent.');
                    } else if (lipStrikes === 2) {
                      showTransientWarning('⚠️ Alert 2/3: Murmuring detected AGAIN! Serious actions will be taken.');
                    } else if (lipStrikes === 3) {
                      showTransientWarning('🚨 Alert 3/3: LAST WARNING! Stop murmuring. Next violation will TERMINATE your interview.');
                    } else {
                      terminateInterviewCustom('Session terminated: Repeated lip movement/murmuring detected (4th violation).', 'murmuring');
                    }
                  }
                  lipChanges = 0;
                  lipCheckTimer = 0;
                }
              } else {
                // Reset lip tracking when candidate is actively answering
                lipChanges = 0;
                lipCheckTimer = 0;
              }
            }
          }
        } catch (e) { /* detection frame error — skip silently */ }
      }, 300);
    }
    function stopFaceDetection() { faceDetectorActive = false; clearInterval(faceCheckInterval); }

    /* ── VERBAL — fetch ALL questions from Flask/Local Database only ── */
    async function startVerbal() {
      try {
        const data = await api('POST', '/api/questions/verbal', {
          skills: selSkills,
          count: Math.max(5, selSkills.length * 2)
        });
        const dbQs = data.success ? data.questions : [];
        // Use ONLY database questions — no hardcoded intro/wrap-up
        allQ = dbQs.map(q => ({
          vq_id: q.vq_id,
          skill: q.skill_name || 'Technical',
          q: q.question_text,
          a: q.ideal_keywords || ''
        }));
        // If DB has project questions, add one for user's project
        if (projs.length && allQ.length > 0) {
          allQ.splice(1, 0, {
            skill: 'Projects',
            q: `Tell us about your project "${projs[0].n}" — the approach, tech stack used, and challenges you faced.`,
            a: 'project approach tech stack challenge result design'
          });
        }
        if (!allQ.length) {
          alert('No verbal questions found in database. Check data.sql import.');
          return;
        }
      } catch (e) {
        alert('Error fetching verbal questions: ' + e.message);
        return;
      }

      qIdx = 0; savedAns = []; listening = false;
      $('cv').srcObject = mediaStream;
      $('rdot').classList.add('live'); $('rlbl').textContent = 'Recording';
      $('ptot').textContent = allQ.length;
      showPg('pg-iv');
      $('iv-rec').disabled = false; $('iv-speak').disabled = false;
      startFaceDetection($('cv'), 3);
      loadQ();
    }

    function loadQ() {
      if (qIdx >= allQ.length) { endInterview(); return; }
      const cur = allQ[qIdx];
      $('iv-pill').textContent = cur.skill;
      $('iv-qc').textContent = `Question ${qIdx + 1} of ${allQ.length}`;
      $('pq').textContent = qIdx + 1;
      const p = Math.round((qIdx / allQ.length) * 100);
      $('prog-fill').style.width = p + '%'; $('ppct').textContent = p + '%';
      const qt = $('q-txt'); qt.textContent = ''; qt.classList.add('typing');
      let i = 0;
      const iv = setInterval(() => { qt.textContent += cur.q[i++]; if (i >= cur.q.length) { clearInterval(iv); qt.classList.remove('typing'); speakQ(cur.q); } }, 24);
      $('txb').textContent = 'Your spoken answer will appear here…';
      $('iv-nxt').disabled = true; $('iv-stp').disabled = true; $('iv-rec').disabled = false;
    }

    function speakQ(t) {
      speechSynthesis.cancel();
      const u = new SpeechSynthesisUtterance(t); u.rate = 0.9; u.pitch = 0.95; u.lang = 'en-IN';
      const mv = speechSynthesis.getVoices().find(v => /david|mark|daniel|james|male/i.test(v.name));
      if (mv) u.voice = mv;
      u.onstart = () => setTalk(true); u.onend = () => setTalk(false);
      speechSynthesis.speak(u);
    }

    function setTalk(on) {
      $('av-inn').classList.toggle('tk', on);
      $('wvs').classList.toggle('on', on);
      $('wl').textContent = on ? 'Speaking…' : 'Waiting…';
      animMouth(on);
    }
    let mRaf = null, mOn = false;
    function animMouth(on) { mOn = on; const lo = $('av-lower'); if (!on) { cancelAnimationFrame(mRaf); lo.setAttribute('d', 'M-20,0 Q0,5 20,0 Q8,3 0,2 Q-8,3 -20,0Z'); return; } (function f() { if (!mOn) return; const o = (Math.sin(Date.now() / 90) * .5 + .5) * 13; lo.setAttribute('d', `M-20,0 Q0,${5 + o} 20,0 Q8,3 0,2 Q-8,3 -20,0Z`); mRaf = requestAnimationFrame(f); })(); }

    function startTimer() { timerSec = 0; clearInterval(timerIv); timerIv = setInterval(() => { timerSec++; const m = String(Math.floor(timerSec / 60)).padStart(2, '0'), s = String(timerSec % 60).padStart(2, '0'); $('tmr').textContent = `${m}:${s}`; }, 1000); }
    function stopTimer() { clearInterval(timerIv); }
    function stopRec() { listening = false; if (recog) { try { recog.onend = null; recog.stop(); } catch (e) { } recog = null; } }

    // ── Common misheard technical words correction map ──
    const techCorrections = {
      'bite on': 'Python', 'python': 'Python', 'pie thon': 'Python', 'by thon': 'Python',
      'java script': 'JavaScript', 'job a script': 'JavaScript', 'javascript': 'JavaScript',
      'see plus plus': 'C++', 'c plus plus': 'C++', 'sea plus plus': 'C++',
      'sequel': 'SQL', 's q l': 'SQL', 'my sequel': 'MySQL', 'my sql': 'MySQL',
      'no js': 'Node.js', 'node js': 'Node.js', 'react js': 'React.js',
      'html': 'HTML', 'css': 'CSS', 'api': 'API', 'apis': 'APIs',
      'jason': 'JSON', 'j son': 'JSON',
      'get hub': 'GitHub', 'git hub': 'GitHub',
      'machine learning': 'machine learning', 'deep learning': 'deep learning',
      'artificial intelligence': 'artificial intelligence',
      'data base': 'database', 'data bases': 'databases',
      'oop': 'OOP', 'object oriented': 'object-oriented',
      'frameworks': 'frameworks', 'frame work': 'framework',
      'algorithm': 'algorithm', 'algo rhythm': 'algorithm', 'all go rhythm': 'algorithm',
      'variable': 'variable', 'very able': 'variable',
      'function': 'function', 'funk shun': 'function',
      'inherits': 'inherits', 'inheritance': 'inheritance', 'in heritage': 'inheritance',
      'polymorphism': 'polymorphism', 'poly morph is m': 'polymorphism',
      'encapsulation': 'encapsulation', 'in capsule ation': 'encapsulation',
      'abstraction': 'abstraction', 'abstract shun': 'abstraction',
      'compiler': 'compiler', 'come piler': 'compiler',
      'interpreter': 'interpreter', 'inter printer': 'interpreter',
      'recursion': 'recursion', 're cushion': 'recursion', 'recur shun': 'recursion',
      'array': 'array', 'a ray': 'array',
      'boolean': 'boolean', 'boo lean': 'boolean',
      'integer': 'integer', 'in teacher': 'integer',
      'string': 'string', 'float': 'float',
      'tuple': 'tuple', 'topple': 'tuple', 'tuh pull': 'tuple',
      'dictionary': 'dictionary', 'diction airy': 'dictionary',
      'decorator': 'decorator', 'deck orator': 'decorator',
      'generator': 'generator', 'general tor': 'generator',
      'iterator': 'iterator', 'it a raider': 'iterator',
      'middleware': 'middleware', 'middle where': 'middleware',
      'backend': 'backend', 'back end': 'backend',
      'frontend': 'frontend', 'front end': 'frontend',
      'deploy': 'deploy', 'deep loy': 'deploy',
      'repository': 'repository', 'repo': 'repo',
      'binary': 'binary', 'buy nary': 'binary',
      'syntax': 'syntax', 'sin tax': 'syntax',
      'debug': 'debug', 'dee bug': 'debug',
      'server': 'server', 'sur ver': 'server',
      'client': 'client', 'cli ent': 'client',
    };

    function cleanTranscript(text) {
      if (!text) return text;
      let cleaned = text;
      // Apply technical word corrections (case-insensitive match, preserve flow)
      for (const [wrong, right] of Object.entries(techCorrections)) {
        const regex = new RegExp('\\b' + wrong.replace(/[.*+?^${}()|[\]\\]/g, '\\$&') + '\\b', 'gi');
        cleaned = cleaned.replace(regex, right);
      }
      // Fix common speech artifacts
      cleaned = cleaned.replace(/\s{2,}/g, ' ');           // collapse multiple spaces
      cleaned = cleaned.replace(/(\b\w+)\s+\1\b/gi, '$1'); // remove immediate word duplicates ("the the" → "the")
      return cleaned.trim();
    }

    $('iv-rec').addEventListener('click', () => {
      speechSynthesis.cancel(); setTalk(false);
      $('rdot').classList.add('live'); $('rlbl').textContent = 'Recording…';
      $('iv-rec').disabled = true; $('iv-stp').disabled = false; $('iv-speak').disabled = true; $('iv-undo').disabled = true;
      startTimer();

      const SR = window.SpeechRecognition || window.webkitSpeechRecognition;

      function fallbackToTyping(reason) {
        $('txb').textContent = '';
        $('txb').contentEditable = "true";
        $('txb').focus();
        $('txb').style.border = "1px solid var(--ac)";
        $('txb').style.padding = "8px";
        $('txb').style.borderRadius = "8px";
        showCheatAlert(reason + " Please type your answer in the box below.");
        listening = true;
      }

      if (!SR) {
        fallbackToTyping("Speech Recognition not supported by your browser.");
      } else {
        // Always try speech recognition first — falls back to typing if it fails
        $('txb').contentEditable = "false";
        $('txb').style.border = "none";
        $('txb').textContent = '…listening…';

        recog = new SR();
        recog.continuous = true;
        recog.interimResults = true;
        recog.lang = 'en-US';
        recog.maxAlternatives = 5;
        let fin = '';

        recog.onresult = e => {
          let tmp = '';
          for (let i = e.resultIndex; i < e.results.length; i++) {
            let best = e.results[i][0];
            for (let j = 1; j < e.results[i].length; j++) {
              if (e.results[i][j].confidence > best.confidence) best = e.results[i][j];
            }
            if (e.results[i].isFinal) {
              fin += best.transcript + ' ';
            } else {
              tmp += best.transcript;
            }
          }
          const display = cleanTranscript((fin + tmp).trim());
          $('txb').textContent = display || '…';
        };

        recog.onerror = err => {
          if (err.error === 'no-speech' || err.error === 'aborted') return;
          console.warn('Speech recognition error:', err.error);
          // If network error, fall back to typing mode automatically
          if (err.error === 'network' || err.error === 'service-not-allowed' || err.error === 'not-allowed') {
            stopRec();
            fallbackToTyping("Speech recognition unavailable.");
          }
        };

        recog.onend = () => {
          if (listening) {
            setTimeout(() => {
              if (listening && recog) { try { recog.start(); } catch (e) { } }
            }, 150);
          }
        };

        listening = true;
        try { recog.start(); } catch (e) {
          console.warn('Recog start error:', e);
          // Fallback if start fails
          $('txb').contentEditable = "true";
          $('txb').textContent = '';
          $('txb').focus();
          showCheatAlert("Microphone error. Please type your answer.");
        }
      }
    });

    $('iv-stp').addEventListener('click', () => {
      stopTimer(); stopRec();
      $('rdot').classList.remove('live'); $('rlbl').textContent = 'Camera on';
      $('iv-stp').disabled = true; $('iv-nxt').disabled = false; $('iv-speak').disabled = false; $('iv-undo').disabled = false;
      const rawAns = $('txb').textContent;
      const cur = allQ[qIdx];
      const cleanAns = (!rawAns || rawAns === '…listening…' || rawAns === '…' || rawAns === 'Your spoken answer will appear here…') ? '' : rawAns.trim();
      savedAns.push({ vq_id: cur.vq_id || null, skill: cur.skill, q: cur.q, a: cur.a || '', ans: cleanAns, dur: timerSec });
      const d = document.createElement('div'); d.className = 'a-item'; d.id = 'ans-item-' + (savedAns.length - 1);
      d.innerHTML = `<small>Q${savedAns.length} · ${cur.skill}</small>${cleanAns || '[No answer recorded - scored as 0]'}`;
      $('ans-list').appendChild(d); $('ans-card').style.display = 'block';
    });

    // UNDO — re-record current answer
    $('iv-undo').addEventListener('click', () => {
      if (!savedAns.length) return;
      // Remove last saved answer
      savedAns.pop();
      const lastItem = $('ans-item-' + savedAns.length);
      if (lastItem) lastItem.remove();
      if (!savedAns.length) $('ans-card').style.display = 'none';
      // Reset UI for re-recording
      $('txb').textContent = 'Your spoken answer will appear here…';
      $('tmr').textContent = '00:00';
      $('iv-nxt').disabled = true; $('iv-undo').disabled = true;
      $('iv-rec').disabled = false; $('iv-speak').disabled = false;
    });

    $('iv-speak').addEventListener('click', () => speakQ(allQ[qIdx].q));
    $('iv-nxt').addEventListener('click', () => { speechSynthesis.cancel(); setTalk(false); qIdx++; $('iv-nxt').disabled = true; $('iv-undo').disabled = true; $('iv-rec').disabled = false; $('tmr').textContent = '00:00'; setTimeout(loadQ, 300); });
    $('iv-start').addEventListener('click', function () { this.disabled = true; $('iv-rec').disabled = false; $('iv-speak').disabled = false; });

    /* ── END → SCORE ── */
    async function endInterview() {
      anticheat = false; speechSynthesis.cancel(); setTalk(false);
      stopFaceDetection();
      if (mediaStream) mediaStream.getTracks().forEach(t => t.stop());
      stopRec();
      showPg('pg-score');
      const el = $('eval-loader'); el.style.display = 'flex';
      await runEval();
    }

    /* ── EVALUATION — save to DB, then evaluate from DB ── */
    async function runEval() {
      const mark = (i, s) => { const el = $('ls-' + i); if (el) el.className = 'ls ' + (s === 'done' ? 'done' : s === 'act' ? 'act' : ''); };

      // Step 1: Save MCQ answers to DB
      mark(0, 'act');
      if (sessionId) {
        try {
          const OPTS = ['A', 'B', 'C', 'D'];
          await api('POST', '/api/session/' + sessionId + '/save-mcq', {
            answers: mcqRes.map((r, i) => ({ question_id: r.question_id, chosen_option: OPTS[r.chosen], question_order: i }))
          });
        } catch (e) { console.warn('MCQ save error:', e); }
      }
      await delay(400); mark(0, 'done');

      // Step 2: Save verbal transcripts to DB
      mark(1, 'act');
      if (sessionId) {
        try {
          await api('POST', '/api/session/' + sessionId + '/save-verbal', {
            answers: savedAns.map((a, i) => ({ vq_id: a.vq_id, transcript: a.ans || '', duration_sec: a.dur || 0, question_order: i }))
          });
        } catch (e) { console.warn('Verbal save error:', e); }
      }
      await delay(400); mark(1, 'done');

      // Step 3-5: Evaluate from DB
      mark(2, 'act'); await delay(300); mark(2, 'done');
      mark(3, 'act');
      let report = null;
      if (sessionId) {
        try {
          report = await api('POST', '/api/session/' + sessionId + '/evaluate', {});
        } catch (e) { console.warn('Evaluate error:', e); }
      }
      await delay(300); mark(3, 'done');
      mark(4, 'act'); await delay(300); mark(4, 'done');
      await delay(200);
      $('eval-loader').style.display = 'none';

      // Use DB report if available, else fallback to local calc
      if (report && report.success) {
        renderReportFromDB(report);
      } else {
        // Fallback local evaluation
        const mcqPct = allMCQ.length ? Math.round((mcqOk / allMCQ.length) * 100) : 0;
        const vScores = savedAns.map((item, i) => { const kws = (item.a || '').toLowerCase().split(/[\s,]+/).filter(w => w.length > 2); const words = (item.ans || '').toLowerCase().split(/\s+/); const matched = kws.filter(k => words.some(w => w.includes(k) || k.includes(w))).length; const kwScore = kws.length > 0 ? Math.round((matched / kws.length) * 100) : 0; const wc = words.filter(w => w.length > 1).length; const bonus = wc > 40 ? 20 : wc > 20 ? 12 : wc > 8 ? 5 : 0; const score = Math.min(95, Math.max(5, kwScore + bonus)); return { idx: i, skill: item.skill, score, note: score >= 70 ? 'Great!' : score >= 45 ? 'Partial.' : 'Expand.' }; });
        const vAvg = vScores.length ? Math.round(vScores.reduce((a, b) => a + b.score, 0) / vScores.length) : 0;
        const overall = Math.round(mcqPct * .35 + vAvg * .65);
        const skillScores = {}; selSkills.forEach(sk => { const vi = vScores.filter(v => v.skill === sk); const mi = mcqRes.filter(r => r.skill === sk); const va = vi.length ? Math.round(vi.reduce((a, b) => a + b.score, 0) / vi.length) : null; const ma = mi.length ? Math.round((mi.filter(r => r.isOk).length / mi.length) * 100) : null; if (va !== null && ma !== null) skillScores[sk] = Math.round(ma * .4 + va * .6); else if (va !== null) skillScores[sk] = va; else if (ma !== null) skillScores[sk] = ma; else skillScores[sk] = 50; });
        const grade = overall >= 85 ? 'Excellent' : overall >= 70 ? 'Good' : overall >= 55 ? 'Average' : 'Needs Practice';
        renderReport({ overall, mcqPct, vAvg, vScores, skillScores, grade });
      }
    }

    /* ── RENDER REPORT FROM DB EVALUATION ── */
    function renderReportFromDB(r) {
      const overall = Math.round(r.overall_score), mcqPct = Math.round(r.mcq_pct), vAvg = Math.round(r.verbal_avg);
      const grade = r.grade, col = overall >= 85 ? '#34d399' : overall >= 70 ? '#38bdf8' : overall >= 55 ? '#fbbf24' : '#f87171';
      const ring = $('ring-fg'); ring.style.stroke = col;
      setTimeout(() => ring.style.strokeDashoffset = 351.86 - (351.86 * (overall / 100)), 120);
      $('ring-n').textContent = overall + '%';
      const emoji = overall >= 85 ? '🌟' : overall >= 70 ? '👍' : overall >= 55 ? '📈' : '📚';
      const gb = overall >= 85 ? 'rgba(52,211,153,.15)' : overall >= 70 ? 'rgba(56,189,248,.15)' : overall >= 55 ? 'rgba(251,191,36,.15)' : 'rgba(248,113,113,.15)';
      const b = $('gbadge'); b.textContent = `${emoji} ${grade}`; b.style.background = gb; b.style.border = `1px solid ${col}50`; b.style.color = col;
      const roleText = r.assigned_role ? ` | 🏆 Shortlisted for: <strong style="color:var(--ok)">${r.assigned_role}</strong>` : '';
      $('cand-sum').innerHTML = `${U.fn || ''} ${U.ln || ''} | MCQ: ${mcqPct}% | Verbal: ${vAvg}% | Session #${sessionId} saved to DB${roleText}`;
      $('f-cor').textContent = r.mcq_correct; $('f-wrg').textContent = r.mcq_total - r.mcq_correct; $('f-pct').textContent = mcqPct + '%';
      // MCQ detail from DB
      const md = $('mcq-detail'); md.innerHTML = '';
      (r.mcq_detail || []).forEach((d, i) => { const el = document.createElement('div'); el.className = 'mcq-item'; el.innerHTML = `<div class="qi"><strong>Q${i + 1} [${d.skill}]</strong> ${d.question}</div><div class="qa-row"><span class="qa-chip ${d.is_correct ? 'chip-ok' : 'chip-bad'}">${d.is_correct ? '✅' : '❌'} Your: ${d.chosen}. ${d.chosen_text}</span>${!d.is_correct ? `<span class="qa-chip chip-ok">✔ DB Answer: ${d.correct}. ${d.correct_text}</span>` : ''}</div>`; md.appendChild(el); });
      // Verbal detail from DB
      const vd = $('verb-detail'); vd.innerHTML = '';
      (r.verbal_detail || []).forEach((v, i) => { const sc = v.ai_score || 0; const bg = sc >= 70 ? 'rgba(52,211,153,.15)' : sc >= 45 ? 'rgba(251,191,36,.15)' : 'rgba(248,113,113,.12)'; const fg = sc >= 70 ? '#34d399' : sc >= 45 ? '#fbbf24' : '#f87171'; const br = sc >= 70 ? 'rgba(52,211,153,.3)' : sc >= 45 ? 'rgba(251,191,36,.3)' : 'rgba(248,113,113,.3)'; const el = document.createElement('div'); el.className = 'verb-item'; el.innerHTML = `<div class="verb-q"><strong>Q${i + 1}</strong> <span style="color:var(--ac);font-size:.7rem">[${v.skill}]</span> ${v.question}</div><div class="verb-ans">${v.transcript || '[No answer]'}</div><div style="display:flex;align-items:center;gap:7px"><span class="verb-pill" style="background:${bg};color:${fg};border:1px solid ${br}">DB Keyword Score: ${sc}/100</span></div><div class="verb-note">💬 ${v.ai_note || ''}</div>`; vd.appendChild(el); });
      // Skill bars from DB
      const sr = $('skill-rows'); sr.innerHTML = '';
      for (const [sk, sc] of Object.entries(r.skill_scores || {})) { const bc = sc >= 85 ? '#34d399' : sc >= 70 ? '#38bdf8' : sc >= 55 ? '#fbbf24' : '#f87171'; const pc = sc >= 85 ? 'var(--ok)' : sc >= 70 ? 'var(--ac)' : sc >= 55 ? 'var(--warn)' : 'var(--bad)'; const row = document.createElement('div'); row.className = 'sk-row'; row.innerHTML = `<div class="sk-nm">${sk}</div><div class="sk-bw"><div class="sk-bf" style="width:0%;background:${bc}" data-w="${sc}"></div></div><div class="sk-pc" style="color:${pc}">${sc}%</div>`; sr.appendChild(row); }
      setTimeout(() => document.querySelectorAll('.sk-bf').forEach(b => b.style.width = b.dataset.w + '%'), 200);
      // Feedback from DB
      const fb = $('fb-list'); fb.innerHTML = '';
      (r.feedback || []).forEach(f => { const d = document.createElement('div'); d.className = 'fbi'; d.innerHTML = `<div class="fbi-ic">${f.icon || '📌'}</div><div class="fbi-tx"><strong>${f.title}</strong><br>${f.body}</div>`; fb.appendChild(d); });
    }

    /* ── RENDER REPORT ── */
    function renderReport({ overall, mcqPct, vAvg, vScores, skillScores, grade }) {
      const col = overall >= 85 ? '#34d399' : overall >= 70 ? '#38bdf8' : overall >= 55 ? '#fbbf24' : '#f87171';
      const ring = $('ring-fg'); ring.style.stroke = col;
      setTimeout(() => ring.style.strokeDashoffset = 351.86 - (351.86 * (overall / 100)), 120);
      $('ring-n').textContent = overall + '%';
      const emoji = overall >= 85 ? '🌟' : overall >= 70 ? '👍' : overall >= 55 ? '📈' : '📚';
      const gb = overall >= 85 ? 'rgba(52,211,153,.15)' : overall >= 70 ? 'rgba(56,189,248,.15)' : overall >= 55 ? 'rgba(251,191,36,.15)' : 'rgba(248,113,113,.15)';
      const b = $('gbadge'); b.textContent = `${emoji} ${grade}`; b.style.background = gb; b.style.border = `1px solid ${col}50`; b.style.color = col;
      $('cand-sum').textContent = `${U.fn || ''} ${U.ln || ''} · MCQ: ${mcqPct}% · Verbal: ${vAvg}%`;

      // MCQ detail
      $('f-cor').textContent = mcqOk; $('f-wrg').textContent = allMCQ.length - mcqOk; $('f-pct').textContent = mcqPct + '%';
      const md = $('mcq-detail'); md.innerHTML = '';
      mcqRes.forEach((r, i) => {
        const d = document.createElement('div'); d.className = 'mcq-item';
        const L = ['A', 'B', 'C', 'D'];
        d.innerHTML = `<div class="qi"><strong>Q${i + 1} [${r.skill}]</strong> ${r.q}</div>
      <div class="qa-row">
        <span class="qa-chip ${r.isOk ? 'chip-ok' : 'chip-bad'}">${r.isOk ? '✅' : '❌'} Your: ${L[r.chosen]}. ${r.opts[r.chosen]}</span>
        ${!r.isOk ? `<span class="qa-chip chip-ok">✔ Correct: ${L[r.correct]}. ${r.opts[r.correct]}</span>` : ''}
      </div>`;
        md.appendChild(d);
      });

      // Verbal detail
      const vd = $('verb-detail'); vd.innerHTML = '';
      const vMap = {}; vScores.forEach(v => vMap[v.idx] = v);
      savedAns.forEach((item, i) => {
        const ev = vMap[i] || { score: 0, note: 'Not scored.' };
        const sc = ev.score;
        const bg = sc >= 70 ? 'rgba(52,211,153,.15)' : sc >= 45 ? 'rgba(251,191,36,.15)' : 'rgba(248,113,113,.12)';
        const fg = sc >= 70 ? '#34d399' : sc >= 45 ? '#fbbf24' : '#f87171';
        const br = sc >= 70 ? 'rgba(52,211,153,.3)' : sc >= 45 ? 'rgba(251,191,36,.3)' : 'rgba(248,113,113,.3)';
        const d = document.createElement('div'); d.className = 'verb-item';
        d.innerHTML = `<div class="verb-q"><strong>Q${i + 1}</strong> <span style="color:var(--ac);font-size:.7rem;margin-left:3px">[${item.skill}]</span> ${item.q}</div>
      <div class="verb-ans">${item.ans || '[No answer recorded]'}</div>
      <div style="display:flex;align-items:center;gap:7px">
        <span class="verb-pill" style="background:${bg};color:${fg};border:1px solid ${br}">DB Keyword Score: ${sc}/100</span>
        <span style="font-size:.7rem;color:var(--mu)">⏱ ${item.dur}s</span>
      </div>
      <div class="verb-note">💬 ${ev.note}</div>`;
        vd.appendChild(d);
      });

      // Skill bars
      const sr = $('skill-rows'); sr.innerHTML = '';
      for (const [sk, sc] of Object.entries(skillScores)) {
        const bc = sc >= 85 ? '#34d399' : sc >= 70 ? '#38bdf8' : sc >= 55 ? '#fbbf24' : '#f87171';
        const pc = sc >= 85 ? 'var(--ok)' : sc >= 70 ? 'var(--ac)' : sc >= 55 ? 'var(--warn)' : 'var(--bad)';
        const row = document.createElement('div'); row.className = 'sk-row';
        row.innerHTML = `<div class="sk-nm">${sk}</div><div class="sk-bw"><div class="sk-bf" style="width:0%;background:${bc}" data-w="${sc}"></div></div><div class="sk-pc" style="color:${pc}">${sc}%</div>`;
        sr.appendChild(row);
      }
      setTimeout(() => document.querySelectorAll('.sk-bf').forEach(b => b.style.width = b.dataset.w + '%'), 200);

      // Feedback
      const fb = $('fb-list'); fb.innerHTML = '';
      const feed = [
        { icon: '📊', title: 'Performance Summary', body: `You scored ${overall}% overall — MCQ: ${mcqPct}%, Verbal average: ${vAvg}%.` },
        vAvg < 50 ? { icon: '🎤', title: 'Improve Verbal Answers', body: 'Aim for 30–60 second responses with concrete technical examples. Try to use domain-specific terms.' } :
          vAvg < 70 ? { icon: '🎤', title: 'Strengthen Verbal Depth', body: "Good start! Add specific project examples and relate concepts to real-world usage." } :
            { icon: '✅', title: 'Strong Communication', body: 'Excellent verbal responses! Keep up the detailed, example-driven answers.' }
      ];
      const weak = Object.entries(skillScores).filter(([_, s]) => s < 60).map(([sk]) => sk);
      if (weak.length) feed.push({ icon: '📚', title: 'Focus Areas', body: `Revise: ${weak.join(', ')}. Practice explaining fundamentals out loud.` });
      if (mcqPct < 60) feed.push({ icon: '❓', title: 'Revise MCQ Concepts', body: 'Review fundamentals for your selected skills. Practice at GeeksforGeeks or LeetCode daily.' });
      feed.push({ icon: '🚀', title: 'Next Steps', body: 'Build projects on GitHub, solve coding challenges daily, and schedule regular mock interviews to improve consistently.' });
      feed.forEach(f => { const d = document.createElement('div'); d.className = 'fbi'; d.innerHTML = `<div class="fbi-ic">${f.icon}</div><div class="fbi-tx"><strong>${f.title}</strong><br>${f.body}</div>`; fb.appendChild(d); });
    }

    speechSynthesis.onvoiceschanged = () => { };
  </script>
</body>

</html>
```

---

## 2. Admin Dashboard (`frontend/admin.html`)
```html
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>SmartInterview.AI — Admin Panel</title>
  <link
    href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=Inter:wght@300;400;500;600&display=swap"
    rel="stylesheet" />
  <style>
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0
    }

    :root {
      --bg: #030508;
      --fg: #f4f5f7;
      --ac: #3b82f6;
      --ac-hv: #2563eb;
      --bd: rgba(255, 255, 255, .08);
      --sbg: rgba(255, 255, 255, .03);
      --err: #ef4444;
      --ok: #10b981;
    }

    body {
      background: var(--bg);
      color: var(--fg);
      font-family: 'Inter', sans-serif;
      line-height: 1.5;
      min-height: 100vh;
    }

    h1,
    h2,
    h3 {
      font-family: 'Syne', sans-serif;
      font-weight: 700;
    }

    .hd {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 1.5rem 2rem;
      border-bottom: 1px solid var(--bd);
      background: rgba(3, 5, 8, .8);
      backdrop-filter: blur(10px);
      position: sticky;
      top: 0;
      z-index: 10;
    }

    .logo {
      font-size: 1.5rem;
      font-weight: 800;
      color: var(--ac);
      display: flex;
      align-items: center;
      gap: .5rem
    }

    .logo-ic {
      background: linear-gradient(135deg, #3b82f6, #8b5cf6);
      color: #fff;
      width: 32px;
      height: 32px;
      border-radius: 8px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 1rem
    }

    /* Login */
    #pg-login {
      display: flex;
      align-items: center;
      justify-content: center;
      height: 100vh;
      background: radial-gradient(circle at top right, rgba(59, 130, 246, .15), transparent 40%), var(--bg);
    }

    .lg-bx {
      background: var(--sbg);
      border: 1px solid var(--bd);
      padding: 3rem;
      border-radius: 24px;
      width: 100%;
      max-width: 400px;
      text-align: center;
      box-shadow: 0 24px 48px rgba(0, 0, 0, .4);
    }

    .lg-bx h2 {
      font-size: 2rem;
      margin-bottom: 1.5rem;
      background: linear-gradient(to right, #fff, #a5b4fc);
      -webkit-background-clip: text;
      color: transparent;
      background-clip: text;
    }

    .inp {
      width: 100%;
      padding: 1rem;
      background: rgba(255, 255, 255, .05);
      border: 1px solid var(--bd);
      border-radius: 12px;
      color: var(--fg);
      margin-bottom: 1rem;
      font-size: 1rem;
      outline: none;
      transition: .2s;
    }

    .inp:focus {
      border-color: var(--ac);
      background: rgba(255, 255, 255, .08);
    }

    .btn {
      width: 100%;
      padding: 1rem;
      background: var(--ac);
      color: #fff;
      border: none;
      border-radius: 12px;
      font-weight: 600;
      font-size: 1rem;
      cursor: pointer;
      transition: .2s;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      gap: .5rem;
    }

    .btn:hover {
      background: var(--ac-hv);
      transform: translateY(-2px);
      box-shadow: 0 8px 16px rgba(59, 130, 246, .2);
    }

    .btn-sm {
      padding: .5rem 1rem;
      font-size: .875rem;
      border-radius: 8px;
      width: auto;
    }

    .btn-del {
      background: var(--err);
    }

    .btn-del:hover {
      background: #dc2626;
      box-shadow: 0 8px 16px rgba(239, 68, 68, .2);
    }

    .btn-mail {
      background: linear-gradient(135deg, #10b981, #059669);
    }

    .btn-mail:hover {
      background: #047857;
      box-shadow: 0 8px 16px rgba(16, 185, 129, .25);
    }

    .btn-mail-all {
      background: linear-gradient(135deg, #8b5cf6, #6d28d9);
    }

    .btn-mail-all:hover {
      background: #5b21b6;
      box-shadow: 0 8px 16px rgba(139, 92, 246, .25);
    }

    /* Dashboard */
    #pg-dash {
      display: none;
    }

    .main {
      display: flex;
      min-height: calc(100vh - 73px);
    }

    .side {
      width: 260px;
      border-right: 1px solid var(--bd);
      padding: 2rem 1rem;
    }

    .nv {
      display: flex;
      flex-direction: column;
      gap: .5rem;
    }

    .nv-it {
      padding: .75rem 1rem;
      border-radius: 12px;
      cursor: pointer;
      color: #9ca3af;
      font-weight: 500;
      transition: .2s;
      display: flex;
      align-items: center;
      gap: .75rem;
    }

    .nv-it:hover {
      color: var(--fg);
      background: var(--sbg);
    }

    .nv-it.act {
      color: var(--fg);
      background: rgba(59, 130, 246, .1);
      border-left: 3px solid var(--ac);
    }

    .content {
      flex: 1;
      padding: 2rem;
      overflow-y: auto;
    }

    .sect {
      display: none;
    }

    .sect.act {
      display: block;
    }

    .sh {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 2rem;
    }

    .sh h2 {
      font-size: 1.8rem;
    }

    /* Tables */
    table {
      width: 100%;
      border-collapse: collapse;
      background: var(--sbg);
      border-radius: 16px;
      overflow: hidden;
    }

    th,
    td {
      padding: 1rem;
      text-align: left;
      border-bottom: 1px solid var(--bd);
    }

    th {
      background: rgba(255, 255, 255, .02);
      font-weight: 600;
      color: #9ca3af;
      text-transform: uppercase;
      font-size: .75rem;
      letter-spacing: 1px;
    }

    tr:last-child td {
      border-bottom: none;
    }

    tr:hover td {
      background: rgba(255, 255, 255, .01);
    }

    .td-act {
      display: flex;
      gap: .5rem;
    }

    /* Modal */
    .mod-w {
      position: fixed;
      inset: 0;
      background: rgba(0, 0, 0, .8);
      backdrop-filter: blur(5px);
      display: none;
      align-items: center;
      justify-content: center;
      z-index: 100;
    }

    .mod {
      background: #0a0c10;
      border: 1px solid var(--bd);
      padding: 2rem;
      border-radius: 24px;
      width: 100%;
      max-width: 600px;
      box-shadow: 0 24px 48px rgba(0, 0, 0, .5);
      max-height: 90vh;
      overflow-y: auto;
    }

    .mod h3 {
      margin-bottom: 1.5rem;
      font-size: 1.5rem;
    }

    .frm-row {
      margin-bottom: 1rem;
    }

    .frm-lbl {
      display: block;
      margin-bottom: .5rem;
      font-size: .875rem;
      color: #9ca3af;
    }

    select.inp {
      appearance: none;
    }

    textarea.inp {
      resize: vertical;
      min-height: 100px;
    }

    .mod-ft {
      display: flex;
      justify-content: flex-end;
      gap: 1rem;
      margin-top: 2rem;
    }

    .btn-gh {
      background: transparent;
      border: 1px solid var(--bd);
      color: var(--fg);
    }

    .btn-gh:hover {
      background: var(--sbg);
    }

    /* Badges */
    .bdg {
      padding: .25rem .75rem;
      border-radius: 99px;
      font-size: .75rem;
      font-weight: 600;
    }

    .bdg-ok {
      background: rgba(16, 185, 129, .1);
      color: var(--ok);
    }

    .bdg-ng {
      background: rgba(239, 68, 68, .1);
      color: var(--err);
    }

    .bdg-pn {
      background: rgba(245, 158, 11, .1);
      color: #f59e0b;
    }

    .bdg-info {
      background: rgba(56, 189, 248, .1);
      color: var(--ac);
      display: inline-block;
    }

    #toast {
      position: fixed;
      bottom: 2rem;
      right: 2rem;
      background: var(--ac);
      color: #fff;
      padding: 1rem 2rem;
      border-radius: 12px;
      font-weight: 500;
      transform: translateY(150%);
      transition: .3s cubic-bezier(.4, 0, .2, 1);
      z-index: 999;
    }

    #toast.show {
      transform: translateY(0);
    }
  </style>
</head>

<body>


  <!-- Login -->
  <div id="pg-login">
    <div class="lg-bx">
      <div class="logo" style="justify-content:center;margin-bottom:2rem">
        <div class="logo-ic">SI</div>Admin Panel
      </div>
      <input type="email" id="lg-em" class="inp" placeholder="Admin Email" value="admin@smartinterview.ai" />
      <input type="password" id="lg-pw" class="inp" placeholder="Password" value="admin123" />
      <button class="btn" onclick="login()">Login to Dashboard →</button>
      <div id="lg-err" style="color:var(--err);margin-top:1rem;display:none;"></div>
    </div>
  </div>

  <!-- Dashboard -->
  <div id="pg-dash">
    <div class="hd">
      <div class="logo">
        <div class="logo-ic">SI</div>SmartInterview.AI Admin
      </div>
      <div style="display:flex;gap:1rem">
        <button class="btn btn-sm" onclick="window.location.href='/'" style="background:var(--ac); color:#fff; border:1px solid #fff; padding:0.4rem 1.2rem; border-radius:8px; font-weight:600;">← Back to Portal</button>
        <button class="btn btn-sm btn-gh" onclick="logout()">Log Out</button>
      </div>
    </div>
    <div class="main">
      <div class="side">
        <div class="nv">
          <div class="nv-it act" onclick="nav('s-rep')">📊 Performance Reports</div>
          <div class="nv-it" onclick="nav('s-short')" style="color:var(--ac)">🏆 Shortlisted (50%+)</div>
          <div class="nv-it" onclick="nav('s-ski')">💼 Job Roles & Skills</div>
          <div class="nv-it" onclick="nav('s-mcq')">📝 MCQ Questions</div>
          <div class="nv-it" onclick="nav('s-ver')">🎙️ Verbal Questions</div>
        </div>
      </div>

      <div class="content">
        <!-- Reports -->
        <div class="sect act" id="s-rep">
          <div class="sh">
            <h2>Candidates & Reports</h2>
            <div style="display:flex;gap:1rem">
              <input type="text" class="inp" id="f-cand" placeholder="Search by name/email..." onkeyup="filtCand()"
                style="margin:0;width:250px;padding:.5rem 1rem" />
            </div>
          </div>
          <table>
            <thead>
              <tr>
                <th>ID</th>
                <th>Candidate</th>
                <th>Email / Phone</th>
                <th>Status</th>
                <th>Strikes</th>
                <th>Termination Reason</th>
                <th>Overall Score</th>
                <th>Grade</th>
                <th>Date</th>
              </tr>
            </thead>
            <tbody id="tb-cand"></tbody>
          </table>
        </div>

        <!-- Shortlisted Candidates -->
        <div class="sect" id="s-short">
          <div class="sh">
            <h2>Shortlisted Candidates (Score > 50%)</h2>
            <button class="btn btn-sm btn-mail-all" onclick="emailAllShortlisted()">📧 Email All Shortlisted</button>
          </div>
          <table>
            <thead>
              <tr>
                <th>ID</th>
                <th>Candidate Name</th>
                <th>Contact</th>
                <th>Overall Score</th>
                <th>Shortlisted Role</th>
                <th>Skill Breakdown</th>
                <th>Shortlisted Date</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody id="tb-short"></tbody>
          </table>
        </div>

        <!-- Skills -->
        <div class="sect" id="s-ski">
          <div class="sh">
            <h2>Job Roles & Skills</h2>
            <button class="btn btn-sm" onclick="openMod('m-ski')">+ Add Skill</button>
          </div>
          <table>
            <thead>
              <tr>
                <th>ID</th>
                <th>Skill Name</th>
                <th>Category</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody id="tb-ski"></tbody>
          </table>
        </div>

        <!-- MCQs -->
        <div class="sect" id="s-mcq">
          <div class="sh">
            <h2>MCQ Questions</h2>
            <button class="btn btn-sm" onclick="openMod('m-mcq')">+ Add MCQ</button>
          </div>
          <table>
            <thead>
              <tr>
                <th>ID</th>
                <th>Skill</th>
                <th>Question</th>
                <th>Ans</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody id="tb-mcq"></tbody>
          </table>
        </div>

        <!-- Verbal -->
        <div class="sect" id="s-ver">
          <div class="sh">
            <h2>Verbal Questions</h2>
            <button class="btn btn-sm" onclick="openMod('m-ver')">+ Add Verbal Q</button>
          </div>
          <table>
            <thead>
              <tr>
                <th>ID</th>
                <th>Skill</th>
                <th>Question</th>
                <th>Keywords</th>
                <th>Answers</th>
                <th>Actions</th>
              </tr>
            </thead>
            <tbody id="tb-ver"></tbody>
          </table>
        </div>
      </div>
    </div>
  </div>

  <!-- MODALS -->
  <!-- Skill Modal -->
  <div class="mod-w" id="m-ski">
    <div class="mod">
      <h3 id="ski-tit">Add Skill</h3>
      <input type="hidden" id="sk-id">
      <div class="frm-row"><label class="frm-lbl">Skill Name</label><input type="text" id="sk-nm" class="inp" /></div>
      <div class="frm-row"><label class="frm-lbl">Category</label>
        <select id="sk-cat" class="inp">
          <option value="Programming">Programming</option>
          <option value="Web & Databases">Web & Databases</option>
          <option value="Data Science & AI">Data Science & AI</option>
          <option value="Tools & Platforms">Tools & Platforms</option>
          <option value="CS Theory">CS Theory</option>
        </select>
      </div>
      <div class="mod-ft">
        <button class="btn btn-sm btn-gh" onclick="closeMod('m-ski')">Cancel</button>
        <button class="btn btn-sm" onclick="saveSki()">Save Skill</button>
      </div>
    </div>
  </div>

  <!-- MCQ Modal -->
  <div class="mod-w" id="m-mcq">
    <div class="mod">
      <h3 id="mcq-tit">Add MCQ</h3>
      <input type="hidden" id="mq-id">
      <div class="frm-row"><label class="frm-lbl">Skill</label><select id="mq-sk" class="inp dyn-sk"></select></div>
      <div class="frm-row"><label class="frm-lbl">Question</label><textarea id="mq-q" class="inp"></textarea></div>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem">
        <div class="frm-row"><label class="frm-lbl">Option A</label><input type="text" id="mq-a" class="inp" /></div>
        <div class="frm-row"><label class="frm-lbl">Option B</label><input type="text" id="mq-b" class="inp" /></div>
        <div class="frm-row"><label class="frm-lbl">Option C</label><input type="text" id="mq-c" class="inp" /></div>
        <div class="frm-row"><label class="frm-lbl">Option D</label><input type="text" id="mq-d" class="inp" /></div>
      </div>
      <div class="frm-row"><label class="frm-lbl">Correct Option</label>
        <select id="mq-ans" class="inp">
          <option value="A">A</option>
          <option value="B">B</option>
          <option value="C">C</option>
          <option value="D">D</option>
        </select>
      </div>
      <div class="frm-row"><label class="frm-lbl">Explanation</label><textarea id="mq-exp" class="inp"></textarea></div>
      <div class="mod-ft">
        <button class="btn btn-sm btn-gh" onclick="closeMod('m-mcq')">Cancel</button>
        <button class="btn btn-sm" onclick="saveMCQ()">Save MCQ</button>
      </div>
    </div>
  </div>

  <!-- Verbal Modal -->
  <div class="mod-w" id="m-ver">
    <div class="mod">
      <h3 id="ver-tit">Add Verbal Question</h3>
      <input type="hidden" id="vq-id">
      <div class="frm-row"><label class="frm-lbl">Skill</label><select id="vq-sk" class="inp dyn-sk"></select></div>
      <div class="frm-row"><label class="frm-lbl">Question Text</label><textarea id="vq-q" class="inp"></textarea></div>
      <div class="frm-row"><label class="frm-lbl">Ideal Keywords (comma separated)</label><textarea id="vq-kw"
          class="inp" placeholder="e.g. list, array, iteration, structure"></textarea></div>
      <div class="frm-row"><label class="frm-lbl">Basic Answer (Reference)</label><textarea id="vq-ans" class="inp"
          placeholder="Provide a basic sample answer for reference"></textarea></div>
      <div class="mod-ft">
        <button class="btn btn-sm btn-gh" onclick="closeMod('m-ver')">Cancel</button>
        <button class="btn btn-sm" onclick="saveVer()">Save Question</button>
      </div>
    </div>
  </div>

  <div id="toast">Saved successfully.</div>

  <script>
    const $ = id => document.getElementById(id);
    let tkn = localStorage.getItem('ad_tkn');
    let allSkills = [], allCands = [];

    if (tkn) { $('pg-login').style.display = 'none'; $('pg-dash').style.display = 'block'; loadAll(); }
    else { $('pg-login').style.display = 'flex'; $('pg-dash').style.display = 'none'; }

    function toast(msg) { $('toast').textContent = msg; $('toast').classList.add('show'); setTimeout(() => $('toast').classList.remove('show'), 3000); }

    async function api(path, req = {}) {
      const opts = { method: req.method || 'GET', headers: { 'Content-Type': 'application/json' } };
      if (req.body) opts.body = JSON.stringify(req.body);
      const r = await fetch(path, opts);
      const d = await r.json();
      if (!d.success && r.status === 401) logout();
      if (!d.success) throw new Error(d.message || 'API Error');
      return d;
    }

    async function login() {
      try {
        const d = await api('/api/admin/login', { method: 'POST', body: { email: $('lg-em').value, password: $('lg-pw').value } });
        localStorage.setItem('ad_tkn', d.token);
        $('pg-login').style.display = 'none'; $('pg-dash').style.display = 'block';
        loadAll();
      } catch (e) { $('lg-err').textContent = e.message; $('lg-err').style.display = 'block'; }
    }

    function logout() { localStorage.removeItem('ad_tkn'); location.reload(); }

    function nav(id) {
      document.querySelectorAll('.sect').forEach(el => el.classList.remove('act'));
      document.querySelectorAll('.nv-it').forEach(el => el.classList.remove('act'));
      $(id).classList.add('act');
      event.target.classList.add('act');
    }

    function openMod(id, clear = true) {
      if (clear) document.querySelectorAll(`#${id} .inp`).forEach(i => i.value = '');
      $(id).style.display = 'flex';
    }
    function closeMod(id) { $(id).style.display = 'none'; }

    async function loadAll() {
      try {
        const [skR, mcqR, verR, candR, shortR] = await Promise.all([
          api('/api/admin/skills'), api('/api/admin/mcq'), api('/api/admin/verbal'), api('/api/admin/candidates'), api('/api/admin/shortlisted')
        ]);

        // Skills
        allSkills = skR.skills;
        let skH = '', dynH = '';
        allSkills.forEach(s => {
          skH += `<tr><td>${s.skill_id}</td><td><b>${s.skill_name}</b></td><td>${s.category}</td>
              <td class="td-act"><button class="btn btn-sm btn-gh" onclick="edSki(${s.skill_id},'${s.skill_name.replace(/'/g, "\\'")}','${s.category}')">Edit</button>
              <button class="btn btn-sm btn-del" onclick="delSki(${s.skill_id})">Del</button></td></tr>`;
          dynH += `<option value="${s.skill_id}">${s.skill_name}</option>`;
        });
        $('tb-ski').innerHTML = skH;
        document.querySelectorAll('.dyn-sk').forEach(el => el.innerHTML = dynH);

        // MCQs
        let mcH = '';
        window.g_mcq = mcqR.questions;
        mcqR.questions.forEach(q => {
          mcH += `<tr><td>${q.question_id}</td><td>${q.skill_name || 'N/A'}</td><td><div style="max-width:300px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${q.question_text}</div></td><td>${q.correct_option}</td>
              <td class="td-act"><button class="btn btn-sm btn-gh" onclick="edMCQ(${q.question_id})">Edit</button>
              <button class="btn btn-sm btn-del" onclick="delMCQ(${q.question_id})">Del</button></td></tr>`;
        });
        $('tb-mcq').innerHTML = mcH;

        // Verbal
        let vrH = '';
        window.g_ver = verR.questions;
        verR.questions.forEach(q => {
          vrH += `<tr><td>${q.vq_id}</td><td>${q.skill_name || 'N/A'}</td><td><div style="max-width:300px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${q.question_text}</div></td>
              <td><div style="max-width:150px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${q.ideal_keywords}</div></td>
              <td><div style="max-width:200px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;color:var(--mu)">${q.answers || '-'}</div></td>
              <td class="td-act"><button class="btn btn-sm btn-gh" onclick="edVer(${q.vq_id})">Edit</button>
              <button class="btn btn-sm btn-del" onclick="delVer(${q.vq_id})">Del</button></td></tr>`;
        });
        $('tb-ver').innerHTML = vrH;

        // Candidates
        allCands = candR.candidates;
        renderCands();

        // Shortlisted
        let shH = '';
        window.g_shortlisted = shortR.shortlisted;
        shortR.shortlisted.forEach(c => {
          let skillHtml = '';
          let skillText = '';
          if (c.skill_scores) {
            for (const [sk, sc] of Object.entries(c.skill_scores)) {
              skillHtml += `<div style="font-size:11px"><span style="color:var(--mu)">${sk}:</span> <b>${sc}%</b></div>`;
              skillText += `${sk}: ${sc}%\n`;
            }
          }
          shH += `<tr>
        <td>${c.candidate_id || '-'}</td>
        <td><b>${c.first_name} ${c.last_name}</b></td>
        <td>${c.email}<br><small>${c.phone}</small></td>
        <td><span class="bdg bdg-ok">${c.overall_score}%</span></td>
        <td><span class="bdg bdg-info">${c.assigned_role || 'General Engineer'}</span></td>
        <td>${skillHtml || '-'}</td>
        <td><small>${new Date(c.created_at).toLocaleString()}</small></td>
        <td><button class="btn btn-sm btn-mail" onclick="emailCandidate('${c.email}','${c.first_name}','${c.last_name}',${c.overall_score},'${c.assigned_role || 'General Engineer'}')">📧 Send Email</button></td>
      </tr>`;
        });
        $('tb-short').innerHTML = shH;
      } catch (e) { console.error(e); alert('Error loading data'); }
    }

    function renderCands() {
      const f = $('f-cand').value.toLowerCase();
      let ch = '';
      allCands.forEach(c => {
        if (f && !(c.first_name.toLowerCase().includes(f) || c.last_name.toLowerCase().includes(f) || c.email.toLowerCase().includes(f))) return;
        const st = c.status === 'completed' ? 'ok' : c.status === 'terminated' ? 'ng' : 'pn';
        const stat = `<span class="bdg bdg-${st}">${c.status}</span>`;
        const strikes = c.cheat_warnings || 0;
        const termReason = c.termination_reason ? `<span style="color:var(--err);font-size:0.8rem;max-width:150px;display:block;white-space:normal">${c.termination_reason}</span>` : '-';
        const strikeBadge = strikes > 0 ? `<span class="bdg bdg-${strikes >= 3 ? 'ng' : 'warn'}">${strikes} Warnings</span>` : '<span style="color:var(--mu)">None</span>';

        ch += `<tr>
      <td>${c.candidate_id}</td>
      <td><b>${c.first_name} ${c.last_name}</b><br><small style="color:var(--mu)">${c.degree || 'N/A'}</small></td>
      <td>${c.email}<br><small>${c.phone}</small></td>
      <td>${stat}</td>
      <td>${strikeBadge}</td>
      <td>${termReason}</td>
      <td><b>${c.overall_score != null ? c.overall_score + '%' : '-'}</b></td>
      <td><span class="bdg bdg-ok">${c.grade || '-'}</span></td>
      <td><small>${c.started_at ? new Date(c.started_at).toLocaleString() : '-'}</small></td>
    </tr>`;
      });
      $('tb-cand').innerHTML = ch;
    }
    function filtCand() { renderCands(); }

    /* Skill Actions */
    async function saveSki() {
      await api('/api/admin/skills', { method: 'POST', body: { skill_id: $('sk-id').value, skill_name: $('sk-nm').value, category: $('sk-cat').value } });
      closeMod('m-ski'); toast('Skill saved'); loadAll();
    }
    function edSki(id, nm, cat) { $('ski-tit').textContent = 'Edit Skill'; $('sk-id').value = id; $('sk-nm').value = nm; $('sk-cat').value = cat; openMod('m-ski', false); }
    async function delSki(id) { if (confirm('Delete this skill?')) { await api('/api/admin/skills?id=' + id, { method: 'DELETE' }); loadAll(); toast('Deleted'); } }

    /* MCQ Actions */
    async function saveMCQ() {
      await api('/api/admin/mcq', {
        method: 'POST', body: {
          question_id: $('mq-id').value, skill_id: $('mq-sk').value, question_text: $('mq-q').value,
          option_a: $('mq-a').value, option_b: $('mq-b').value, option_c: $('mq-c').value, option_d: $('mq-d').value,
          correct_option: $('mq-ans').value, explanation: $('mq-exp').value
        }
      });
      closeMod('m-mcq'); toast('MCQ saved'); loadAll();
    }
    function edMCQ(id) {
      const q = window.g_mcq.find(x => x.question_id === id);
      $('mcq-tit').textContent = 'Edit MCQ'; $('mq-id').value = q.question_id; $('mq-sk').value = q.skill_id;
      $('mq-q').value = q.question_text; $('mq-a').value = q.option_a; $('mq-b').value = q.option_b; $('mq-c').value = q.option_c; $('mq-d').value = q.option_d;
      $('mq-ans').value = q.correct_option; $('mq-exp').value = q.explanation;
      openMod('m-mcq', false);
    }
    async function delMCQ(id) { if (confirm('Delete MCQ?')) { await api('/api/admin/mcq?id=' + id, { method: 'DELETE' }); loadAll(); toast('Deleted'); } }

    /* Verbal Actions */
    async function saveVer() {
      await api('/api/admin/verbal', {
        method: 'POST', body: {
          vq_id: $('vq-id').value, skill_id: $('vq-sk').value, question_text: $('vq-q').value, ideal_keywords: $('vq-kw').value, answers: $('vq-ans').value
        }
      });
      closeMod('m-ver'); toast('Verbal question saved'); loadAll();
    }
    function edVer(id) {
      const q = window.g_ver.find(x => x.vq_id === id);
      $('ver-tit').textContent = 'Edit Verbal'; $('vq-id').value = q.vq_id; $('vq-sk').value = q.skill_id;
      $('vq-q').value = q.question_text; $('vq-kw').value = q.ideal_keywords; $('vq-ans').value = q.answers || '';
      openMod('m-ver', false);
    }
    async function delVer(id) { if (confirm('Delete Verbal Q?')) { await api('/api/admin/verbal?id=' + id, { method: 'DELETE' }); loadAll(); toast('Deleted'); } }

    /* ── Email Functions ── */
    function emailCandidate(email, firstName, lastName, score, role) {
      const subject = encodeURIComponent(`Congratulations! You have been shortlisted for ${role} — SmartInterview.AI`);
      const body = encodeURIComponent(
        `Dear ${firstName} ${lastName},\n\n` +
        `Congratulations! We are pleased to inform you that you have been shortlisted for the role of "${role}" based on your outstanding performance in the SmartInterview.AI assessment.\n\n` +
        `Your Overall Score: ${score}%\n\n` +
        `Our HR team will be in touch with you shortly regarding the next steps in the recruitment process.\n\n` +
        `Best Regards,\nSmartInterview.AI Recruitment Team`
      );
      window.open(`mailto:${email}?subject=${subject}&body=${body}`, '_blank');
      toast(`Email draft opened for ${firstName} ${lastName}`);
    }

    function emailAllShortlisted() {
      const list = window.g_shortlisted || [];
      if (!list.length) { toast('No shortlisted candidates to email'); return; }
      const emails = list.map(c => c.email).join(',');
      const subject = encodeURIComponent('Congratulations! You have been shortlisted — SmartInterview.AI');
      const body = encodeURIComponent(
        `Dear Candidate,\n\n` +
        `Congratulations! We are pleased to inform you that you have been shortlisted based on your outstanding performance in the SmartInterview.AI assessment.\n\n` +
        `Our HR team will be in touch with you shortly regarding the next steps in the recruitment process.\n\n` +
        `Best Regards,\nSmartInterview.AI Recruitment Team`
      );
      window.open(`mailto:${emails}?subject=${subject}&body=${body}`, '_blank');
      toast(`Email draft opened for ${list.length} candidates`);
    }
  </script>
</body>

</html>
```

---

## 3. System Portal Landing Page (`backend/public/index.html`)
```html
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width,initial-scale=1"/>
<title>SmartInterview.AI — Full System</title>
<meta name="description" content="AI-powered mock interview system with MCQ and verbal rounds, skill-based question generation, and automated scoring."/>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:ital,wght@0,300;0,400;0,500;1,400&display=swap" rel="stylesheet"/>
<style>
*{box-sizing:border-box;margin:0;padding:0}
:root{
  --bg:#07090f;--s1:#0d1117;--s2:#141b26;--s3:#1c2535;
  --b1:rgba(255,255,255,0.06);--b2:rgba(255,255,255,0.11);
  --ac:#38bdf8;--ac2:#818cf8;--ac3:#34d399;
  --tx:#eef2ff;--mu:#7c8db5;
  --ok:#34d399;--warn:#fbbf24;--bad:#f87171;
}
body{font-family:'DM Sans',sans-serif;background:var(--bg);color:var(--tx);min-height:100vh;overflow-x:hidden}
body::before{content:'';position:fixed;inset:0;z-index:0;pointer-events:none;
  background:radial-gradient(ellipse 70% 50% at 15% 25%,rgba(56,189,248,.07) 0%,transparent 65%),
             radial-gradient(ellipse 55% 45% at 85% 75%,rgba(129,140,248,.06) 0%,transparent 65%)}

/* PAGES */
.pg{display:none;position:relative;z-index:1;min-height:100vh;padding:1.5rem 1rem;align-items:center;justify-content:center;flex-direction:column}
.pg.on{display:flex}

/* CARD */
.card{background:var(--s1);border:1px solid var(--b1);border-radius:22px;padding:2rem 2.2rem;width:100%;max-width:660px;position:relative;overflow:hidden;animation:fadeUp .4s ease both}
.card::before{content:'';position:absolute;top:0;left:0;right:0;height:1px;background:linear-gradient(90deg,transparent,rgba(56,189,248,.35),transparent)}
@keyframes fadeUp{from{opacity:0;transform:translateY(18px)}to{opacity:1;transform:translateY(0)}}

/* LOGO */
.logo{display:flex;align-items:center;gap:.65rem;margin-bottom:1.6rem}
.logo-ic{width:36px;height:36px;background:linear-gradient(135deg,var(--ac),var(--ac2));border-radius:9px;display:flex;align-items:center;justify-content:center;font-family:'Syne',sans-serif;font-weight:800;font-size:14px;color:#07090f;flex-shrink:0}
.logo-tx{font-family:'Syne',sans-serif;font-weight:700;font-size:1rem;background:linear-gradient(90deg,var(--ac),var(--ac2));-webkit-background-clip:text;-webkit-text-fill-color:transparent}

/* STEP BAR */
.sbar{display:flex;gap:4px;margin-bottom:1.6rem}
.sb{height:3px;flex:1;border-radius:99px;background:var(--b2);transition:.4s}
.sb.done{background:var(--ac)}.sb.act{background:linear-gradient(90deg,var(--ac),var(--ac2))}

h2{font-family:'Syne',sans-serif;font-size:1.4rem;font-weight:700;margin-bottom:.3rem}
.sub{color:var(--mu);font-size:.85rem;margin-bottom:1.4rem;line-height:1.55}
.sec-lbl{font-size:.7rem;font-weight:700;text-transform:uppercase;letter-spacing:.12em;color:var(--ac);margin:1rem 0 .45rem}
.r2{display:grid;grid-template-columns:1fr 1fr;gap:.8rem;margin-bottom:.8rem}
.fw{margin-bottom:.8rem}
label{display:block;font-size:.78rem;color:var(--mu);margin-bottom:.28rem;font-weight:500}
input[type=text],input[type=email],input[type=tel],input[type=number],input[type=password]{
  width:100%;background:var(--s2);border:1px solid var(--b2);border-radius:9px;
  padding:.58rem .9rem;color:var(--tx);font-size:.9rem;font-family:'DM Sans',sans-serif;outline:none;transition:.2s}
input:focus{border-color:var(--ac);box-shadow:0 0 0 3px rgba(56,189,248,.1)}

/* BUTTON */
.btn{display:inline-flex;align-items:center;justify-content:center;gap:.4rem;
  background:linear-gradient(135deg,var(--ac),var(--ac2));color:#07090f;border:none;
  border-radius:10px;padding:.72rem 1.6rem;font-size:.92rem;font-weight:700;
  font-family:'DM Sans',sans-serif;cursor:pointer;width:100%;margin-top:.4rem;transition:.2s}
.btn:hover:not(:disabled){transform:translateY(-2px);box-shadow:0 8px 22px rgba(56,189,248,.25)}
.btn:disabled{opacity:.38;cursor:not-allowed;transform:none;box-shadow:none}
.btn-gh{background:transparent;border:1px solid var(--b2);color:var(--mu)}
.btn-gh:hover:not(:disabled){border-color:var(--ac);color:var(--ac);box-shadow:none;transform:none}
.btn-sm{padding:.42rem 1rem;font-size:.8rem;width:auto;margin-top:0}
.brow{display:flex;gap:.65rem;margin-top:.85rem}

/* CHIPS */
.chips{display:grid;grid-template-columns:repeat(auto-fill,minmax(115px,1fr));gap:.38rem;margin-bottom:.2rem}
.chip{background:var(--s2);border:1px solid var(--b2);border-radius:8px;padding:.42rem .65rem;font-size:.78rem;cursor:pointer;transition:.2s;user-select:none;text-align:center}
.chip:hover{border-color:var(--mu)}.chip.on{background:rgba(56,189,248,.11);border-color:var(--ac);color:var(--ac);font-weight:600}

/* LEVEL ROW */
.lvr{display:flex;align-items:center;justify-content:space-between;background:var(--s2);border:1px solid var(--b1);border-radius:9px;padding:.6rem .95rem;margin-bottom:.45rem}
.lvr span{font-size:.88rem;font-weight:500}
select{background:var(--s3);border:1px solid var(--b2);color:var(--tx);border-radius:7px;padding:.28rem .6rem;font-size:.8rem;font-family:inherit;cursor:pointer;outline:none}
select:focus{border-color:var(--ac)}

/* RADIO OPTS */
.radios{display:flex;gap:.65rem;margin-bottom:.85rem}
.ropt{flex:1;background:var(--s2);border:1px solid var(--b2);border-radius:9px;padding:.65rem;cursor:pointer;text-align:center;font-size:.85rem;transition:.2s;user-select:none}
.ropt.on{background:rgba(56,189,248,.1);border-color:var(--ac);color:var(--ac);font-weight:600}

/* PROJECT ENTRY */
.pe{background:var(--s2);border:1px solid var(--b1);border-radius:10px;padding:.95rem;margin-bottom:.65rem;position:relative}
.rmbtn{position:absolute;top:.6rem;right:.6rem;background:rgba(248,113,113,.1);border:1px solid rgba(248,113,113,.25);color:var(--bad);border-radius:6px;padding:.18rem .55rem;cursor:pointer;font-size:.75rem;font-family:inherit}

/* RESUME */
.resume{background:#fff;color:#111;border-radius:12px;padding:1.9rem 2.2rem;font-family:'Georgia',serif;line-height:1.55;font-size:.86rem}
.rn{font-size:1.7rem;font-weight:700;color:#0a1628;margin-bottom:.1rem}
.rc{font-size:.78rem;color:#555;display:flex;flex-wrap:wrap;gap:0 .85rem;margin-bottom:.15rem}
.rc span{padding-left:.8rem;position:relative}.rc span::before{content:'·';position:absolute;left:0}
.rc span:first-child{padding-left:0}.rc span:first-child::before{display:none}
hr.rd{border:none;border-top:2px solid #0a1628;margin:.45rem 0}
.rs{font-size:.72rem;font-weight:700;text-transform:uppercase;letter-spacing:.09em;color:#0a1628;margin:.8rem 0 .35rem}
.rsk{font-size:.81rem;margin-bottom:.22rem}.rp{margin-bottom:.5rem;font-size:.81rem}.rp b{display:block;color:#0a1628;margin-bottom:.08rem}

/* PERM BOX */
.perm{background:rgba(56,189,248,.04);border:1px solid rgba(56,189,248,.12);border-radius:10px;padding:.95rem 1.1rem;margin-bottom:.95rem;font-size:.82rem;color:var(--mu);line-height:1.75}
.perm strong{color:var(--tx)}
#vid-prev{width:100%;border-radius:10px;background:#0a0e18;aspect-ratio:16/9;object-fit:cover;margin-bottom:.9rem;border:1px solid var(--b1)}
#cam-st{font-size:.82rem;margin-bottom:.85rem;color:var(--warn)}

/* ERROR */
.err{color:var(--bad);font-size:.78rem;margin-top:.3rem;display:none}.err.on{display:block}

/* DB BADGE */
.db-badge{display:inline-flex;align-items:center;gap:5px;background:rgba(52,211,153,.08);border:1px solid rgba(52,211,153,.25);color:var(--ok);font-size:.7rem;padding:.2rem .7rem;border-radius:99px;font-weight:600;margin-bottom:1rem}

/* MCQ */
#pg-mcq{justify-content:flex-start;padding:1.5rem 1rem;align-items:center}
.mcq-wrap{width:100%;max-width:780px;display:flex;flex-direction:column;gap:14px}
.mcq-top{background:var(--s1);border:1px solid var(--b1);border-radius:18px;padding:1.4rem 1.8rem;display:flex;justify-content:space-between;align-items:center}
.mcq-top h2{margin:0;font-size:1.2rem}
.mcq-prog{font-size:.8rem;color:var(--mu)}
.mcq-pt{height:4px;background:var(--s3);border-radius:2px;overflow:hidden;margin-top:.6rem}
.mcq-pf{height:100%;background:linear-gradient(90deg,var(--ac),var(--ac2));border-radius:2px;transition:.4s}
.mcq-cam-box{background:var(--s1);border:1px solid var(--b1);border-radius:16px;overflow:hidden;display:flex;flex-direction:column}
.mcq-cam-hdr{padding:.7rem 1rem;border-bottom:1px solid var(--b1);display:flex;justify-content:space-between;align-items:center;font-size:.78rem;font-weight:500}
.mcq-cam-ri{display:flex;align-items:center;gap:5px;font-size:.72rem;color:var(--mu)}
.rdot2{width:6px;height:6px;border-radius:50%;background:var(--bad);animation:rp 1.2s ease infinite}
@keyframes rp{0%,100%{opacity:1}50%{opacity:.35}}
#mcq-vid{width:100%;aspect-ratio:16/9;background:#000;object-fit:cover;display:block}
.mcq-main{background:var(--s1);border:1px solid var(--b1);border-radius:18px;padding:1.6rem 1.8rem}
.mcq-skill-badge{display:inline-block;background:rgba(56,189,248,.12);border:1px solid rgba(56,189,248,.28);color:var(--ac);font-size:.72rem;padding:.22rem .75rem;border-radius:99px;font-weight:600;margin-bottom:.9rem}
.mcq-q{font-family:'Syne',sans-serif;font-size:1rem;font-weight:700;line-height:1.6;margin-bottom:1.1rem;padding-left:.75rem;border-left:3px solid var(--ac);white-space:pre-line}
.mcq-opts{display:flex;flex-direction:column;gap:.5rem}
.mcq-opt{background:var(--s2);border:1px solid var(--b2);border-radius:10px;padding:.75rem 1rem;cursor:pointer;display:flex;align-items:center;gap:.75rem;font-size:.88rem;transition:.2s;user-select:none}
.mcq-opt:hover:not(.locked){border-color:var(--mu);background:var(--s3)}
.mcq-opt.selected{border-color:var(--ac);background:rgba(56,189,248,.08);color:var(--ac)}
.mcq-opt.correct{border-color:var(--ok)!important;background:rgba(52,211,153,.1)!important;color:var(--ok)!important}
.mcq-opt.wrong{border-color:var(--bad)!important;background:rgba(248,113,113,.09)!important;color:var(--bad)!important}
.mcq-letter{width:26px;height:26px;border-radius:6px;background:var(--s3);border:1px solid var(--b2);display:flex;align-items:center;justify-content:center;font-size:.78rem;font-weight:700;flex-shrink:0;transition:.2s}
.mcq-opt.selected .mcq-letter{background:var(--ac);color:#07090f;border-color:var(--ac)}
.mcq-opt.correct .mcq-letter{background:var(--ok);color:#07090f;border-color:var(--ok)}
.mcq-opt.wrong .mcq-letter{background:var(--bad);color:#07090f;border-color:var(--bad)}
.mcq-explain{background:var(--s2);border:1px solid var(--b1);border-radius:8px;padding:.75rem 1rem;font-size:.82rem;color:var(--mu);line-height:1.6;margin-top:.7rem;display:none}
.mcq-explain.show{display:block}
.mcq-nav{display:flex;justify-content:flex-end;margin-top:1rem;gap:.6rem}
.mcq-score-mini{background:var(--s1);border:1px solid var(--b1);border-radius:14px;padding:1rem 1.4rem;display:flex;gap:1.2rem;align-items:center;flex-wrap:wrap}
.mss{text-align:center;flex:1;min-width:60px}
.mss-n{font-family:'Syne',sans-serif;font-size:1.4rem;font-weight:800}
.mss-l{font-size:.68rem;color:var(--mu);text-transform:uppercase;letter-spacing:.07em}

/* VERBAL INTERVIEW */
#pg-iv{justify-content:flex-start;padding:0;align-items:stretch}
.iv-lay{display:grid;grid-template-columns:270px 1fr;width:100%;max-width:1080px;margin:0 auto;padding:22px 18px;gap:18px;align-items:start;position:relative;z-index:1}
.av-panel{display:flex;flex-direction:column;gap:13px;position:sticky;top:22px}
.av-card{background:var(--s1);border:1px solid var(--b1);border-radius:18px;overflow:hidden}
.av-inn{position:relative;aspect-ratio:3/4;background:linear-gradient(160deg,#131c2e,#090d18);overflow:hidden}
.av-inn svg{width:100%;height:100%;position:absolute}
.np{position:absolute;bottom:9px;left:50%;transform:translateX(-50%);background:rgba(7,9,15,.88);border:1px solid var(--b1);border-radius:8px;padding:4px 13px;text-align:center;white-space:nowrap}
.np b{font-size:11px;font-family:'Syne',sans-serif;display:block}.np span{font-size:9px;color:var(--mu)}
.wvs{display:flex;align-items:center;gap:3px;padding:7px 13px;background:var(--s2);border-top:1px solid var(--b1);min-height:36px}
.bar{width:3px;border-radius:2px;background:var(--ac);height:5px;opacity:.2}
.wvs.on .bar{opacity:1}
.wvs.on .bar:nth-child(1){animation:wb .5s .00s infinite alternate}
.wvs.on .bar:nth-child(2){animation:wb .5s .09s infinite alternate}
.wvs.on .bar:nth-child(3){animation:wb .5s .04s infinite alternate}
.wvs.on .bar:nth-child(4){animation:wb .5s .13s infinite alternate}
.wvs.on .bar:nth-child(5){animation:wb .5s .07s infinite alternate}
.wvs.on .bar:nth-child(6){animation:wb .5s .17s infinite alternate}
@keyframes wb{from{height:4px}to{height:20px}}
.wl{font-size:10px;color:var(--mu);margin-left:6px}
.av-inn.tk .av-g{animation:nod .9s ease-in-out infinite}
@keyframes nod{0%,100%{transform:translateY(0)}50%{transform:translateY(-2px)}}
.pc{background:var(--s1);border:1px solid var(--b1);border-radius:14px;padding:14px 16px}
.pl{font-size:.68rem;color:var(--mu);text-transform:uppercase;letter-spacing:.5px;margin-bottom:6px}
.pt{width:100%;height:4px;background:var(--s3);border-radius:2px;overflow:hidden}
.pf{height:100%;background:linear-gradient(90deg,var(--ac),var(--ac2));border-radius:2px;transition:width .5s}
.pn{display:flex;justify-content:space-between;margin-top:5px;font-size:10px;color:var(--mu)}
.iv-right{display:flex;flex-direction:column;gap:13px}
.iv-hdr{display:flex;justify-content:space-between;align-items:center}
.sk-badge{background:rgba(56,189,248,.12);border:1px solid rgba(56,189,248,.28);color:var(--ac);font-size:.75rem;padding:.25rem .85rem;border-radius:99px;font-weight:600}
.qc{font-size:.78rem;color:var(--mu)}
.q-card{background:var(--s1);border:1px solid var(--b1);border-radius:15px;padding:20px 24px;border-left:4px solid var(--ac)}
.ql{font-size:.68rem;color:var(--ac);text-transform:uppercase;letter-spacing:1px;font-weight:700;margin-bottom:7px}
#q-txt{font-family:'Syne',sans-serif;font-size:1.05rem;font-weight:600;line-height:1.65;min-height:48px}
#q-txt.typing::after{content:'|';animation:bl .7s step-end infinite;color:var(--ac)}
@keyframes bl{0%,100%{opacity:1}50%{opacity:0}}
.cc{background:var(--s1);border:1px solid var(--b1);border-radius:15px;overflow:hidden}
.ch{padding:11px 15px;border-bottom:1px solid var(--b1);display:flex;justify-content:space-between;align-items:center;font-size:11px;font-weight:500}
.ri{display:flex;align-items:center;gap:5px;font-size:10px;color:var(--mu)}
.rdot{width:6px;height:6px;border-radius:50%;background:var(--mu)}
.rdot.live{background:var(--bad);animation:rp 1.2s ease infinite}
#cv{width:100%;aspect-ratio:16/9;background:#000;display:block;object-fit:cover}
.txb{background:var(--s2);border:1px solid var(--b1);border-radius:7px;padding:7px 11px;font-size:11px;color:var(--mu);font-style:italic;min-height:32px;margin:9px;line-height:1.5}
.ctrl{background:var(--s1);border:1px solid var(--b1);border-radius:13px;padding:12px 16px;display:flex;gap:8px;flex-wrap:wrap;align-items:center}
.ib{border:1px solid var(--b2);background:var(--s2);color:var(--tx);font-family:'DM Sans',sans-serif;font-size:11px;font-weight:500;padding:6px 14px;border-radius:8px;cursor:pointer;transition:.15s;white-space:nowrap}
.ib:hover:not(:disabled){background:rgba(255,255,255,.05)}.ib:disabled{opacity:.32;cursor:not-allowed}
.ib-pr{background:linear-gradient(135deg,var(--ac),var(--ac2));color:#07090f;border:none;font-weight:700}
.ib-pr:hover:not(:disabled){box-shadow:0 5px 16px rgba(56,189,248,.2);transform:translateY(-1px)}
.ib-rc{color:var(--ok);border-color:rgba(52,211,153,.28)}
.ib-st{color:var(--bad);border-color:rgba(248,113,113,.28)}
.ib-nx{color:var(--ac2);border-color:rgba(129,140,248,.28)}
.sp{flex:1}.tmr{font-size:11px;color:var(--mu);font-variant-numeric:tabular-nums}
.ans-card{background:var(--s1);border:1px solid var(--b1);border-radius:15px;padding:16px 20px;display:none}
.at{font-size:11px;font-weight:600;margin-bottom:10px}
.ai-ans{padding:9px 0;border-bottom:1px solid var(--b1);font-size:11px;line-height:1.6}
.ai-ans:last-child{border-bottom:none;padding-bottom:0}
.ai-ans small{display:block;font-size:9px;color:var(--ac);margin-bottom:3px;font-weight:700;text-transform:uppercase;letter-spacing:.5px}

/* SCORE */
#pg-score{justify-content:flex-start;padding:2rem 1rem;align-items:center}
.sw{width:100%;max-width:740px;display:flex;flex-direction:column;gap:18px}
.sh{background:var(--s1);border:1px solid var(--b1);border-radius:22px;padding:2rem 2.2rem;text-align:center;position:relative;overflow:hidden}
.sh::before{content:'';position:absolute;top:0;left:0;right:0;height:1px;background:linear-gradient(90deg,transparent,rgba(56,189,248,.4),transparent)}
.sh h2{font-family:'Syne',sans-serif;font-size:1.5rem;margin-bottom:.3rem}
.ring-w{display:flex;flex-direction:column;align-items:center;margin:1.2rem 0}
.ring-svg{width:140px;height:140px}
.ring-bg{fill:none;stroke:var(--s3);stroke-width:10}
.ring-fg{fill:none;stroke-width:10;stroke-linecap:round;transform:rotate(-90deg);transform-origin:50% 50%;transition:stroke-dashoffset 1.5s ease}
.ring-n{font-family:'Syne',sans-serif;font-size:1.9rem;font-weight:800;fill:var(--tx)}
.ring-l{font-size:.65rem;fill:var(--mu)}
.gbadge{display:inline-block;padding:.35rem 1.1rem;border-radius:99px;font-weight:700;font-size:.85rem;margin-top:.5rem}
.ssc{background:var(--s1);border:1px solid var(--b1);border-radius:18px;padding:1.6rem 1.8rem}
.ssc h3{font-family:'Syne',sans-serif;font-size:1rem;font-weight:700;margin-bottom:1.1rem}
.sk-row{display:flex;align-items:center;gap:12px;margin-bottom:12px}
.sk-nm{font-size:.82rem;font-weight:500;min-width:140px;color:var(--tx)}
.sk-bw{flex:1;height:7px;background:var(--s3);border-radius:4px;overflow:hidden}
.sk-bf{height:100%;border-radius:4px;transition:width 1.2s ease}
.sk-pc{font-size:.78rem;font-weight:600;min-width:36px;text-align:right}
.fbc{background:var(--s1);border:1px solid var(--b1);border-radius:18px;padding:1.6rem 1.8rem}
.fbc h3{font-family:'Syne',sans-serif;font-size:1rem;font-weight:700;margin-bottom:1rem}
.fbi{display:flex;gap:10px;margin-bottom:.9rem;align-items:flex-start}
.fbi-ic{font-size:1rem;flex-shrink:0;margin-top:1px}
.fbi-tx{font-size:.82rem;color:var(--mu);line-height:1.6}
.fbi-tx strong{color:var(--tx)}
.mcq-summary-card{background:var(--s1);border:1px solid var(--b1);border-radius:18px;padding:1.6rem 1.8rem}
.mcq-summary-card h3{font-family:'Syne',sans-serif;font-size:1rem;font-weight:700;margin-bottom:1rem}
.mcq-item{padding:.65rem 0;border-bottom:1px solid var(--b1);font-size:.8rem;line-height:1.6}
.mcq-item:last-child{border-bottom:none;padding-bottom:0}
.mcq-item .qi{color:var(--mu);margin-bottom:.25rem}
.mcq-item .qa-row{display:flex;gap:6px;align-items:flex-start;margin-top:.2rem;flex-wrap:wrap}
.mcq-item .qa-chip{font-size:.73rem;padding:.15rem .55rem;border-radius:5px;font-weight:600;white-space:nowrap}
.chip-ok{background:rgba(52,211,153,.15);color:var(--ok);border:1px solid rgba(52,211,153,.3)}
.chip-bad{background:rgba(248,113,113,.12);color:var(--bad);border:1px solid rgba(248,113,113,.3)}
.ai-eval-badge{display:inline-flex;align-items:center;gap:5px;background:rgba(129,140,248,.1);border:1px solid rgba(129,140,248,.3);color:var(--ac2);font-size:.7rem;padding:.18rem .65rem;border-radius:99px;font-weight:600;margin-bottom:1rem}
.verb-item{background:var(--s2);border:1px solid var(--b1);border-radius:10px;padding:.95rem 1.1rem;margin-bottom:.65rem}
.verb-q{font-size:.8rem;font-weight:600;color:var(--tx);margin-bottom:.35rem}
.verb-ans{font-size:.78rem;color:var(--mu);line-height:1.55;margin-bottom:.45rem;font-style:italic}
.verb-score-row{display:flex;align-items:center;gap:8px}
.verb-score-pill{font-size:.72rem;font-weight:700;padding:.15rem .65rem;border-radius:99px}
.verb-ai-note{font-size:.75rem;color:var(--mu);line-height:1.5;margin-top:.35rem;padding-top:.35rem;border-top:1px solid var(--b1)}

/* LOADING OVERLAY */
#score-loading{position:fixed;inset:0;z-index:999;background:var(--bg);display:flex;flex-direction:column;align-items:center;justify-content:center;gap:1.2rem}
.spin{width:44px;height:44px;border:3px solid var(--b2);border-top-color:var(--ac);border-radius:50%;animation:spin .8s linear infinite}
@keyframes spin{to{transform:rotate(360deg)}}
#score-loading p{font-size:.88rem;color:var(--mu)}
.load-steps{display:flex;flex-direction:column;gap:.45rem;margin-top:.5rem;width:280px}
.load-step{font-size:.78rem;color:var(--mu);display:flex;align-items:center;gap:.5rem;transition:.3s}
.load-step.done{color:var(--ok)}.load-step.active{color:var(--ac)}
.load-dot{width:6px;height:6px;border-radius:50%;background:currentColor;flex-shrink:0}

/* PAGE LOADER */
#page-loader{position:fixed;inset:0;z-index:9999;background:var(--bg);display:flex;align-items:center;justify-content:center;flex-direction:column;gap:1rem;transition:opacity .5s}
#page-loader.hide{opacity:0;pointer-events:none}
.loader-logo{font-family:'Syne',sans-serif;font-size:1.4rem;font-weight:800;background:linear-gradient(90deg,var(--ac),var(--ac2));-webkit-background-clip:text;-webkit-text-fill-color:transparent}
.loader-sub{font-size:.78rem;color:var(--mu)}

::-webkit-scrollbar{width:5px}::-webkit-scrollbar-track{background:var(--bg)}::-webkit-scrollbar-thumb{background:var(--b2);border-radius:3px}
@media(max-width:680px){.r2{grid-template-columns:1fr}.iv-lay{grid-template-columns:1fr}.av-panel{position:static}.card{padding:1.5rem 1.2rem}.mcq-wrap{max-width:100%}}
</style>
</head>
<body>

<!-- PAGE LOADER -->
<div id="page-loader">
  <div class="spin"></div>
  <div class="loader-logo">SmartInterview.AI</div>
  <div class="loader-sub">Connecting to database…</div>
</div>

<!-- LOGIN -->
<div class="pg" id="pg-0">
<div class="card" style="max-width:420px">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <div class="db-badge">🗄️ Database Connected</div>
  <h2>Welcome Back</h2>
  <p class="sub">Sign in to access your interview session</p>
  <div class="fw"><label>Username</label><input type="text" id="l-user" placeholder="Enter your username" autocomplete="username"/></div>
  <div class="fw"><label>Password</label><input type="password" id="l-pass" placeholder="Enter your password" autocomplete="current-password"/></div>
  <div id="l-err" class="err">Invalid username or password.</div>
  <button class="btn" id="login-btn" onclick="doLogin()">Sign In →</button>
  <p style="text-align:center;margin-top:1rem;font-size:.78rem;color:var(--mu)">No account? <span style="color:var(--ac);cursor:pointer;font-weight:500" onclick="showPg('pg-0r')">Register here</span></p>
</div>
</div>

<!-- REGISTER -->
<div class="pg" id="pg-0r">
<div class="card" style="max-width:420px">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <h2>Create Account</h2>
  <p class="sub">Register to begin your AI-powered smart interview</p>
  <div class="fw"><label>Choose Username</label><input type="text" id="r-user" placeholder="e.g. ravi_2026" autocomplete="username"/></div>
  <div class="fw"><label>Create Password</label><input type="password" id="r-pass" placeholder="At least 6 characters" autocomplete="new-password"/></div>
  <div class="fw"><label>Confirm Password</label><input type="password" id="r-pass2" placeholder="Repeat password" autocomplete="new-password"/></div>
  <div id="r-err" class="err">Fill all fields. Passwords must match (min 6 chars).</div>
  <button class="btn" id="reg-btn" onclick="doRegister()">Create Account →</button>
  <p style="text-align:center;margin-top:1rem;font-size:.78rem;color:var(--mu)">Already registered? <span style="color:var(--ac);cursor:pointer;font-weight:500" onclick="showPg('pg-0')">Sign in</span></p>
</div>
</div>

<!-- PERSONAL DETAILS -->
<div class="pg" id="pg-1">
<div class="card">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <div class="sbar"><div class="sb act"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div></div>
  <h2>Personal Details</h2>
  <p class="sub">Your info is saved to the database and appears on your auto-generated resume</p>
  <div class="r2">
    <div class="fw"><label>First Name *</label><input type="text" id="fn" placeholder="e.g. Ravi"/></div>
    <div class="fw"><label>Last Name *</label><input type="text" id="ln" placeholder="e.g. Kumar"/></div>
  </div>
  <div class="fw"><label>Email *</label><input type="email" id="em" placeholder="ravi@example.com"/></div>
  <div class="fw"><label>Mobile *</label><input type="tel" id="mob" placeholder="10-digit number" maxlength="10"/></div>
  <div class="r2">
    <div class="fw"><label>College *</label><input type="text" id="col" placeholder="e.g. JNTU Hyderabad"/></div>
    <div class="fw"><label>Degree &amp; Branch *</label><input type="text" id="deg" placeholder="e.g. B.Sc Data Science"/></div>
  </div>
  <div class="fw"><label>Year of Graduation *</label><input type="number" id="yr" placeholder="e.g. 2026" min="2020" max="2030"/></div>
  <div id="e1" class="err">Please fill all fields. Mobile must be 10 digits.</div>
  <button class="btn" id="step2-btn" onclick="step2()">Continue →</button>
</div>
</div>

<!-- SKILLS -->
<div class="pg" id="pg-2">
<div class="card" style="max-width:740px">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <div class="sbar"><div class="sb done"></div><div class="sb act"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div></div>
  <h2>Select Your Skills</h2>
  <p class="sub">MCQ &amp; verbal questions are pulled <strong>randomly from the database</strong> for your chosen skills</p>
  <div class="db-badge">🗄️ Skills loaded from MySQL</div>
  <div class="sec-lbl">Programming Languages</div><div class="chips" id="g-prog"></div>
  <div class="sec-lbl">Web Development &amp; Databases</div><div class="chips" id="g-web"></div>
  <div class="sec-lbl">Data Science &amp; AI / ML</div><div class="chips" id="g-ds"></div>
  <div class="sec-lbl">Tools &amp; Platforms</div><div class="chips" id="g-tools"></div>
  <div class="sec-lbl">Core CS Theory</div><div class="chips" id="g-theory"></div>
  <div id="e2" class="err">Please select at least one skill.</div>
  <button class="btn" onclick="step3()" style="margin-top:1rem">Set Proficiency Levels →</button>
</div>
</div>

<!-- LEVELS -->
<div class="pg" id="pg-3">
<div class="card">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <div class="sbar"><div class="sb done"></div><div class="sb done"></div><div class="sb act"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div></div>
  <h2>Set Proficiency</h2>
  <p class="sub">Rate your confidence — questions from DB are matched to your level</p>
  <div id="lvl-con"></div>
  <div class="brow">
    <button class="btn btn-gh" onclick="showPg('pg-2')">← Back</button>
    <button class="btn" onclick="step4()">Projects &amp; Experience →</button>
  </div>
</div>
</div>

<!-- PROJECTS -->
<div class="pg" id="pg-4">
<div class="card">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <div class="sbar"><div class="sb done"></div><div class="sb done"></div><div class="sb done"></div><div class="sb act"></div><div class="sb"></div><div class="sb"></div><div class="sb"></div></div>
  <h2>Projects &amp; Experience</h2>
  <p class="sub">Projects are saved to the database and discussed in your interview</p>
  <div class="radios">
    <div class="ropt on" id="py" onclick="togProj(true)">Yes, I have projects</div>
    <div class="ropt" id="pn" onclick="togProj(false)">No projects yet</div>
  </div>
  <div id="psec"><div id="pl"></div>
    <button class="btn btn-gh btn-sm" onclick="addProj()">+ Add Project</button>
  </div>
  <div style="height:1px;background:var(--b1);margin:.9rem 0"></div>
  <div class="fw"><label>Internship / Work Experience (optional)</label><input type="text" id="exp" placeholder="e.g. Python Intern at TCS – 3 months"/></div>
  <div class="fw"><label>Career Objective (optional)</label><input type="text" id="obj" placeholder="e.g. Aspiring Data Scientist passionate about AI"/></div>
  <div class="brow">
    <button class="btn btn-gh" onclick="showPg('pg-3')">← Back</button>
    <button class="btn" id="step5-btn" onclick="step5()">Generate Resume →</button>
  </div>
</div>
</div>

<!-- RESUME -->
<div class="pg" id="pg-5">
<div class="card" style="max-width:760px">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <div class="sbar"><div class="sb done"></div><div class="sb done"></div><div class="sb done"></div><div class="sb done"></div><div class="sb act"></div><div class="sb"></div><div class="sb"></div></div>
  <h2>Your Resume</h2>
  <p class="sub">Review before proceeding — all data is saved to the database</p>
  <div id="res-out" class="resume"></div>
  <div class="brow" style="margin-top:1.1rem">
    <button class="btn btn-gh" onclick="showPg('pg-4')">← Edit</button>
    <button class="btn" onclick="step6()">Proceed to Setup →</button>
  </div>
</div>
</div>

<!-- PERMISSIONS -->
<div class="pg" id="pg-6">
<div class="card">
  <div class="logo"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
  <div class="sbar"><div class="sb done"></div><div class="sb done"></div><div class="sb done"></div><div class="sb done"></div><div class="sb done"></div><div class="sb act"></div><div class="sb"></div></div>
  <h2>Camera &amp; Microphone Setup</h2>
  <p class="sub">Access is requested <strong>once only</strong>. Your session is recorded in the database.</p>
  <video id="vid-prev" autoplay muted playsinline></video>
  <div class="perm">
    <strong>What happens next</strong><br><br>
    📋 <strong>MCQ Round</strong> — Random questions from MySQL for your selected skills.<br>
    🎤 <strong>Verbal Interview</strong> — Speak your answers; transcripts saved &amp; keyword-matched from DB.<br>
    🚫 <strong>Anti-cheat active</strong> — Tab switching terminates the session immediately.<br>
    🔴 <strong>Recording is live</strong> from now until the interview ends.<br>
    📷 <strong>Stay in frame</strong> — Your face must be visible at all times.
  </div>
  <div id="cam-st">Requesting camera &amp; microphone access…</div>
  <button class="btn" id="begin-btn" onclick="beginMCQ()" disabled>I Understand — Start MCQ Round →</button>
</div>
</div>

<!-- MCQ ROUND -->
<div class="pg" id="pg-mcq">
<div class="mcq-wrap">
  <div class="mcq-top">
    <div>
      <h2>MCQ Round</h2>
      <div class="mcq-pt"><div class="mcq-pf" id="mcq-pf" style="width:0%"></div></div>
    </div>
    <div style="text-align:right">
      <div class="mcq-prog" id="mcq-prog">Question 1 of —</div>
      <div class="mcq-prog" id="mcq-score-live" style="color:var(--ok);margin-top:3px">Score: 0</div>
      <div class="db-badge" style="margin-top:4px;font-size:.62rem;padding:.12rem .5rem">🗄️ DB Questions</div>
    </div>
  </div>
  <div style="display:grid;grid-template-columns:1fr 220px;gap:14px;align-items:start">
    <div class="mcq-main" id="mcq-main">
      <div class="mcq-skill-badge" id="mcq-badge">—</div>
      <div class="mcq-q" id="mcq-q">Loading questions from database…</div>
      <div class="mcq-opts" id="mcq-opts"></div>
      <div class="mcq-explain" id="mcq-explain"></div>
      <div class="mcq-nav">
        <button class="btn btn-gh btn-sm" id="mcq-submit" onclick="submitMCQ()" style="width:auto;margin-top:0">Submit Answer</button>
        <button class="btn btn-sm" id="mcq-next" onclick="nextMCQ()" style="display:none;width:auto;margin-top:0">Next →</button>
      </div>
    </div>
    <div class="mcq-cam-box">
      <div class="mcq-cam-hdr">
        <span>Live Feed</span>
        <div class="mcq-cam-ri"><div class="rdot2"></div><span>Recording</span></div>
      </div>
      <video id="mcq-vid" autoplay muted playsinline></video>
    </div>
  </div>
  <div class="mcq-score-mini" id="mcq-mini" style="display:none">
    <div class="mss"><div class="mss-n" id="ms-cor" style="color:var(--ok)">0</div><div class="mss-l">Correct</div></div>
    <div class="mss"><div class="mss-n" id="ms-wrg" style="color:var(--bad)">0</div><div class="mss-l">Wrong</div></div>
    <div class="mss"><div class="mss-n" id="ms-tot">0</div><div class="mss-l">Total</div></div>
    <div class="mss"><div class="mss-n" id="ms-pct" style="color:var(--ac)">0%</div><div class="mss-l">Score</div></div>
    <button class="btn" style="flex:2;min-width:160px;margin-top:0" onclick="startVerbalInterview()">Proceed to Verbal Interview →</button>
  </div>
</div>
</div>

<!-- VERBAL INTERVIEW -->
<div class="pg" id="pg-iv">
<div class="iv-lay">
  <div class="av-panel">
    <div class="av-card">
      <div class="av-inn" id="av-inn">
        <svg viewBox="0 0 280 370" xmlns="http://www.w3.org/2000/svg">
          <g class="av-g" id="av-g">
            <rect x="30" y="226" width="220" height="150" rx="16" fill="#1b2340"/>
            <polygon points="140,226 112,262 140,286 168,262" fill="#e8eaf0"/>
            <polygon points="140,232 133,262 140,288 147,262" fill="#38bdf8"/>
            <polygon points="112,226 30,256 46,380 112,266" fill="#232f50"/>
            <polygon points="168,226 250,256 234,380 168,266" fill="#232f50"/>
            <ellipse cx="140" cy="152" rx="66" ry="72" fill="#d4976c"/>
            <ellipse cx="140" cy="196" rx="50" ry="34" fill="#d4976c"/>
            <ellipse cx="140" cy="96" rx="66" ry="40" fill="#1a1008"/>
            <ellipse cx="96" cy="114" rx="26" ry="32" fill="#1a1008"/>
            <ellipse cx="184" cy="114" rx="26" ry="32" fill="#1a1008"/>
            <ellipse cx="76" cy="158" rx="11" ry="15" fill="#c8926b"/>
            <ellipse cx="204" cy="158" rx="11" ry="15" fill="#c8926b"/>
            <ellipse cx="118" cy="140" rx="14" ry="11" fill="white"/>
            <ellipse cx="162" cy="140" rx="14" ry="11" fill="white"/>
            <ellipse cx="118" cy="141" rx="8" ry="9" fill="#111"/>
            <ellipse cx="162" cy="141" rx="8" ry="9" fill="#111"/>
            <circle cx="122" cy="138" r="2.5" fill="white"/>
            <circle cx="166" cy="138" r="2.5" fill="white"/>
            <rect x="118" y="184" width="44" height="48" rx="9" fill="#c8926b"/>
            <g transform="translate(140,198)">
              <path d="M-20,0 Q-8,-6 0,-4 Q8,-6 20,0 Q8,3 0,2 Q-8,3 -20,0Z" fill="#a0503c"/>
              <path id="av-lower" d="M-20,0 Q0,5 20,0 Q8,3 0,2 Q-8,3 -20,0Z" fill="#b8604c"/>
            </g>
          </g>
        </svg>
        <div class="np"><b>Mr. Arjun Sharma</b><span>HR Manager · TechCorp</span></div>
      </div>
      <div class="wvs" id="wvs"><div class="bar"></div><div class="bar"></div><div class="bar"></div><div class="bar"></div><div class="bar"></div><div class="bar"></div><span class="wl" id="wl">Waiting…</span></div>
    </div>
    <div class="pc">
      <div class="pl">Interview Progress</div>
      <div class="pt"><div class="pf" id="pf" style="width:0%"></div></div>
      <div class="pn"><span>Q <strong id="pq">0</strong>/<strong id="ptot">0</strong></span><span id="ppct">0%</span></div>
    </div>
  </div>
  <div class="iv-right">
    <div class="iv-hdr"><span class="sk-badge" id="sk-badge">Introduction</span><span class="qc" id="qc">Question 1</span></div>
    <div class="q-card"><div class="ql">Current Question — from Database</div><div id="q-txt">Starting…</div></div>
    <div class="cc">
      <div class="ch"><span style="font-weight:500;font-size:12px">Candidate — Live Feed</span><div class="ri"><div class="rdot" id="rdot"></div><span id="rlbl">Camera on</span></div></div>
      <video id="cv" autoplay muted playsinline></video>
      <div class="txb" id="txb">Your spoken answer will appear here…</div>
    </div>
    <div class="ctrl">
      <button class="ib ib-pr" id="iv-start">▶ Start Interview</button>
      <button class="ib" id="iv-speak" disabled>🔊 Replay</button>
      <button class="ib ib-rc" id="iv-rec" disabled>⏺ Record</button>
      <button class="ib ib-st" id="iv-stop" disabled>⏹ Stop</button>
      <div class="sp"></div><span class="tmr" id="tmr">00:00</span>
      <button class="ib ib-nx" id="iv-next" disabled>Next →</button>
    </div>
    <div class="ans-card" id="ans-card"><div class="at">Saved Responses</div><div id="ans-list"></div></div>
  </div>
</div>
</div>

<!-- SCORE LOADING -->
<div id="score-loading" style="display:none">
  <div class="spin"></div>
  <p id="load-msg" style="font-family:'Syne',sans-serif;font-size:1rem;font-weight:700;color:var(--tx)">Saving results to database…</p>
  <div class="load-steps">
    <div class="load-step" id="ls-0"><div class="load-dot"></div>Saving MCQ answers to database…</div>
    <div class="load-step" id="ls-1"><div class="load-dot"></div>Saving verbal transcripts…</div>
    <div class="load-step" id="ls-2"><div class="load-dot"></div>Matching answers with DB keywords…</div>
    <div class="load-step" id="ls-3"><div class="load-dot"></div>Computing skill-wise scores…</div>
    <div class="load-step" id="ls-4"><div class="load-dot"></div>Building your score report…</div>
  </div>
</div>

<!-- SCORE REPORT -->
<div class="pg" id="pg-score">
<div class="sw">
  <div class="sh">
    <div class="logo" style="justify-content:center;margin-bottom:.5rem"><div class="logo-ic">SI</div><div class="logo-tx">SmartInterview.AI</div></div>
    <h2>Interview Score Report</h2>
    <p class="sub" style="margin-bottom:0">Results saved to MySQL database</p>
    <div class="ring-w">
      <svg class="ring-svg" viewBox="0 0 140 140">
        <circle class="ring-bg" cx="70" cy="70" r="56"/>
        <circle class="ring-fg" id="ring-fg" cx="70" cy="70" r="56" stroke-dasharray="351.86" stroke-dashoffset="351.86"/>
        <text class="ring-n" x="70" y="63" text-anchor="middle" dominant-baseline="middle" id="ring-n">0%</text>
        <text class="ring-l" x="70" y="81" text-anchor="middle" id="ring-l">Overall Score</text>
      </svg>
      <div class="gbadge" id="gbadge">—</div>
    </div>
    <p style="font-size:.8rem;color:var(--mu)" id="cand-sum"></p>
  </div>

  <div class="mcq-summary-card">
    <h3>📋 MCQ Round — Objective Results</h3>
    <div style="display:flex;gap:1.5rem;margin-bottom:1rem;flex-wrap:wrap">
      <div class="mss"><div class="mss-n" id="f-mcq-cor" style="color:var(--ok)">0</div><div class="mss-l">Correct</div></div>
      <div class="mss"><div class="mss-n" id="f-mcq-wrg" style="color:var(--bad)">0</div><div class="mss-l">Wrong</div></div>
      <div class="mss"><div class="mss-n" id="f-mcq-pct" style="color:var(--ac)">0%</div><div class="mss-l">MCQ Score</div></div>
    </div>
    <div id="mcq-detail-list"></div>
  </div>

  <div class="ssc">
    <h3>🎤 Verbal Interview — Keyword-Matched Results</h3>
    <div class="ai-eval-badge">🗄️ Matched against Database Keywords</div>
    <div id="verb-detail-list"></div>
  </div>

  <div class="ssc"><h3>📊 Skill-wise Performance</h3><div id="skill-rows"></div></div>

  <div class="fbc">
    <h3>🎯 Feedback &amp; Recommendations</h3>
    <div id="fb-list"></div>
  </div>

  <button class="btn" style="max-width:280px;margin:0 auto" onclick="location.reload()">🔄 Start New Interview</button>
</div>
</div>

<!-- ═══════════════════════════════════════════════
     JAVASCRIPT — Full DB-connected logic
═══════════════════════════════════════════════ -->
<script>
/* CONFIG */
const API = ''; // same origin — Express serves frontend + API together

/* STATE */
let TOKEN = localStorage.getItem('si_token') || '';
let CURRENT_USER = '';
let sessionId = null;
let U = {}, selSkills = [], skillLvl = {}, projs = [], hasProj = true;
let mediaStream = null, recog = null, allQ = [], qIdx = 0;
let savedAns = [], anticheat = false, listening = false;
let timerIv = null, timerSec = 0, pCount = 0;
let mcqAll = [], mcqIdx = 0, mcqResults = [], mcqCorrect = 0, mcqAnswered = false;
let dbSkills = [];

/* CATEGORY MAP — DB category name → chip group ID */
const catMap = {
  'Programming':      'g-prog',
  'Web & Databases':  'g-web',
  'Data Science & AI':'g-ds',
  'Tools & Platforms':'g-tools',
  'CS Theory':        'g-theory'
};

/* HELPERS */
const delay = ms => new Promise(r => setTimeout(r, ms));

function showPg(id) {
  document.querySelectorAll('.pg').forEach(p => p.classList.remove('on'));
  document.getElementById(id).classList.add('on');
  window.scrollTo(0, 0);
}

async function apiCall(method, path, body, auth = true) {
  const headers = { 'Content-Type': 'application/json' };
  if (auth && TOKEN) headers['Authorization'] = 'Bearer ' + TOKEN;
  const resp = await fetch(API + path, {
    method, headers,
    body: body ? JSON.stringify(body) : undefined
  });
  const data = await resp.json();
  if (!resp.ok) throw new Error(data.error || 'Server error');
  return data;
}

function setBtnLoading(id, loading, originalText) {
  const btn = document.getElementById(id);
  if (!btn) return;
  btn.disabled = loading;
  btn.textContent = loading ? '⏳ Please wait…' : originalText;
}

/* ─── INIT ─── */
(async function init() {
  try {
    dbSkills = await apiCall('GET', '/api/skills', null, false);
    buildSkillChips();
  } catch(e) {
    console.warn('Could not load skills from DB:', e.message);
  }
  addProj();
  await delay(800);
  const loader = document.getElementById('page-loader');
  loader.classList.add('hide');
  setTimeout(() => {
    loader.style.display = 'none';
    if (TOKEN) { showPg('pg-1'); }
    else { document.getElementById('pg-0').classList.add('on'); }
  }, 500);
})();

/* ─── BUILD CHIPS from DB ─── */
function buildSkillChips() {
  Object.values(catMap).forEach(id => {
    const el = document.getElementById(id);
    if (el) el.innerHTML = '';
  });
  dbSkills.forEach(skill => {
    let groupId = catMap[skill.category] || 'g-theory';
    // fuzzy match if category doesn't match exactly
    if (!catMap[skill.category]) {
      for (const [cat, gid] of Object.entries(catMap)) {
        if (skill.category.startsWith(cat.split(' ')[0])) { groupId = gid; break; }
      }
    }
    const g = document.getElementById(groupId);
    if (!g) return;
    const d = document.createElement('div');
    d.className = 'chip'; d.dataset.s = skill.skill_name; d.dataset.id = skill.skill_id;
    d.textContent = skill.skill_name;
    d.onclick = () => d.classList.toggle('on');
    g.appendChild(d);
  });
}

/* ─── AUTH ─── */
async function doRegister() {
  const u = document.getElementById('r-user').value.trim();
  const p = document.getElementById('r-pass').value;
  const p2 = document.getElementById('r-pass2').value;
  const e = document.getElementById('r-err');
  if (!u || !p || p.length < 6 || p !== p2) {
    e.textContent = 'Fill all fields. Passwords must match (min 6 chars).';
    e.classList.add('on'); return;
  }
  e.classList.remove('on');
  setBtnLoading('reg-btn', true, 'Create Account →');
  try {
    const data = await apiCall('POST', '/api/auth/register', { username: u, password: p }, false);
    TOKEN = data.token; CURRENT_USER = data.username;
    localStorage.setItem('si_token', TOKEN);
    showPg('pg-1');
  } catch(err) {
    e.textContent = err.message; e.classList.add('on');
  } finally {
    setBtnLoading('reg-btn', false, 'Create Account →');
  }
}

async function doLogin() {
  const u = document.getElementById('l-user').value.trim();
  const p = document.getElementById('l-pass').value;
  const e = document.getElementById('l-err');
  if (!u || !p) { e.textContent = 'Enter username and password.'; e.classList.add('on'); return; }
  e.classList.remove('on');
  setBtnLoading('login-btn', true, 'Sign In →');
  try {
    const data = await apiCall('POST', '/api/auth/login', { username: u, password: p }, false);
    TOKEN = data.token; CURRENT_USER = data.username;
    localStorage.setItem('si_token', TOKEN);
    showPg('pg-1');
  } catch(err) {
    e.textContent = err.message; e.classList.add('on');
  } finally {
    setBtnLoading('login-btn', false, 'Sign In →');
  }
}

/* ─── FORM STEPS ─── */
async function step2() {
  const v = id => document.getElementById(id).value.trim();
  if (!v('fn')||!v('ln')||!v('em')||!v('mob')||!v('col')||!v('deg')||!v('yr')||!/^\d{10}$/.test(v('mob'))) {
    document.getElementById('e1').classList.add('on'); return;
  }
  U = { fn:v('fn'), ln:v('ln'), em:v('em'), mob:v('mob'), col:v('col'), deg:v('deg'), yr:v('yr') };
  document.getElementById('e1').classList.remove('on');
  setBtnLoading('step2-btn', true, 'Continue →');
  try {
    await apiCall('POST', '/api/candidate/profile', {
      first_name:U.fn, last_name:U.ln, email:U.em, mobile:U.mob,
      college:U.col, degree:U.deg, grad_year:parseInt(U.yr), experience:'', objective:''
    });
    showPg('pg-2');
  } catch(err) { alert('Error saving profile: ' + err.message); }
  finally { setBtnLoading('step2-btn', false, 'Continue →'); }
}

function step3() {
  selSkills = Array.from(document.querySelectorAll('.chip.on')).map(d => d.dataset.s);
  if (!selSkills.length) { document.getElementById('e2').classList.add('on'); return; }
  document.getElementById('e2').classList.remove('on');
  const c = document.getElementById('lvl-con'); c.innerHTML = '';
  selSkills.forEach(s => {
    const k = 'lv_' + s.replace(/\W/g, '_');
    c.innerHTML += `<div class="lvr"><span>${s}</span><select id="${k}"><option>Beginner</option><option selected>Intermediate</option><option>Advanced</option></select></div>`;
  });
  showPg('pg-3');
}

function step4() {
  selSkills.forEach(s => { skillLvl[s] = document.getElementById('lv_' + s.replace(/\W/g, '_')).value; });
  showPg('pg-4');
}

function togProj(y) {
  hasProj = y;
  document.getElementById('py').classList.toggle('on', y);
  document.getElementById('pn').classList.toggle('on', !y);
  document.getElementById('psec').style.display = y ? 'block' : 'none';
}

function addProj() {
  pCount++;
  const id = 'p' + pCount, d = document.createElement('div');
  d.className = 'pe'; d.id = id;
  d.innerHTML = `<button class="rmbtn" onclick="document.getElementById('${id}').remove()">✕</button>
    <div class="fw" style="margin-bottom:.4rem"><label>Project Name</label><input type="text" id="${id}n" placeholder="e.g. Smart Attendance System"/></div>
    <div class="fw" style="margin-bottom:0"><label>Brief Description</label><input type="text" id="${id}d" placeholder="e.g. Python + OpenCV + Flask"/></div>`;
  document.getElementById('pl').appendChild(d);
}

async function step5() {
  projs = [];
  if (hasProj) {
    document.querySelectorAll('.pe').forEach(e => {
      const n = e.querySelectorAll('input')[0].value.trim();
      const d = e.querySelectorAll('input')[1].value.trim();
      if (n) projs.push({ n, d });
    });
  }
  U.exp = document.getElementById('exp').value.trim();
  U.obj = document.getElementById('obj').value.trim();
  setBtnLoading('step5-btn', true, 'Generate Resume →');
  try {
    await apiCall('POST', '/api/candidate/profile', {
      first_name:U.fn, last_name:U.ln, email:U.em, mobile:U.mob,
      college:U.col, degree:U.deg, grad_year:parseInt(U.yr),
      experience:U.exp, objective:U.obj
    });
    await apiCall('POST', '/api/candidate/projects', { projects: projs });
    buildResume(); showPg('pg-5');
  } catch(err) { alert('Error saving: ' + err.message); }
  finally { setBtnLoading('step5-btn', false, 'Generate Resume →'); }
}

/* ─── RESUME ─── */
function buildResume() {
  const catSkills = {};
  dbSkills.forEach(sk => {
    if (selSkills.includes(sk.skill_name)) {
      if (!catSkills[sk.category]) catSkills[sk.category] = [];
      catSkills[sk.category].push(sk.skill_name);
    }
  });
  let h = `<div class="rn">${U.fn} ${U.ln}</div>
    <div class="rc"><span>${U.em}</span><span>+91 ${U.mob}</span><span>${U.col}</span><span>${U.deg}</span><span>Class of ${U.yr}</span></div>
    <hr class="rd">`;
  if (U.obj) h += `<div class="rs">Career Objective</div><div style="font-style:italic;font-size:.83rem;color:#333">${U.obj}</div>`;
  h += `<div class="rs">Education</div><div style="font-size:.83rem"><strong>${U.deg}</strong><br>${U.col} | Expected: ${U.yr}</div><div class="rs">Technical Skills</div>`;
  for (const [cat, skills] of Object.entries(catSkills))
    h += `<div class="rsk"><strong>${cat}:</strong> ${skills.map(s=>`${s} (${skillLvl[s]})`).join(' · ')}</div>`;
  if (projs.length) {
    h += `<div class="rs">Projects</div>`;
    projs.forEach((p,i) => h += `<div class="rp"><b>${i+1}. ${p.n}</b>${p.d||'Details discussed in interview.'}</div>`);
  }
  if (U.exp) h += `<div class="rs">Experience</div><div style="font-size:.83rem">${U.exp}</div>`;
  h += `<div class="rs">Languages</div><div style="font-size:.83rem">English (Professional) · Telugu (Native) · Hindi (Conversational)</div>`;
  document.getElementById('res-out').innerHTML = h;
}

/* ─── PERMISSIONS ─── */
async function step6() {
  showPg('pg-6');
  try {
    mediaStream = await navigator.mediaDevices.getUserMedia({ video:true, audio:true });
    document.getElementById('vid-prev').srcObject = mediaStream;
    const st = document.getElementById('cam-st');
    st.textContent = '✅ Camera & Microphone ready!'; st.style.color = 'var(--ok)';
    document.getElementById('begin-btn').disabled = false;
  } catch(e) {
    document.getElementById('cam-st').textContent = '❌ Access denied. Camera & microphone are required.';
    document.getElementById('cam-st').style.color = 'var(--bad)';
  }
}

/* ─── MCQ — questions from DB ─── */
async function beginMCQ() {
  document.getElementById('begin-btn').disabled = true;
  document.getElementById('begin-btn').textContent = '⏳ Creating session…';
  try {
    const data = await apiCall('POST', '/api/interview/start', {
      selected_skills: selSkills, skill_levels: skillLvl
    });
    sessionId = data.session_id;
  } catch(err) {
    alert('Error creating session: ' + err.message);
    document.getElementById('begin-btn').disabled = false;
    document.getElementById('begin-btn').textContent = 'I Understand — Start MCQ Round →';
    return;
  }
  try {
    mcqAll = await apiCall('GET', `/api/interview/${sessionId}/mcq-questions`);
  } catch(err) {
    alert('Error loading questions from database: ' + err.message); return;
  }
  if (!mcqAll || mcqAll.length === 0) {
    alert('No questions found in the database for your selected skills. Please ensure the database is seeded correctly.');
    return;
  }
  mcqResults = []; mcqCorrect = 0; mcqIdx = 0; mcqAnswered = false;
  document.getElementById('mcq-vid').srcObject = mediaStream;
  showPg('pg-mcq');
  setTimeout(() => anticheat = true, 2000);
  renderMCQ();
}

function renderMCQ() {
  if (mcqIdx >= mcqAll.length) { showMCQResults(); return; }
  const cur = mcqAll[mcqIdx]; mcqAnswered = false;
  document.getElementById('mcq-pf').style.width = Math.round((mcqIdx/mcqAll.length)*100) + '%';
  document.getElementById('mcq-prog').textContent = `Question ${mcqIdx+1} of ${mcqAll.length}`;
  document.getElementById('mcq-badge').textContent = cur.skill;
  document.getElementById('mcq-q').textContent = cur.q;
  document.getElementById('mcq-explain').className = 'mcq-explain';
  document.getElementById('mcq-submit').style.display = '';
  document.getElementById('mcq-next').style.display = 'none';
  const opts = document.getElementById('mcq-opts'); opts.innerHTML = '';
  ['A','B','C','D'].forEach((l, i) => {
    if (cur.opts[i] === undefined) return;
    const div = document.createElement('div');
    div.className = 'mcq-opt'; div.dataset.idx = i;
    div.innerHTML = `<span class="mcq-letter">${l}</span><span>${cur.opts[i]}</span>`;
    div.onclick = () => {
      if (mcqAnswered) return;
      document.querySelectorAll('.mcq-opt').forEach(o => o.classList.remove('selected'));
      div.classList.add('selected');
    };
    opts.appendChild(div);
  });
}

function submitMCQ() {
  if (mcqAnswered) return;
  const sel = document.querySelector('.mcq-opt.selected');
  if (!sel) { alert('Please select an answer first.'); return; }
  mcqAnswered = true;
  const chosen = parseInt(sel.dataset.idx);
  const cur = mcqAll[mcqIdx];
  const isCorrect = chosen === cur.ans;
  if (isCorrect) mcqCorrect++;
  document.querySelectorAll('.mcq-opt').forEach((o, i) => {
    o.classList.add('locked');
    if (i === cur.ans) o.classList.add('correct');
    else if (i === chosen && !isCorrect) o.classList.add('wrong');
  });
  const exp = document.getElementById('mcq-explain');
  exp.textContent = (isCorrect ? '✅ Correct! ' : '❌ Wrong! ') + cur.exp;
  exp.className = 'mcq-explain show';
  mcqResults.push({ question_id:cur.question_id, skill:cur.skill, q:cur.q, opts:cur.opts,
    chosen, correct:cur.ans, isCorrect, correctAnswer:cur.opts[cur.ans], chosenAnswer:cur.opts[chosen] });
  document.getElementById('mcq-score-live').textContent = `Score: ${mcqCorrect}/${mcqIdx+1}`;
  document.getElementById('mcq-submit').style.display = 'none';
  document.getElementById('mcq-next').style.display = '';
}

function nextMCQ() { mcqIdx++; if (mcqIdx >= mcqAll.length) { showMCQResults(); return; } renderMCQ(); }

function showMCQResults() {
  const total = mcqAll.length, pct = Math.round((mcqCorrect/total)*100);
  document.getElementById('mcq-pf').style.width = '100%';
  document.getElementById('ms-cor').textContent = mcqCorrect;
  document.getElementById('ms-wrg').textContent = total - mcqCorrect;
  document.getElementById('ms-tot').textContent = total;
  document.getElementById('ms-pct').textContent = pct + '%';
  document.getElementById('mcq-mini').style.display = 'flex';
  document.getElementById('mcq-main').style.display = 'none';
}

/* ─── ANTI-CHEAT ─── */
document.addEventListener('visibilitychange', async () => {
  if (!anticheat) return;
  if (document.visibilityState === 'hidden') {
    anticheat = false; stopRec(); speechSynthesis.cancel();
    if (sessionId) {
      try { await apiCall('POST', `/api/interview/${sessionId}/cheat-event`,
        { event_type:'tab_switch', message:'Candidate switched tabs during interview' }); } catch(e) {}
    }
    setTimeout(() => { alert('Security Violation: Tab switch detected. Session terminated.'); location.reload(); }, 100);
  }
});

/* ─── VERBAL — questions from DB ─── */
async function startVerbalInterview() {
  // save MCQ results to DB
  try { await apiCall('POST', `/api/interview/${sessionId}/mcq-submit`, { mcq_results:mcqResults }); }
  catch(e) { console.warn('MCQ submit:', e.message); }

  // fetch verbal questions from DB
  try {
    allQ = await apiCall('GET', `/api/interview/${sessionId}/verbal-questions`);
  } catch(e) {
    console.warn('Verbal Q fetch:', e.message);
    allQ = [
      { skill:'Introduction', q:'Please introduce yourself — your name, background, and what you are most passionate about.', a:'name background education skills career interests' },
      { skill:'Wrap-Up', q:'Where do you see yourself in the next 3 to 5 years in this field?', a:'career goals aligned field ambition continuous learning' }
    ];
  }

  // inject project questions
  if (projs.length) {
    const insertAt = Math.max(1, allQ.length - 2);
    allQ.splice(insertAt, 0, { skill:'Projects', vq_id:null,
      q:`Tell us about your project "${projs[0].n}". Your approach, role, and challenges faced.`,
      a:'project goal tech stack contribution challenges solved' });
  }
  if (projs.length > 1) {
    allQ.splice(allQ.length - 1, 0, { skill:'Projects', vq_id:null,
      q:`Describe "${projs[1].n}" — the tech stack and what you learned.`,
      a:'technologies architecture lessons learned impact reflection' });
  }

  qIdx = 0; savedAns = []; listening = false;
  document.getElementById('cv').srcObject = mediaStream;
  document.getElementById('rdot').classList.add('live');
  document.getElementById('rlbl').textContent = 'Recording';
  document.getElementById('ptot').textContent = allQ.length;
  showPg('pg-iv');
  document.getElementById('iv-rec').disabled = false;
  document.getElementById('iv-speak').disabled = false;
  loadQ();
}

function loadQ() {
  if (qIdx >= allQ.length) { endInterview(); return; }
  const cur = allQ[qIdx];
  document.getElementById('sk-badge').textContent = cur.skill;
  document.getElementById('qc').textContent = `Question ${qIdx+1} of ${allQ.length}`;
  document.getElementById('pq').textContent = qIdx+1;
  const p = Math.round((qIdx/allQ.length)*100);
  document.getElementById('pf').style.width = p+'%'; document.getElementById('ppct').textContent = p+'%';
  const qt = document.getElementById('q-txt'); qt.textContent = ''; qt.classList.add('typing');
  let i = 0;
  const iv = setInterval(() => {
    qt.textContent += cur.q[i++];
    if (i >= cur.q.length) { clearInterval(iv); qt.classList.remove('typing'); speakQ(cur.q); }
  }, 24);
  document.getElementById('txb').textContent = 'Your spoken answer will appear here…';
  document.getElementById('iv-next').disabled = true;
  document.getElementById('iv-stop').disabled = true;
  document.getElementById('iv-rec').disabled = false;
}

function speakQ(t) {
  speechSynthesis.cancel();
  const u = new SpeechSynthesisUtterance(t); u.rate = 0.9; u.pitch = 0.95; u.lang = 'en-IN';
  const mv = speechSynthesis.getVoices().find(v => /david|mark|daniel|james|male/i.test(v.name));
  if (mv) u.voice = mv;
  u.onstart = () => setTalk(true); u.onend = () => setTalk(false);
  speechSynthesis.speak(u);
}

function setTalk(on) {
  document.getElementById('av-inn').classList.toggle('tk', on);
  document.getElementById('wvs').classList.toggle('on', on);
  document.getElementById('wl').textContent = on ? 'Speaking…' : 'Waiting…';
  animMouth(on);
}

let mRaf = null, mOn = false;
function animMouth(on) {
  mOn = on; const lo = document.getElementById('av-lower');
  if (!on) { cancelAnimationFrame(mRaf); lo.setAttribute('d','M-20,0 Q0,5 20,0 Q8,3 0,2 Q-8,3 -20,0Z'); return; }
  (function f() { if (!mOn) return; const o=(Math.sin(Date.now()/90)*.5+.5)*13; lo.setAttribute('d',`M-20,0 Q0,${5+o} 20,0 Q8,3 0,2 Q-8,3 -20,0Z`); mRaf=requestAnimationFrame(f); })();
}

function startTimer() { timerSec=0; clearInterval(timerIv); timerIv=setInterval(()=>{ timerSec++; const m=String(Math.floor(timerSec/60)).padStart(2,'0'),s=String(timerSec%60).padStart(2,'0'); document.getElementById('tmr').textContent=`${m}:${s}`; },1000); }
function stopTimer() { clearInterval(timerIv); }
function stopRec() { listening=false; if(recog){try{recog.onend=null;recog.stop();}catch(e){}recog=null;} }

document.getElementById('iv-rec').addEventListener('click', () => {
  speechSynthesis.cancel(); setTalk(false);
  document.getElementById('rdot').classList.add('live'); document.getElementById('rlbl').textContent='Recording…';
  document.getElementById('iv-rec').disabled=true; document.getElementById('iv-stop').disabled=false;
  document.getElementById('iv-speak').disabled=true; document.getElementById('txb').textContent='…listening…';
  startTimer();
  const SR = window.SpeechRecognition || window.webkitSpeechRecognition;
  if (SR) {
    recog=new SR(); recog.continuous=true; recog.interimResults=true; recog.lang='en-IN';
    let fin='';
    recog.onresult=e=>{let tmp='';for(let i=e.resultIndex;i<e.results.length;i++)e.results[i].isFinal?fin+=e.results[i][0].transcript+' ':tmp+=e.results[i][0].transcript;document.getElementById('txb').textContent=(fin+tmp).trim()||'…';};
    recog.onerror=err=>{if(err.error==='no-speech'||err.error==='aborted')return;};
    recog.onend=()=>{if(listening)try{recog.start();}catch(e){}};
    listening=true; try{recog.start();}catch(e){}
  } else { document.getElementById('txb').textContent='Speech Recognition not supported. Use Google Chrome.'; }
});

document.getElementById('iv-stop').addEventListener('click', () => {
  stopTimer(); stopRec();
  document.getElementById('rdot').classList.remove('live'); document.getElementById('rlbl').textContent='Camera on';
  document.getElementById('iv-stop').disabled=true; document.getElementById('iv-next').disabled=false;
  document.getElementById('iv-speak').disabled=false;
  const ans = document.getElementById('txb').textContent;
  const cur = allQ[qIdx];
  savedAns.push({ vq_id:cur.vq_id||null, skill:cur.skill, q:cur.q, a:cur.a||'', ans:ans==='…listening…'?'':ans, dur:timerSec });
  const div=document.createElement('div'); div.className='ai-ans';
  div.innerHTML=`<small>Q${savedAns.length} · ${cur.skill}</small>${ans||'[no speech detected]'}`;
  document.getElementById('ans-list').appendChild(div);
  document.getElementById('ans-card').style.display='block';
});

document.getElementById('iv-speak').addEventListener('click', () => speakQ(allQ[qIdx].q));
document.getElementById('iv-next').addEventListener('click', () => {
  speechSynthesis.cancel(); setTalk(false); qIdx++;
  document.getElementById('iv-next').disabled=true; document.getElementById('iv-rec').disabled=false;
  document.getElementById('tmr').textContent='00:00'; setTimeout(loadQ,300);
});
document.getElementById('iv-start').addEventListener('click', function() {
  this.disabled=true; document.getElementById('iv-rec').disabled=false; document.getElementById('iv-speak').disabled=false;
});

/* ─── END INTERVIEW ─── */
async function endInterview() {
  anticheat=false; speechSynthesis.cancel(); setTalk(false);
  if (mediaStream) mediaStream.getTracks().forEach(t => t.stop());
  stopRec();
  showPg('pg-score');
  document.getElementById('score-loading').style.display='flex';
  await runEvaluation();
}

/* ─── EVALUATION — keyword match + save to DB ─── */
async function runEvaluation() {
  const markStep = (i, state) => {
    const el = document.getElementById('ls-'+i);
    if (el) el.className = 'load-step ' + (state==='done'?'done':state==='active'?'active':'');
  };

  markStep(0,'active');
  try { await apiCall('POST',`/api/interview/${sessionId}/mcq-submit`,{mcq_results:mcqResults}); } catch(e){}
  await delay(600); markStep(0,'done');

  markStep(1,'active');
  try { await apiCall('POST',`/api/interview/${sessionId}/verbal-submit`,{saved_answers:savedAns}); } catch(e){ console.warn(e.message); }
  await delay(500); markStep(1,'done');

  markStep(2,'active');
  // Score verbal answers by keyword matching with DB ideal_keywords
  const verbal_scores = savedAns.map((item, i) => {
    const keywords = (item.a||'').toLowerCase().split(/[\s,]+/).filter(w=>w.length>2);
    const ansWords = (item.ans||'').toLowerCase().split(/\s+/);
    const matched = keywords.filter(kw => ansWords.some(w => w.includes(kw)||kw.includes(w))).length;
    const kwScore = keywords.length>0 ? Math.round((matched/keywords.length)*100) : 0;
    const wc = ansWords.filter(w=>w.length>1).length;
    const bonus = wc>40?20:wc>20?12:wc>8?5:0;
    const score = Math.min(95, Math.max(5, kwScore+bonus));
    return { q_index:i, skill:item.skill, score,
      note: score>=70 ? 'Great answer! Key concepts covered well.' :
            score>=45 ? 'Partial. Include more technical terms and examples.' :
            'Too brief. Expand with specific concepts and examples.' };
  });
  await delay(600); markStep(2,'done');

  markStep(3,'active');
  const mcqPct = mcqAll.length ? Math.round((mcqCorrect/mcqAll.length)*100) : 0;
  const verbAvg = verbal_scores.length ? Math.round(verbal_scores.reduce((a,b)=>a+b.score,0)/verbal_scores.length) : 0;
  const overall = Math.round(mcqPct*0.35 + verbAvg*0.65);
  const skill_scores = {};
  selSkills.forEach(sk => {
    const vItems=verbal_scores.filter(v=>v.skill===sk);
    const mItems=mcqResults.filter(r=>r.skill===sk);
    const vAvg=vItems.length?Math.round(vItems.reduce((a,b)=>a+b.score,0)/vItems.length):null;
    const mAvg=mItems.length?Math.round((mItems.filter(r=>r.isCorrect).length/mItems.length)*100):null;
    if (vAvg!==null&&mAvg!==null) skill_scores[sk]=Math.round(mAvg*.4+vAvg*.6);
    else if (vAvg!==null) skill_scores[sk]=vAvg;
    else if (mAvg!==null) skill_scores[sk]=mAvg;
    else skill_scores[sk]=50;
  });
  const grade = overall>=85?'Excellent':overall>=70?'Good':overall>=55?'Average':'Needs Practice';
  const feedback = buildFeedback(overall, mcqPct, verbAvg, skill_scores);
  const summary_line = `${U.fn} demonstrated ${grade.toLowerCase()} performance — MCQ: ${mcqPct}%, Verbal: ${verbAvg}%.`;
  await delay(400); markStep(3,'done');

  markStep(4,'active');
  try {
    await apiCall('POST',`/api/interview/${sessionId}/evaluate`,{
      mcq_correct:mcqCorrect, mcq_total:mcqAll.length,
      verbal_scores, skill_scores, overall_score:overall,
      grade, feedback, summary_line
    });
  } catch(e){ console.warn('Evaluate save:', e.message); }
  await delay(400); markStep(4,'done');

  await delay(300);
  document.getElementById('score-loading').style.display='none';
  renderScoreReport({ verbal_scores, skill_scores, overall_score:overall, grade, feedback, summary_line });
}

function buildFeedback(overall, mcqPct, verbAvg, skillScores) {
  const fb = [];
  fb.push({icon:'📊',title:'Performance Summary',body:`You scored ${overall}% overall — MCQ: ${mcqPct}%, Verbal average: ${verbAvg}%.`});
  if (verbAvg<50) fb.push({icon:'🎤',title:'Improve Verbal Answers',body:'Aim for 30–60 second responses with concrete technical examples.'});
  else if (verbAvg<70) fb.push({icon:'🎤',title:'Strengthen Verbal Depth',body:'Good start! Add specific examples and relate concepts to real-world usage.'});
  else fb.push({icon:'✅',title:'Strong Communication',body:'Excellent verbal responses! Keep up the detailed, example-driven answers.'});
  const weak = Object.entries(skillScores).filter(([_,s])=>s<60).map(([sk])=>sk);
  if (weak.length) fb.push({icon:'📚',title:'Focus Areas',body:`Revise: ${weak.join(', ')}. Practice explaining these out loud.`});
  if (mcqPct<60) fb.push({icon:'❓',title:'Revise MCQ Concepts',body:'Review fundamentals for your selected skills. Practice MCQs daily.'});
  fb.push({icon:'🚀',title:'Next Steps',body:'Build projects, contribute to GitHub, solve LeetCode problems, and schedule regular mock interviews.'});
  return fb;
}

/* ─── RENDER SCORE REPORT ─── */
function renderScoreReport(ai) {
  const overall = Math.min(100, Math.max(0, ai.overall_score||0));
  const mcqPct = mcqAll.length ? Math.round((mcqCorrect/mcqAll.length)*100) : 0;
  const col = overall>=85?'#34d399':overall>=70?'#38bdf8':overall>=55?'#fbbf24':'#f87171';
  const ring = document.getElementById('ring-fg');
  ring.style.stroke = col;
  setTimeout(() => { ring.style.strokeDashoffset = 351.86-(351.86*(overall/100)); }, 120);
  document.getElementById('ring-n').textContent = overall+'%';
  const grade = ai.grade||'—';
  const emoji = overall>=85?'🌟':overall>=70?'👍':overall>=55?'📈':'📚';
  const gc = overall>=85?'#065f46':overall>=70?'#1e40af':overall>=55?'#92400e':'#991b1b';
  const gb = overall>=85?'rgba(52,211,153,.15)':overall>=70?'rgba(56,189,248,.15)':overall>=55?'rgba(251,191,36,.15)':'rgba(248,113,113,.15)';
  const badge = document.getElementById('gbadge');
  badge.textContent=`${emoji} ${grade}`; badge.style.background=gb; badge.style.color=gc; badge.style.border=`1px solid ${col}40`;
  document.getElementById('cand-sum').textContent = ai.summary_line||`${U.fn} ${U.ln} · ${U.deg}`;

  // MCQ summary
  document.getElementById('f-mcq-cor').textContent=mcqCorrect;
  document.getElementById('f-mcq-wrg').textContent=mcqAll.length-mcqCorrect;
  document.getElementById('f-mcq-pct').textContent=mcqPct+'%';
  const dl=document.getElementById('mcq-detail-list'); dl.innerHTML='';
  mcqResults.forEach((r,i)=>{
    const d=document.createElement('div'); d.className='mcq-item';
    const L=['A','B','C','D'];
    d.innerHTML=`<div class="qi"><strong>Q${i+1} [${r.skill}]</strong> ${r.q}</div>
      <div class="qa-row">
        <span class="qa-chip ${r.isCorrect?'chip-ok':'chip-bad'}">${r.isCorrect?'✅':'❌'} Your: ${L[r.chosen]}. ${r.opts[r.chosen]}</span>
        ${!r.isCorrect?`<span class="qa-chip chip-ok">✔ Correct: ${L[r.correct]}. ${r.opts[r.correct]}</span>`:''}
      </div>`;
    dl.appendChild(d);
  });

  // Verbal results
  const vl=document.getElementById('verb-detail-list'); vl.innerHTML='';
  const verbalMap={};
  (ai.verbal_scores||[]).forEach(v=>{ verbalMap[v.q_index]=v; });
  savedAns.forEach((item,i)=>{
    const ev=verbalMap[i]||{score:0,note:'Not evaluated.'};
    const sc=ev.score||0;
    const bg=sc>=70?'rgba(52,211,153,.15)':sc>=45?'rgba(251,191,36,.15)':'rgba(248,113,113,.12)';
    const fg=sc>=70?'#34d399':sc>=45?'#fbbf24':'#f87171';
    const br=sc>=70?'rgba(52,211,153,.3)':sc>=45?'rgba(251,191,36,.3)':'rgba(248,113,113,.3)';
    const div=document.createElement('div'); div.className='verb-item';
    div.innerHTML=`<div class="verb-q"><strong>Q${i+1}</strong> <span style="color:var(--ac);font-size:.72rem;margin-left:4px">[${item.skill}]</span> ${item.q}</div>
      <div class="verb-ans">${item.ans||'[No answer recorded]'}</div>
      <div class="verb-score-row">
        <span class="verb-score-pill" style="background:${bg};color:${fg};border:1px solid ${br}">DB Match Score: ${sc}/100</span>
        <span style="font-size:.72rem;color:var(--mu);margin-left:4px">⏱ ${item.dur}s</span>
      </div>
      <div class="verb-ai-note">💬 ${ev.note||''}</div>`;
    vl.appendChild(div);
  });

  // Skill-wise
  const sr=document.getElementById('skill-rows'); sr.innerHTML='';
  for (const [sk,sc] of Object.entries(ai.skill_scores||{})) {
    const bc=sc>=85?'#34d399':sc>=70?'#38bdf8':sc>=55?'#fbbf24':'#f87171';
    const pc=sc>=85?'var(--ok)':sc>=70?'var(--ac)':sc>=55?'var(--warn)':'var(--bad)';
    const row=document.createElement('div'); row.className='sk-row';
    row.innerHTML=`<div class="sk-nm">${sk}</div><div class="sk-bw"><div class="sk-bf" style="width:0%;background:${bc}" data-w="${sc}"></div></div><div class="sk-pc" style="color:${pc}">${sc}%</div>`;
    sr.appendChild(row);
  }
  setTimeout(()=>document.querySelectorAll('.sk-bf').forEach(b=>b.style.width=b.dataset.w+'%'),200);

  // Feedback
  const fb=document.getElementById('fb-list'); fb.innerHTML='';
  (ai.feedback||[]).forEach(f=>{
    const d=document.createElement('div'); d.className='fbi';
    d.innerHTML=`<div class="fbi-ic">${f.icon||'💬'}</div><div class="fbi-tx"><strong>${f.title}</strong><br>${f.body}</div>`;
    fb.appendChild(d);
  });
}

speechSynthesis.onvoiceschanged = () => {};
</script>
</body>
</html>

```

---

## 4. Global Typography Styles (`backend/public/fonts/fonts.css`)
```css
@font-face {
  font-family: 'Inter';
  font-style: normal;
  font-weight: 300;
  font-display: swap;
  src: url(/public/fonts/inter-300.ttf) format('truetype');
}
@font-face {
  font-family: 'Inter';
  font-style: normal;
  font-weight: 400;
  font-display: swap;
  src: url(/public/fonts/inter-400.ttf) format('truetype');
}
@font-face {
  font-family: 'Inter';
  font-style: normal;
  font-weight: 500;
  font-display: swap;
  src: url(/public/fonts/inter-500.ttf) format('truetype');
}
@font-face {
  font-family: 'Inter';
  font-style: normal;
  font-weight: 600;
  font-display: swap;
  src: url(/public/fonts/inter-600.ttf) format('truetype');
}
@font-face {
  font-family: 'Syne';
  font-style: normal;
  font-weight: 400;
  font-display: swap;
  src: url(/public/fonts/syne-400.ttf) format('truetype');
}
@font-face {
  font-family: 'Syne';
  font-style: normal;
  font-weight: 600;
  font-display: swap;
  src: url(/public/fonts/syne-600.ttf) format('truetype');
}
@font-face {
  font-family: 'Syne';
  font-style: normal;
  font-weight: 700;
  font-display: swap;
  src: url(/public/fonts/syne-700.ttf) format('truetype');
}
@font-face {
  font-family: 'Syne';
  font-style: normal;
  font-weight: 800;
  font-display: swap;
  src: url(/public/fonts/syne-800.ttf) format('truetype');
}

```

---

