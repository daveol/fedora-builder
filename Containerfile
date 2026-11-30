FROM registry.fedoraproject.org/fedora:45@sha256:79a29f94101a104e1710b8b512df2b31121d9b2fa3963f925e0a939fd9154800

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf install -y 'patch' 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'make' 'gcc' 'g++' 
