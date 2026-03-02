ARG BASE_IMAGE="ubuntu:24.04"
FROM ${BASE_IMAGE} AS base
LABEL org.opencontainers.image.source="https://github.com/BrokenSource/Containers"
LABEL org.opencontainers.image.url="https://github.com/orgs/BrokenSource/packages"
LABEL org.opencontainers.image.authors="Tremeschin"
ENV DEBIAN_FRONTEND="noninteractive"

# Enable caching in APT - Save the Bytes, Save the World!
RUN rm /etc/apt/apt.conf.d/docker-clean
RUN echo 'Binary::apt::APT::Keep-Downloaded-Packages "true";' \
    > /etc/apt/apt.conf.d/keep-cache

# Fixme: Can we avoid parroting '--mount' everywhere?
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt update

WORKDIR "/app"