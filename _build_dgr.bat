@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" -vcvars_ver=14.39
set "DISTUTILS_USE_SDK=1"
cd /d "%~dp0"
.venv\Scripts\python.exe -m pip install -e submodules/diff-gaussian-rasterization-modified --no-build-isolation
