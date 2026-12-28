# ClusterFuzzLite builds the Python Atheris fuzz target in tests/ in this image.
FROM gcr.io/oss-fuzz-base/base-builder-python:ubuntu-24-04@sha256:f0a6fbb1425d5b59cbcbb8ac3e0413e072d6a6a320bd81c5233fd2c79287aa8b
COPY . /src/homebrew-tap
WORKDIR /src/homebrew-tap
COPY .clusterfuzzlite/build.sh /src/
