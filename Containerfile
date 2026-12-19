FROM registry.fedoraproject.org/fedora:46@sha256:1dc3f829314b62e8835ef55cf41510a069857b85ed804fcc115dd517f4fb2159

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
