# Download base image ubuntu 24.04
FROM ubuntu:24.04

# LABEL about the custom image
LABEL maintainer="leinardi@gmail.com"
LABEL version="0.1"
LABEL description="This is a custom Docker Image for gtk-kn."

# Disable Prompt During Packages Installation
ARG DEBIAN_FRONTEND=noninteractive

COPY .ci/install-ubuntu-deps.sh .
RUN ./install-ubuntu-deps.sh
RUN rm ./install-ubuntu-deps.sh
