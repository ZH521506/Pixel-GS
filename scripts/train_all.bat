@echo off
REM ================================================
REM Pixel-GS Improvement — Training Scripts
REM ================================================
call E:\BaiduNetdiskDownload\anaconda3\Scripts\activate.bat pixelgs
cd /d E:\Zhuanyeke\SLAM\SLAM-qimo\Pixel-GS

echo ================================================
echo Available experiments:
echo 1) bicycle baseline
echo 2) bicycle v4 (ours, best)
echo 3) bicycle v4_gate (ablation)
echo 4) bicycle v4_gd (ablation)
echo 5) garden baseline
echo 6) garden v4 (ours)
echo ================================================
set /p choice="Enter number (1-6): "

if "%choice%"=="1" python train.py -s 360_v2/bicycle -m output/bicycle --eval -r 4 --data_device cpu --iterations 7000
if "%choice%"=="2" python train.py -s 360_v2/bicycle -m output/bicycle_v4 --eval -r 4 --data_device cpu --iterations 7000
if "%choice%"=="3" python train.py -s 360_v2/bicycle -m output/bicycle_v4_gate --eval -r 4 --data_device cpu --iterations 7000
if "%choice%"=="4" python train.py -s 360_v2/bicycle -m output/bicycle_v4_gd --eval -r 4 --data_device cpu --iterations 7000
if "%choice%"=="5" python train.py -s 360_v2/garden -m output/garden --eval -r 4 --data_device cpu --iterations 7000 --densify_until_iter 6000
if "%choice%"=="6" python train.py -s 360_v2/garden -m output/garden_v4 --eval -r 4 --data_device cpu --iterations 7000

echo ================================================
echo Training DONE
echo ================================================
pause
