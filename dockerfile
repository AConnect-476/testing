# Use a base Ubuntu image
FROM ubuntu:latest

# Set environment variables for VNC
ENV VNC_PASSWORD=your_vnc_password
ENV VNC_RESOLUTION=1280x800
ENV VNC_DEPTH=24

# Update packages and install necessary software
RUN apt-get update && apt-get install -y \
    xfce4 \
    xfce4-goodies \
    tightvncserver \
    xterm \
    sudo \
    --no-install-recommends && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set up VNC server
RUN echo "$VNC_PASSWORD" | vncpasswd -f > /root/.vnc/passwd && \
    chmod 600 /root/.vnc/passwd

# Create a script to start VNC server
COPY start_vnc.sh /usr/local/bin/start_vnc.sh
RUN chmod +x /usr/local/bin/start_vnc.sh

# Expose VNC port
EXPOSE 5901

# Command to run when the container starts
CMD ["/usr/local/bin/start_vnc.sh"]
