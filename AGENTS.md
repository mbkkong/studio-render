# studio-render

The GPU render image for Blender films: `Dockerfile` (RunPod's base image plus Blender in `/opt/blender`) and the workflow that publishes it to `ghcr.io/mbkkong/studio-render` (`.github/workflows/publish-image.yml`). This repository is public: nothing private goes in it, in the image or in its notes.

## Rules

- **Publish only through the workflow.** It pushes with the repository's `GITHUB_TOKEN`, which is what keeps the package linked to this repository and public; a push from a laptop would create a private package that is not linked.
- **One Blender version at a time:** `BLENDER_VERSION` and `BLENDER_SHA256` change together, from the release's `.sha256` file on download.blender.org; the build fails if the archive or the version check does not match.
- **Pin actions by commit SHA** with the release in a comment, as the workflow does now.
- After a change, check the run (`gh run list`), then pull the new tag anonymously to prove it is public before a render depends on it.

## Code graph (graphify)

This folder may have a graphify graph in `graphify-out/` (built locally on each machine, never committed or synced).
If it is there, use the `graphify` skill: for where-is, what-calls and how-does-this-connect questions, start with
`graphify query "<question>"`, `graphify explain "<name>"` or `graphify affected "<name>"`, then open the files it
names. The graph is a map of the last build, not the source: confirm anything you act on in the files, and trust a
"may be STALE" warning. If it is missing, build it with `graphify update .` (code only, no API key); after changing
code here, run `graphify update .` again. Never run `graphify install`, `graphify <platform> install`, `extract` or
`label`, and never add a graphify MCP server.

## Layout

| Path | What is in it |
|------|---------------|
| `Dockerfile` | The image |
| `.github/workflows/publish-image.yml` | Build and push to GHCR on a change to the Dockerfile or the workflow, or by hand |
| `knowledge/` | What is known about this repository (`knowledge/memory/MEMORY.md` is the index) |
