# studio-render

A container image for rendering Blender films on rented GPUs (RunPod). It is RunPod's base image with Blender and the libraries Blender's GPU renderer needs already installed, so a pod can start rendering a minute or two after it boots.

```
ghcr.io/mbkkong/studio-render:blender-5.3.0
ghcr.io/mbkkong/studio-render:latest
```

- Blender lives in `/opt/blender` (`/opt/blender/blender -b scene.blend ...`).
- SSH comes from RunPod's base image: set the pod's `PUBLIC_KEY` environment variable.
- Built and pushed by GitHub Actions (`.github/workflows/publish-image.yml`) on every change to the `Dockerfile`, or by hand from the Actions tab. To move to a new Blender release, change `BLENDER_VERSION` and `BLENDER_SHA256` in the `Dockerfile` together.

Blender is free software under the GNU GPL (https://www.blender.org/about/license/); this image only installs the official release, checked against its published SHA-256.
