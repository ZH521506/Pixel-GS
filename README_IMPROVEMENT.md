# Pixel-GS Improvement: Adaptive Density Control

> **SLAM Technology Final Project** | University of Shanghai for Science and Technology  
> Student: Dong Zhang (2335053628)

---

## 1. Improvements Overview

This repository contains two improvements to Pixel-GS's densification logic (*See report §4--§5 for full methodology*):

| # | Improvement | Problem Addressed | Location in Paper |
|---|------------|-------------------|-------------------|
| **1** | **Adaptive Density Threshold** | Globally fixed threshold causes Gaussian explosion in dense SfM regions and under-densification in sparse regions | §4.1, §5.1 |
| **2** | **Multi-View Consistency Gate** | Single-view gradient activation produces floaters without cross-view verification | §4.2, §5.2 |

### Key Results (Bicycle, 7k iterations, RTX 4060 Laptop)

| Version | PSNR | SSIM | LPIPS | Training Time | Speedup |
|---------|------|------|-------|---------------|---------|
| Baseline | 24.16 | 0.711 | 0.286 | ~7 hours | 1x |
| **v4 (ours)** | **24.10** | **0.700** | **0.303** | **16 minutes** | **26x** |

### Code Changes (~25 lines)

All modifications are confined to a single file:

```
scene/gaussian_model.py:
  - densify_and_prune():  +16 lines (adaptive threshold + gate)
  - densify_and_split():   +5 lines (tensor threshold support)

train.py:
  - torch.load():  weights_only=False (PyTorch 2.6 compatibility)
```

---

## 2. Environment Setup

### Requirements

| Component | Version |
|-----------|---------|
| OS | Windows 11 / Linux |
| Python | 3.10+ |
| PyTorch | 2.6.0 |
| CUDA | 12.4 |
| GPU | NVIDIA RTX 4060 Laptop (8GB VRAM) or better |

### One-Command Setup

```bash
# 1. Create conda environment
conda create -n pixelgs python=3.10 -y
conda activate pixelgs

# 2. Install PyTorch (CUDA 12.4)
pip install torch==2.6.0 torchvision==0.21.0 torchaudio==2.6.0 --index-url https://download.pytorch.org/whl/cu124

# 3. Install dependencies
pip install plyfile==0.8.1 tqdm GPUtil

# 4. Compile CUDA extensions (REQUIRES VS Build Tools + CUDA Toolkit 12.4)
# On Windows: run from x64 Native Tools Command Prompt for VS 2022
#   set DISTUTILS_USE_SDK=1
#   pip install submodules/diff-gaussian-rasterization --no-build-isolation
#   pip install submodules/simple-knn --no-build-isolation
```

### Dataset

Download [Mip-NeRF 360 dataset](https://jonbarron.info/mipnerf360/) and extract to `360_v2/`:

```
Pixel-GS/
├── 360_v2/
│   ├── bicycle/
│   ├── garden/
│   └── ...
```

---

## 3. Reproduction Commands

### Baseline (Original Pixel-GS)

```bash
# bicycle
python train.py -s 360_v2/bicycle -m output/bicycle --eval -r 4 --data_device cpu --iterations 7000

# garden (with OOM workaround on 8GB VRAM)
python train.py -s 360_v2/garden -m output/garden --eval -r 4 --data_device cpu --iterations 7000 --densify_until_iter 6000
```

### Improved Version (v4 — our best)

```bash
# bicycle (26x speedup, 16 min)
python train.py -s 360_v2/bicycle -m output/bicycle_v4 --eval -r 4 --data_device cpu --iterations 7000

# garden (7x speedup, 53 min, no OOM)
python train.py -s 360_v2/garden -m output/garden_v4 --eval -r 4 --data_device cpu --iterations 7000
```

### Ablation Commands

```bash
# Gate only (v4_gate)
python train.py -s 360_v2/bicycle -m output/bicycle_v4_gate --eval -r 4 --data_device cpu --iterations 7000

# Adaptive threshold only (v4_gd)
python train.py -s 360_v2/bicycle -m output/bicycle_v4_gd --eval -r 4 --data_device cpu --iterations 7000

# Aggressive version (v3)
python train.py -s 360_v2/bicycle -m output/bicycle_v3 --eval -r 4 --data_device cpu --iterations 7000
```

### Evaluation

```bash
# Quantitative metrics (PSNR, SSIM, LPIPS)
python metrics.py -m output/bicycle_v4

# Render novel views
python render.py -m output/bicycle_v4

# Full evaluation
python full_eval.py -m output/bicycle_v4
```

---

## 4. Experiment Logs

All training logs and results are in `logs/`:

```
logs/
├── results_summary.txt     # Summary of all experiment metrics
├── p_5.txt                 # bicycle baseline training log
├── p_6.txt                 # garden baseline training log
├── p_10.txt                # bicycle v3 (aggressive) log
├── p_11.txt                # bicycle v4 (mild) log
├── p_13.txt                # bicycle v4_gate log
├── p_14.txt                # bicycle v4_gd log
├── p_15.txt                # garden v4 log
├── p_16.txt                # bicycle test log
└── p_17.txt                # bicycle test log
```

Detailed per-experiment outputs (renders, point clouds) are in `output/`:

```
output/
├── bicycle/                # Baseline
├── bicycle_v3/             # Aggressive
├── bicycle_v4/             # Best (ours)
├── bicycle_v4_gate/        # Gate-only ablation
├── bicycle_v4_gd/          # Threshold-only ablation
├── garden/                 # Baseline
└── garden_v4/              # Best (ours)
```

---

## 5. Project Structure

```
Pixel-GS/
├── README.md                    # Original Pixel-GS README
├── README_IMPROVEMENT.md        # This file
├── scene/
│   └── gaussian_model.py        # *** Modified: densification improvements
├── train.py                     # *** Modified: PyTorch 2.6 compatibility
├── scripts/
│   └── train_bicycle.bat        # Windows batch training script
├── logs/
│   ├── results_summary.txt
│   └── p_*.txt                  # Training logs
└── output/                      # Experiment outputs
```

---

## 6. Citation

If you use this improvement in your research, please cite both the original Pixel-GS paper and this project:

```bibtex
@inproceedings{zhang2024pixelgs,
  title={Pixel-GS: Density Control with Pixel-aware Gradient for 3D Gaussian Splatting},
  author={Zhang, Zheng and Liu, Wenbo and Xu, Shuang and Cai, Zhaopeng and Ma, Lizhuang and Meng, Xiangxu},
  booktitle={ECCV},
  year={2024}
}

@misc{zhang2025pixelgsimproved,
  title={{Pixel-GS Improvement: Adaptive Density Control for 3D Gaussian Splatting}},
  author={Zhang, Dong},
  year={2025},
  note={SLAM Technology Final Project, USST}
}
```
