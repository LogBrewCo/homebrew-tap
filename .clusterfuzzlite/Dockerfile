# ClusterFuzzLite builds the Python Atheris fuzz target in tests/ in this image.
FROM gcr.io/oss-fuzz-base/base-builder-python:ubuntu-24-04@sha256:0a8320abad554f96ef9101c8bb4d084c64ce65102309a873567ce19a4bc2675f
COPY . /src/homebrew-tap
WORKDIR /src/homebrew-tap
COPY .clusterfuzzlite/build.sh /src/
