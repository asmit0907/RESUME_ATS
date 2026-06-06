@echo off
echo ===================================================
echo  ResumeAI - Git Push and Deployment Helper
echo ===================================================
echo.
set /p REPO_URL="Enter your GitHub Repository URL (e.g. https://github.com/username/ats-resume-scorer.git): "
if "%REPO_URL%"=="" (
    echo Repo URL cannot be empty.
    pause
    exit /b
)

echo.
echo [1/4] Initializing Git...
git init

echo [2/4] Creating .gitignore to protect your secrets.toml...
echo .streamlit/secrets.toml > .gitignore
echo __pycache__/ >> .gitignore
echo *.pyc >> .gitignore
echo .git/ >> .gitignore

echo [3/4] Adding files...
git add .

echo [4/4] Committing and Pushing code to main...
git commit -m "Deploying ATS Scorer with Groq & Gemini support"
git branch -M main
git remote remove origin >nul 2>&1
git remote add origin %REPO_URL%
git push -u origin main -f

echo.
echo ===================================================
echo  Code uploaded successfully!
echo  Now go to https://share.streamlit.io to deploy.
echo ===================================================
pause
