FROM registry.fedoraproject.org/fedora:45@sha256:22ef789684a1f43ee802769d541d98ba68dddea25bef429d80468cf87fa798d2

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
