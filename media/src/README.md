# dotignore SVG Banner

This directory contains the source code for generating the SVG banner for the dotignore project.

```sh
# Write exact SVG to media/banner.svg
python media/src/generate_banner.py
```

## Optional

Add to CI if you want to ensure the SVG banner is up-to-date.

```sh
python media/src/generate_banner.py && git diff --exit-code media/banner.svg
```
