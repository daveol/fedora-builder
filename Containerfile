FROM registry.fedoraproject.org/fedora:46@sha256:950a7810b2867da41dec294aa7b48705adcfe8852212054070abb964f083ecc8

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf install -y 'patch' 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'make' 'gcc' 'g++' 
