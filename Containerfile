FROM registry.fedoraproject.org/fedora:45

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf install -y 'patch' 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'make' 'gcc' 'g++' 
