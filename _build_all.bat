@echo off
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat" -vcvars_ver=14.44
set "DISTUTILS_USE_SDK=1"
set "NVCC_PREPEND_FLAGS=-allow-unsupported-compiler"
cd /d "%~dp0"
echo ===== BUILD diff-triangle-rasterization =====
.venv\Scripts\python.exe -m pip install -e submodules/diff-triangle-rasterization --no-build-isolation
if errorlevel 1 exit /b 1
echo ===== BUILD simple-knn =====
.venv\Scripts\python.exe -m pip install -e submodules/simple-knn --no-build-isolation
if errorlevel 1 exit /b 1
echo ===== BUILD curope =====
.venv\Scripts\python.exe -m pip install -e src/model/encoder/backbone/croco/curope --no-build-isolation
if errorlevel 1 exit /b 1
echo ===== ALL EXTENSIONS BUILT OK =====
