#!/usr/bin/env bash
mkdir data
docker build . --tag=mpd-build && docker run -it --rm -v "./data:/data" -e MPD_COMMIT=v0.25.2 mpd-build:latest
