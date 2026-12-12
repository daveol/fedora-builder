FROM registry.fedoraproject.org/fedora:45@sha256:880882b72a8a2cb0ea385a00e5082b19b3310777157c335e3817c31ac9ae76e3

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
