# Custom Dockerfile for anais_sandbox with Frida 16.0.10 (masked)
FROM redroid/redroid:11.0.0-latest

# Install dependencies
RUN apt-get update && \
    apt-get install -y wget unzip && \
    rm -rf /var/lib/apt/lists/*

# Download and extract Frida server 16.0.10 for ARM64 (adjust if your arch is different)
RUN wget -O /tmp/frida-server.zip "https://github.com/frida/frida/releases/download/16.0.10/frida-server-16.0.10-android-arm64.xz" && \
    apt-get update && apt-get install -y xz-utils && \
    xz -d /tmp/frida-server.zip && \
    mv /tmp/frida-server-16.0.10-android-arm64 /studyBuddy && \
    chmod +x /studyBuddy && \
    rm -f /tmp/frida-server.zip

ENTRYPOINT ["/studyBuddy"]
CMD [
    "androidboot.redroid_width=720",
    "androidboot.redroid_height=1280",
    "androidboot.redroid_dpi=320",
    "androidboot.use_memfd=1",
    "androidboot.redroid_gpu_mode=guest",
    "ro.dalvik.vm.native.bridge=libndk_translation.so"
]
