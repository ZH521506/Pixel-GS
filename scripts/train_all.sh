#!/bin/bash
# ================================================
# Pixel-GS Improvement — Training Scripts
# Usage: bash scripts/train_all.sh [experiment]
#   all    — run all experiments
#   bike   — bicycle v4 only
#   garden — garden v4 only
# ================================================

EXP=${1:-bike}
DATA_DEVICE=${DATA_DEVICE:-cpu}

case $EXP in
    "bike_baseline")
        python train.py -s 360_v2/bicycle -m output/bicycle --eval -r 4 --data_device $DATA_DEVICE --iterations 7000
        ;;
    "bike_v4")
        python train.py -s 360_v2/bicycle -m output/bicycle_v4 --eval -r 4 --data_device $DATA_DEVICE --iterations 7000
        ;;
    "bike_v4_gate")
        python train.py -s 360_v2/bicycle -m output/bicycle_v4_gate --eval -r 4 --data_device $DATA_DEVICE --iterations 7000
        ;;
    "bike_v4_gd")
        python train.py -s 360_v2/bicycle -m output/bicycle_v4_gd --eval -r 4 --data_device $DATA_DEVICE --iterations 7000
        ;;
    "garden_baseline")
        python train.py -s 360_v2/garden -m output/garden --eval -r 4 --data_device $DATA_DEVICE --iterations 7000 --densify_until_iter 6000
        ;;
    "garden_v4")
        python train.py -s 360_v2/garden -m output/garden_v4 --eval -r 4 --data_device $DATA_DEVICE --iterations 7000
        ;;
    "bike")
        echo "Running bicycle v4 (ours)..."
        python train.py -s 360_v2/bicycle -m output/bicycle_v4 --eval -r 4 --data_device $DATA_DEVICE --iterations 7000
        ;;
    "garden")
        echo "Running garden v4 (ours)..."
        python train.py -s 360_v2/garden -m output/garden_v4 --eval -r 4 --data_device $DATA_DEVICE --iterations 7000
        ;;
    *)
        echo "Usage: bash scripts/train_all.sh [bike|garden|bike_v4|bike_v4_gate|bike_v4_gd|garden_v4|all]"
        echo ""
        echo "Quick start:"
        echo "  bash scripts/train_all.sh bike     # bicycle v4 (16 min)"
        echo "  bash scripts/train_all.sh garden   # garden v4 (53 min)"
        ;;
esac
