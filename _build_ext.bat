@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" -vcvars_ver=14.44
set DISTUTILS_USE_SDK=1
set NVCC_PREPEND_FLAGS=-allow-unsupported-compiler
cd /d "c:\Users\User\Documents\Programació\Tri-splat"
where cl
.venv\Scripts\python.exe -m pip install -e %1 --no-build-isolation
