FROM registry.fedoraproject.org/fedora:46@sha256:09a3da37d10254e3c01a2baed95ca68922072aa14d2ba895f03e575494bac812

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
