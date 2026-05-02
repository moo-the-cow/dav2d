FROM debian:bookworm-slim AS build

RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        meson \
        ninja-build \
        nasm \
        python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY . .

RUN meson setup build --buildtype=release --prefix=/usr \
    && ninja -C build \
    && DESTDIR=/out ninja -C build install

FROM debian:bookworm-slim

COPY --from=build /out /

ENTRYPOINT ["dav2d"]
