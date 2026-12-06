FROM registry.fedoraproject.org/fedora:46@sha256:27b8bd35f7533b8bc73e111cc22051b53de64d3bb52db5e39612a71110f306b2

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
