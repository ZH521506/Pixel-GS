@echo off
echo ================================================
echo Pixel-GS bicycle FULL training
echo ================================================
call E:\BaiduNetdiskDownload\anaconda3\Scripts\activate.bat 3dgs
cd /d E:\Zhuanyeke\SLAM\SLAM-qimo\Pixel-GS
python train.py -s 360_v2/bicycle -m output/bicycle --eval -r 4 --data_device cpu
echo ================================================
echo bicycle training DONE
echo ================================================
pause
