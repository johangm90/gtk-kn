# Use the latest Fedora image
FROM fedora:41

# Set environment variables
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk
ENV PATH=$JAVA_HOME/bin:$PATH
ENV GTK_KN_SKIP_FORMAT=true
ENV ORG_GRADLE_PROJECT_org.gtkkn.samples.disable=true

# Install necessary packages
RUN dnf update -y && \
    dnf install -y \
    gcc \
    gcc-c++ \
    make \
    meson \
    ninja-build \
    pkg-config \
    gtk4-devel \
    libadwaita-devel \
    glib2-devel \
    java-17-openjdk-devel.x86_64 \
    git \
    curl \
    unzip && \
    dnf clean all

# Create a working directory
WORKDIR /app

# Copy your project into the container
COPY . /app

# Run the build process
CMD ["bash", "-c", "./gradlew run && ./gradlew assemble"]
