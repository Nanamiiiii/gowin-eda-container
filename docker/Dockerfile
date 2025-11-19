FROM ubuntu:22.04
RUN apt update && apt install -y \
    build-essential \
    libglib2.0-0 \
    libfontconfig1 \
    libfreetype6 \
    libx11-6 \
    libxext6 \
    libxrender1 \
    libice6 \
    libsm6 \
    libxcb1 \
    libgl1 \
    libusb-1.0-0 \
    libftdi1-2 \
    libxtst6 \
    libnss3 \
    libxkbcommon0 \
    libasound2 \
    libxcb-xinerama0 \
    libxcb-icccm4 \
    libxcb-image0 \
    libxcb-keysyms1 \
    libxcb-render-util0 \
    libxkbcommon-x11-0 \
    libxcb-randr0 \
    libxcb-shape0 \
    libxcb-sync1 \
    libxcb-xfixes0 \
    libxcb-shm0 \
    libgl1-mesa-glx \
    libegl1-mesa \
    wget \
    fonts-ibm-plex

WORKDIR /gowin-eda
RUN wget https://cdn.gowinsemi.com.cn/Gowin_V1.9.12_linux.tar.gz
RUN tar xzf ./Gowin_V1.9.12_linux.tar.gz --no-same-owner
RUN rm ./Gowin_V1.9.12_linux.tar.gz
RUN chmod 666 /gowin-eda/IDE/bin/gwlicense.ini
COPY ./launch_ide /usr/local/bin/
