FROM ubuntu:latest
# Configuring a volume
VOLUME ["/data"]
WORKDIR /app
CMD ["bash"]