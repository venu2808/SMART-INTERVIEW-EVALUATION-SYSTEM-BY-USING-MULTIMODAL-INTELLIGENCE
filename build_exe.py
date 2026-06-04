import os
import shutil
import subprocess

def build():
    print("Building executable with PyInstaller...")
    # Run PyInstaller
    # --noconfirm: overwrite output dir
    # --onedir: create a 1-folder bundle (better for loading separate static files)
    # --name: name of the exe
    subprocess.run([
        "pyinstaller", 
        "--noconfirm", 
        "--onedir", 
        "--name", "SmartInterview", 
        "--hidden-import", "mysql.connector",
        "--hidden-import", "sklearn",
        "--hidden-import", "scipy",
        "backend/run_robust.py"
    ], check=True)

    print("Copying assets to dist/SmartInterview...")
    
    dist_dir = os.path.join("dist", "SmartInterview")
    
    # 1. Copy frontend
    frontend_dest = os.path.join(dist_dir, "frontend")
    if os.path.exists(frontend_dest):
        shutil.rmtree(frontend_dest)
    shutil.copytree("frontend", frontend_dest)
    
    # 2. Copy public (fonts, js)
    public_dest = os.path.join(dist_dir, "public")
    if os.path.exists(public_dest):
        shutil.rmtree(public_dest)
    shutil.copytree(os.path.join("backend", "public"), public_dest)
    
    # 3. Copy .env
    env_src = os.path.join("backend", ".env")
    env_dest = os.path.join(dist_dir, ".env")
    if os.path.exists(env_src):
        shutil.copy(env_src, env_dest)
        
    print("\n--- Build Complete! ---")
    print(f"Your executable is ready at: {os.path.abspath(os.path.join(dist_dir, 'SmartInterview.exe'))}")
    print("You can zip the 'dist/SmartInterview' folder and run it on any Windows laptop.")

if __name__ == "__main__":
    build()
