FROM registry.fedoraproject.org/fedora:45

RUN --mount=type=cache,rw,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf install -y 'autoconf' 'cmake' 'make' 'gcc' 'g++' 
