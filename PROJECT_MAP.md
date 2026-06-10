# Project Map — TriSplat (local Windows setup)
_Generated: 2026-06-10_

TriSplat (clonat de https://github.com/ziplab/TriSplat): reconstrucció 3D *pose-free*
a partir d'imatges RGB. Prediu triangles 3D ("triangle splatting") amb un encoder
basat en Pi3 i renderitza amb rasteritzadors CUDA diferenciables. Genera meshes
via TSDF fusion. Entrenament i evaluació amb PyTorch Lightning + Hydra.

## Directory Overview

```
Tri-splat/
├── assets/                  # Índexs d'evaluació JSON (re10k, dl3dv, scannet)
├── checkpoints/             # re10k_trisplat.ckpt (4.19 GB) — checkpoint principal
├── config/                  # Configuració Hydra
│   ├── main.yaml            # Config arrel
│   ├── dataset/             # re10k, dl3dv, scannet(pp), + view_sampler
│   ├── experiment/          # Experiments complets (el d'inferència per defecte:
│   │                        #   trisplat_re10k_triangle_refiner_unet_10m_wide, 224x224)
│   ├── loss/                # mse, lpips, pose, intrinsic, normal_teacher, ...
│   ├── mesh/tsdf_gs2d.yaml  # Config d'extracció de mesh TSDF
│   └── model/{encoder,decoder}/
├── data/                    # Datasets (re10k, dl3dv) — NO descarregats
├── pretrained_weights/      # pi3.safetensors (3.66 GB), omnidata_dpt_normal_v2.ckpt (1.86 GB)
├── scripts/
│   ├── train/               # train_re10k.sh, train_dl3dv.sh (bash, per cluster)
│   └── eval/                # eval_*_mesh.sh + render_mesh*_open3d.py (render offline)
├── src/
│   ├── main.py              # ENTRY POINT entrenament/test (Hydra + Lightning Trainer)
│   ├── config.py            # Dataclasses de config arrel (load_typed_root_config)
│   ├── checkpoint_utils.py  # Càrrega de checkpoints, schedule step
│   ├── dataset/             # DataModule, datasets re10k/scannet, view samplers, shims
│   ├── model/
│   │   ├── model_wrapper.py # LightningModule principal (train/val/test steps)
│   │   ├── encoder/         # EncoderTrisplat (backbone Pi3/croco + triangle adapter)
│   │   └── decoder/         # triangle_splatting_cuda (rasteritzador)
│   ├── mesh/tsdf_gs2d.py    # TSDF fusion → mesh exporter
│   ├── loss/                # Una classe per loss (mse, lpips, pose, normals...)
│   ├── evaluation/          # metrics, pose_evaluator, evaluation_index_generator
│   ├── geometry/            # projection, epipolar_lines, camera_emb
│   ├── scripts/             # CLI: infer_custom_mesh, compute_metrics, export_*_mesh_eval
│   ├── misc/                # utils (image_io, cam_utils, benchmarker, wandb...)
│   ├── third_party/omnidata # Teacher de normals monocular
│   └── visualization/       # layout, video_render, drawing
└── submodules/              # Extensions CUDA (totes 4 compilades i instal·lades -e)
    ├── diff-triangle-rasterization/        # Rasteritzador de triangles (core)
    ├── diff-gaussian-rasterization-modified/ # Fork pixelSplat (cal per import src.main)
    ├── simple-knn/
    └── (+ src/model/encoder/backbone/croco/curope)
```

## Entry Points

| File | Type | Key symbols |
|------|------|-------------|
| src/main.py | Entrenament/test via Hydra (`python -m src.main +experiment=...`) | `train()` (hydra main) |
| src/scripts/infer_custom_mesh.py | **Inferència amb imatges pròpies → mesh** | `main()`, `parse_args()` |
| src/scripts/compute_metrics.py | Càlcul de mètriques offline | `main()` |
| src/scripts/export_mesh_eval.py (+ variants tsdf/dl3dv) | Export de meshes per evaluació | `main()` |
| scripts/eval/render_mesh_open3d.py | Render de meshes amb Open3D + mètriques | `main()` |
| _build_all.bat / _build_dgr.bat | Recompilar extensions CUDA (MSVC 14.39 + cu121) | — |

## File Index (nuclis principals)

### src/main.py
- **Role**: entry point d'entrenament/test (Hydra `config/main.yaml` + Lightning Trainer)
- **Imports from**: model_wrapper, data_module, global_cfg, checkpoint_utils

### src/model/model_wrapper.py
- **Role**: LightningModule — orquestra encoder → decoder → losses → mètriques

### src/model/encoder/ (encoder_trisplat)
- **Role**: encoder pose-free; backbone Pi3 (pretrained_weights/pi3.safetensors),
  prediu intrinsics, poses, geometria i paràmetres de triangles (triangle_adapter)

### src/model/decoder/ (triangle_splatting_cuda)
- **Role**: render diferenciable de triangles via submodule diff-triangle-rasterization

### src/mesh/tsdf_gs2d.py
- **Role**: fusió TSDF dels renders depth → mesh final (config/mesh/tsdf_gs2d.yaml)

### src/scripts/infer_custom_mesh.py
- **Role**: CLI d'inferència sense Trainer ni DataModule. Args clau: `--image-dir`,
  `--ckpt`, `--out-dir`, `--num-views`, `--image-shape`, `--fov-deg`.
  Accepta .jpg/.jpeg/.png/.bmp/.webp; fa resize+center-crop a 224x224 (per defecte
  de l'experiment `trisplat_re10k_triangle_refiner_unet_10m_wide`).

### src/dataset/
- **Role**: data_module.py (Lightning DataModule), dataset_re10k.py (torch chunks),
  view_sampler/ (selecció de vistes context/target), shims/ (crop, augment, normalize)

## Architecture Summary

- **Flux d'inferència custom**: `infer_custom_mesh.py` → carrega config Hydra de
  l'experiment → `EncoderTrisplat` (Pi3 backbone, prediu poses+intrinsics+triangles
  a partir d'imatges RGB soles) → decoder rasteritza → `tsdf_gs2d` fusiona depth
  i exporta el mesh a `--out-dir`. No necessita poses ni COLMAP: és **pose-free**.
- **Flux d'entrenament**: `src/main.py` (Hydra) → `ModelWrapper` (Lightning) →
  DataModule (re10k/dl3dv chunks) → losses (mse+lpips+pose+intrinsic+normal_teacher
  amb Omnidata com a teacher de normals).
- **Capes**: scripts CLI → src/model (nucli) → submodules CUDA (rasterització) /
  src/mesh (TSDF) / src/evaluation (mètriques PSNR/SSIM/LPIPS + mesh metrics).
- **Config**: tot via Hydra (`config/`), tipat amb dataclasses (`src/config.py`).

## Estat de l'entorn local (verificat 2026-06-10)

- Windows 11, RTX 4050 6 GB, Python 3.10, venv a `.venv`.
- torch 2.1.2+cu121 ✔ · les 4 extensions CUDA compilades i instal·lades ✔
- `import src.main` OK ✔ · `torch.cuda.is_available()` → True ✔
- Pesos descarregats: pi3.safetensors, omnidata ckpt, re10k_trisplat.ckpt ✔
- Datasets re10k/dl3dv **no** descarregats (no calen per inferència custom).
- Detalls del procés d'instal·lació i pegats Windows: veure `memoria.md`.
