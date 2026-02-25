# Dockerfile
FROM debian:12-slim

# Installiere NFS-Ganesha
RUN apt-get update && \
    apt-get install -y nfs-ganesha nfs-ganesha-vfs && \
    rm -rf /var/lib/apt/lists/*

# ConfigPath setzen und im Vordergrund starten
CMD ["ganesha.nfsd", "-F", "-f", "/etc/ganesha/ganesha.conf"]
