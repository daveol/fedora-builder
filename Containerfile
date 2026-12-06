FROM registry.fedoraproject.org/fedora:45@sha256:d43052516a129d5623a3d294272a4af345b33fa6668d28e59be16eefde1bed5c

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
