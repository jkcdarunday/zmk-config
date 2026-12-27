#!/bin/bash
output_dir=build
if [[ ${ZMK_WIRELESS:-0} == 1 ]]; then
  output_dir=build-wireless
fi

docker build --no-cache --tag zmk --file Dockerfile . || {
  build_status=$?
  printf 'Docker image build failed (exit %s).\n' "$build_status" >&2
  exit "$build_status"
}

mkdir -p -- "$output_dir" || exit $?
docker run --rm -it --name zmk -e ZMK_WIRELESS \
  -v "./$output_dir:/app/output" \
  -v ./config:/app/config:ro \
  -v ./build.yaml:/app/build.yaml:ro \
  zmk
