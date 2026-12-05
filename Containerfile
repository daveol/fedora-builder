FROM registry.fedoraproject.org/fedora:45@sha256:9a25fbd290b867469a9da1ba235b81a41fdde57e007532efb25c34ccde0442ed

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf install -y 'patch' 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'make' 'gcc' 'g++' 'flex' 'bison'
