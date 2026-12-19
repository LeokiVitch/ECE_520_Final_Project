# Automatic Bird Feeder
### By Evelyn Dominguez and Isaac Lewis

## Objective
The main goal of this project is to create an automatic bird feeder using the Zybo Z7 development board. The system will automatically dispense food and monitor activity at the feeder using a camera. The camera continuously records video and audio and saves the feed in an SD card. The videos are stored in 15 second clips and can record for 38 to 48 minutes before storage is full. A sensor will monitor the food level and automatically refill them when they become low.  

## Background and Methodology
Some of the embedded systems concepts that were applied in this project include FPGA hardware design, GPIO, PWM, video processing, and audio processing. The expected outcome is a functional automated bird-feeding system that allows for wildlife observation with minimal human interaction. The system will be capable of recording and storing video and audio data on an SD card. It will also be continuously monitoring and refilling the food when the levels become low.

## Block Diagram
<img width="1571" height="937" alt="image" src="https://github.com/user-attachments/assets/8f0a3c44-ed13-49bf-a0ce-5e4b6e10a32e" />

## Hardware Block Design
<img width="2778" height="1496" alt="image" src="https://github.com/user-attachments/assets/563267e1-07d4-40a8-9ab9-c938a71c1018" />

## Components Used
<img width="1257" height="920" alt="image" src="https://github.com/user-attachments/assets/3d16fade-c18f-468f-b43a-0725ffda819b" />

## Pinout
<img width="1289" height="536" alt="image" src="https://github.com/user-attachments/assets/a1c40f25-415e-4787-8455-d8549499b80d" />

<img width="1280" height="663" alt="image" src="https://github.com/user-attachments/assets/14ad1deb-ab8b-467e-9a53-951c1ec38fd3" />

## Video Demonstration
https://canva.link/hjkmbgb2yvon7p9 

## Results and Improvements
The feeder was able to successfully record and automatically dispense food. One improvement we would make is to use a more accurate sensor. Currently, the ultra-sonic sensor is able to detect low food levels, but it is not as accurate. Additionally, we would also like to integrate an object detection program with the camera to identify different bird species. 









