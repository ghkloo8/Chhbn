# Image de base Ubuntu 22.04
FROM ubuntu:22.04

# Exposer le port de NoVNC
EXPOSE 80

# Définir la résolution d'écran
ENV RESOLUTION=1920x1080
ENV DEBIAN_FRONTEND=noninteractive

# Installer les paquets nécessaires
RUN apt-get update && apt-get install -y --no-install-recommends \
    qemu-kvm \
    libvirt-daemon-system \
    libvirt-clients \
    bridge-utils \
    virt-manager \
    firefox \
    openbox \
    x11-xserver-utils \
    dbus-x11 \
    supervisor \
    wget \
    python3 \
    python3-pip \
    novnc \
    websockify \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Configurer Openbox comme gestionnaire de fenêtres par défaut
RUN mkdir -p /root/.config/openbox \
    && echo "openbox-session &" > /root/.xinitrc
