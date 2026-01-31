ARG BASE_IMAGE=retroarch-base:latest

FROM ${BASE_IMAGE}

USER builder
WORKDIR /home/builder

RUN git clone --depth 1 https://github.com/libretro/scummvm.git scummvm
RUN cd scummvm/backends/platform/libretro && \
    make -j$(nproc) && \
    mkdir -p /home/builder/out && \
    cp scummvm_libretro.so /home/builder/out/

RUN mkdir -p /home/builder/out/info && \
    wget -q -O /home/builder/out/info/scummvm_libretro.info \
    "https://raw.githubusercontent.com/libretro/libretro-super/blob/master/dist/info/scummvm_libretro.info" || \
    echo "Warning: Could not download info file"

WORKDIR /home/builder

ENTRYPOINT ["bash"]
