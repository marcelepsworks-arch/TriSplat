# TriSplat — Com llançar l'aplicació (Windows local)

Instruccions per executar la inferència amb imatges pròpies. L'entorn ja està
instal·lat (veure `README_LOCAL.md` i `memoria.md` per la instal·lació).

## 1. Requisits previs (ja fets)

- venv a `.venv` amb torch 2.1.2+cu121 i les 4 extensions CUDA compilades
- Pesos descarregats:
  - `pretrained_weights/pi3.safetensors`
  - `pretrained_weights/omnidata_dpt_normal_v2.ckpt`
  - `checkpoints/re10k_trisplat.ckpt`

Comprovació ràpida que tot està bé:

```powershell
.\.venv\Scripts\python.exe -c "import src.main; import torch; print('OK | CUDA:', torch.cuda.is_available())"
```

## 2. Preparar les imatges

Posa les fotos en una carpeta, p. ex. `data\prova_mobil\`.
Formats acceptats: `.jpg`, `.jpeg`, `.png`, `.bmp`, `.webp`.

Consells per fotos de mòbil (el checkpoint ve de RealEstate10K — interiors):
- Escena d'interior estàtica, bona llum, sense moviment borrós.
- Mou-te lateralment 20–50 cm entre foto i foto, mirant la mateixa zona.
- Superposició alta entre fotos consecutives (70–80%).
- Càmera principal 1x (ni ultra gran angular ni zoom). FOV assumit: ~60°.
- El model treballa a 224×224 amb retall central: el que importa, al centre.
- Truc: grava un vídeo lent de ~5 s i extreu-ne fotogrames.

## 3. Executar la inferència

Des de l'arrel del projecte (`C:\Users\User\Documents\Programacio\Tri-splat`):

```powershell
.\.venv\Scripts\python.exe -m src.scripts.infer_custom_mesh `
  --image-dir data\prova_mobil `
  --ckpt checkpoints\re10k_trisplat.ckpt `
  --out-dir output\prova1 `
  --num-views 3
```

Paràmetres útils:

| Paràmetre | Per defecte | Notes |
|---|---|---|
| `--num-views N` | — | Quantes imatges agafa de la carpeta. Amb 6 GB de VRAM, comença amb 2–3. |
| `--selection uniform\|first` | `uniform` | Com tria les N imatges de la carpeta. |
| `--view-indices 0,3,7` | — | Tria manual d'imatges (índexs base 0, ordenades per nom). |
| `--image-shape H W` | 224 224 | Mida d'entrada de la xarxa (de l'experiment). |
| `--fov-deg` | 60.0 | FOV horitzontal assumit si no dones intrinsics. |
| `--experiment` | `trisplat_re10k_triangle_refiner_unet_10m_wide` | Config Hydra de `config/experiment/`. |
| `--device` | `cuda` | Cau a `cpu` si no hi ha CUDA (molt lent). |
| `--force` | — | Permet reutilitzar un `--out-dir` existent. |

Ajuda completa: `.\.venv\Scripts\python.exe -m src.scripts.infer_custom_mesh --help`

## 4. Resultat

El mesh i els fitxers de sortida queden a `--out-dir` (p. ex. `output\prova1`).
Es pot obrir amb MeshLab, Blender o el visor 3D del Windows.

## 5. Si falla

- **Out of memory (CUDA OOM)**: baixa `--num-views` a 2, tanca apps que usin GPU.
- **Error d'extensions CUDA**: recompila amb `_build_all.bat` (i `_build_dgr.bat`
  per a diff-gaussian-rasterization-modified). Cal MSVC 14.39 — veure `memoria.md`.
- **Ruta amb accents**: el projecte ha d'estar en ruta sense accents (ninja falla).
