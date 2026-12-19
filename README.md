# Automatic Bird Feeder
### By Evelyn Dominguez and Isaac Lewis

## Objective
The main goal of this project is to create an automatic bird feeder using the Zybo Z7 development board. The system will automatically dispense food and monitor activity at the feeder using a camera. The camera continuously records video and audio and saves the recordings to an SD card. The videos are stored in 15 second clips and the system can record for 38 to 48 minutes before the storage becomes full. A sensor will monitor the food level and automatically dispenses food when the level becomes low.  

## Background and Methodology
This project was inspired by a birdhouse at home. Some of the embedded systems concepts applied in this project include FPGA hardware design, GPIO, PWM, video processing, and audio processing. The expected outcome is a functional automated bird-feeding system that allows for wildlife observation with minimal human interaction. The system will be capable of recording and storing video and audio data on an SD card. 

## Block Diagram
<img width="785.5" height="468.5" alt="image" src="https://github.com/user-attachments/assets/8f0a3c44-ed13-49bf-a0ce-5e4b6e10a32e" />

## Hardware Block Design
<img width="1389" height="748" alt="image" src="https://github.com/user-attachments/assets/563267e1-07d4-40a8-9ab9-c938a71c1018" />

## Components Used
<img width="628.5" height="460" alt="image" src="https://github.com/user-attachments/assets/3d16fade-c18f-468f-b43a-0725ffda819b" />

## Pinout
<img width="644.5" height="268" alt="image" src="https://github.com/user-attachments/assets/a1c40f25-415e-4787-8455-d8549499b80d" />

<img width="640" height="331.5" alt="image" src="https://github.com/user-attachments/assets/14ad1deb-ab8b-467e-9a53-951c1ec38fd3" />

## 3D Print Design
<img width="215" height="204" alt="image" src="https://github.com/user-attachments/assets/08bbbd35-45b8-4962-a62b-1763f5f47697" />
<img width="277" height="235" alt="image" src="https://github.com/user-attachments/assets/6dd68a53-b71f-4b49-9b8e-fa5969185703" />

For the bird feeder a self-dispensing water bowl for dogs was used to as the feeding tray. We took out the internal workings and replaced it with two circular shaped plates. One plate goes on the motor and rotates to dispense food. 

## Video Demonstration
https://canva.link/hjkmbgb2yvon7p9 

## Results and Improvements
The feeder was able to successfully record and automatically dispense food. One improvement we would make is to use a more accurate sensor. Currently, the ultra-sonic sensor is able to detect low food levels, but it is not as accurate. Additionally, we would also like to integrate an object detection program with the camera to identify different bird species. 








