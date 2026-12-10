@echo off
cd /d "C:\chattertext"
set "HF_HUB_OFFLINE=1"
set "TRANSFORMERS_OFFLINE=1"
set "HF_HUB_CACHE=%USERPROFILE%\.cache\huggingface\hub"
set "HUGGINGFACE_HUB_CACHE=%USERPROFILE%\.cache\huggingface\hub"
"C:\chattertext\venv_chatterbox-notebook\Scripts\python.exe" "C:\chattertext\ChatterText_3_8.py"
pause

