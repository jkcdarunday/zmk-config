#!/bin/bash
docker build --no-cache --tag zmk --file Dockerfile . || {
  build_status=$?
  printf 'Docker image build failed (exit %s).\n' "$build_status" >&2
  exit "$build_status"
}

docker run --rm -it --name zmk \
  -v ./build:/app/output \
  -v ./config:/app/config:ro \
  -v ./build.yaml:/app/build.yaml:ro \
  zmk
