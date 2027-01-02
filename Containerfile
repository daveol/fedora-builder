FROM registry.fedoraproject.org/fedora:46@sha256:b3a8fa88d95bc49e1d8752411d5e2f62743fd2c07ae70478936b51b3a88a4f88

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
