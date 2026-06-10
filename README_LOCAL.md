# TriSplat Local Setup (Windows)

Aquest fitxer explica com preparar un entorn local a Windows per provar TriSplat.

## Requisits

- Python 3.10 instal·lat i accessible com `python`
- GPU NVIDIA amb CUDA 11.8 compatible (recomanat)
- Visual Studio Build Tools / C++ build tools instal·lats
- Git instal·lat

## Passos d'instal·lació

1. Obre PowerShell a la carpeta del projecte:
   ```powershell
   cd "c:\Users\User\Documents\Programació\Tri-splat"
   ```

2. Crea l'entorn virtual i activa'l:
   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   ```

3. Actualitza `pip`, `setuptools` i `wheel`:
   ```powershell
   python -m pip install --upgrade pip setuptools wheel
   ```

4. Instal·la PyTorch amb CUDA 11.8 i les dependències principals:
   ```powershell
   python -m pip install --extra-index-url https://download.pytorch.org/whl/cu118 torch==2.1.2 torchvision==0.16.2 torchaudio==2.1.2
   ```

5. Instal·la la resta de dependències del projecte:
   ```powershell
   python -m pip install -r requirements.txt --no-build-isolation
   ```

6. Compila i instal·la les extensions locals:
   ```powershell
   python -m pip install -e submodules/diff-triangle-rasterization --no-build-isolation
   python -m pip install -e submodules/simple-knn --no-build-isolation
   python -m pip install -e src/model/encoder/backbone/croco/curope --no-build-isolation
   ```

## Prova ràpida

Un cop acabada la instal·lació, fes una prova d’importació:

```powershell
python -c "import sys; sys.path.append('.'); import src.main; print('TriSplat import OK')"
```

Si això funciona, ja tens l’entorn Python preparat per executar scripts d’inferència i evaluació.

## Notes

- Si no tens CUDA, instal·la la versió CPU de PyTorch o ajusta l’URL d’index segons la teva plataforma.
- Les dades i checkpoints no es descarreguen automàticament.
- Per executar una inferència simple, utilitza `python -m src.scripts.infer_custom_mesh --help`.
