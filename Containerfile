FROM registry.fedoraproject.org/fedora:45@sha256:16145613663a5e031a1c63d18496399a5a3479833d306c039d8f8c337cae66e3

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
