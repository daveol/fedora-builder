FROM registry.fedoraproject.org/fedora:45@sha256:bf8b6c0544f23a3d17843aad2a5d9d9b5f5be9ace103ff3988adcb90e76d9e9a

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf install -y 'patch' 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'make' 'gcc' 'g++' 'flex' 'bison'
