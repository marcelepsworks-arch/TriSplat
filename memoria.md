TriSplat clonado des de https://github.com/ziplab/TriSplat

# Instal·lació local a Windows (procés real verificat)

Entorn: Windows 11, GPU NVIDIA RTX 4050 (6 GB), Python 3.10, venv a `.venv`.

## ⚠️ La ruta del projecte NO pot tenir accents
`ninja` (que PyTorch fa servir per compilar les extensions CUDA) no gestiona
caràcters no-ASCII a les rutes i falla amb "missing and no known rule to make it".
El projecte s'ha de tenir en una ruta sense accents, p.ex.
`C:\Users\User\Documents\Programacio\Tri-splat` (sense la ó).

## Matriu de versions (crítica)
- PyTorch ha de coincidir en versió major de CUDA amb `nvcc`.
  Aquí: `nvcc` és 12.1 → cal **torch 2.1.2+cu121** (no cu118 com diu el README).
- CUDA 12.1 només admet MSVC fins a ~14.39. Els toolsets 14.44 / 14.51 fallen
  amb `STL1002: Unexpected compiler version, expected CUDA 12.4 or newer`.
  Cal el toolset **MSVC 14.39** (VS 2022 17.9), instal·lable amb:
  `vs_installer setup.exe modify --installPath "...\BuildTools" --add Microsoft.VisualStudio.Component.VC.14.39.17.9.x86.x64 --quiet --norestart`
  (NO existeix el flag `--wait`).

## Passos
1. `python -m venv .venv` i activar.
2. `python -m pip install --upgrade pip "setuptools==69.5.1" wheel`
   (setuptools modern >=70 treu `pkg_resources`, que torch 2.1.2 encara necessita).
3. `python -m pip install --index-url https://download.pytorch.org/whl/cu121 torch==2.1.2 torchvision==0.16.2 torchaudio==2.1.2`
4. `python -m pip install -r requirements.txt --no-build-isolation`
   (baixa numpy a 1.26.4, necessari per torch 2.1.2).
5. Compilar extensions des d'un entorn amb el toolset 14.39 carregat:
   `vcvars64.bat -vcvars_ver=14.39` + `set DISTUTILS_USE_SDK=1`, i després
   `pip install -e` de: `submodules/diff-triangle-rasterization`,
   `submodules/simple-knn`, `src/model/encoder/backbone/croco/curope`.
   Veure `_build_all.bat`.
6. 4a extensió no documentada al README, necessària per `import src.main`
   (visualització), el fork de pixelSplat/mvsplat (retorna depth/opacity/
   n_touched i usa `projmatrix_raw`):
   `git clone --recursive https://github.com/dcharatan/diff-gaussian-rasterization-modified`
   sota `submodules/` i `pip install -e` (compila net, sense pegats).
   La inferència `infer_custom_mesh` NO la necessita.

## Pegats de codi per Windows
- `cuda_rasterizer/forward.cu`: afegit `typedef unsigned int uint;` sota `#ifdef _WIN32`
  (el tipus `uint` és de Linux i no existeix a MSVC).

## Pesos i checkpoints (descarregats)
- `pretrained_weights/pi3.safetensors` (3.66 GB)
- `pretrained_weights/omnidata_dpt_normal_v2.ckpt` (1.86 GB)
- `checkpoints/re10k_trisplat.ckpt` (4.19 GB)

## Notes
- Cal descarregar pesos inicials i checkpoints manualment (veure README).
- Datasets a data/re10k i data/dl3dv.
- Prova ràpida: `python -c "import src.main; print('OK')"`.
- Inferència amb imatges pròpies: `python -m src.scripts.infer_custom_mesh --help`.
