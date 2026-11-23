# A GPU render image for Blender films: RunPod's base image (SSH set up from the PUBLIC_KEY variable) with Blender
# and the libraries its GPU renderer needs already installed, so a pod is ready to render a minute or two after it
# starts instead of spending 5 to 10 minutes on apt and a 350 MB download. Published to
# ghcr.io/mbkkong/studio-render by .github/workflows/publish-image.yml. Nothing private goes in this image.
#
# To move to another Blender release, change BLENDER_VERSION and BLENDER_SHA256 (from the release's .sha256 file on
# download.blender.org) together; the workflow tags the image blender-<version>.
FROM runpod/base:1.0.2-ubuntu2404

ARG BLENDER_VERSION=5.3.0
ARG BLENDER_SHA256=dacb8264197a3f7fda6001285a5a506fc97ee943881261c2c3bd63c882f22e05

RUN set -eux; \
    export DEBIAN_FRONTEND=noninteractive; \
    apt-get update -qq; \
    apt-get install -y -qq --no-install-recommends libxi6 libxkbcommon0 libxkbcommon-x11-0 libsm6 libice6 libxrender1 \
        libxxf86vm1 libxfixes3 libgl1 libegl1 libvulkan1 libglu1-mesa xz-utils curl openssh-client ca-certificates; \
    rm -rf /var/lib/apt/lists/*; \
    series="${BLENDER_VERSION%.*}"; \
    curl -fsSL -o /tmp/b.tar.xz "https://download.blender.org/release/Blender${series}/blender-${BLENDER_VERSION}-linux-x64.tar.xz"; \
    echo "${BLENDER_SHA256}  /tmp/b.tar.xz" | sha256sum -c -; \
    mkdir -p /opt; \
    tar -xJf /tmp/b.tar.xz -C /opt; \
    mv "/opt/blender-${BLENDER_VERSION}-linux-x64" /opt/blender; \
    rm /tmp/b.tar.xz; \
    /opt/blender/blender --version | head -1 | grep -qx "Blender ${BLENDER_VERSION}"

ENV NVIDIA_DRIVER_CAPABILITIES=all
LABEL org.opencontainers.image.source="https://github.com/mbkkong/studio-render" \
      org.opencontainers.image.description="Blender on RunPod's base image, for GPU film renders" \
      org.opencontainers.image.licenses="GPL-3.0-or-later"
