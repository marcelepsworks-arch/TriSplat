TriSplat clonado des de https://github.com/ziplab/TriSplat

Passos d'instal·lació local:
1. Crear entorn conda amb Python 3.10.
2. pip install --upgrade pip
3. pip install torch==2.1.2 torchvision==0.16.2 torchaudio==2.1.2 --index-url https://download.pytorch.org/whl/cu118
4. pip install -r requirements.txt --no-build-isolation
5. bash scripts/env/rebuild_extensions.sh

Notes:
- També cal descarregar pesos inicials i checkpoints manualment.
- Aquest projecte utilitza datasets a data/re10k i data/dl3dv.
