FROM registry.fedoraproject.org/fedora:46@sha256:87603fbfc856974d9ba5a6670e9eb9232c8f6b92513f2fd8b2b74acf937f4d8a

RUN --mount=type=cache,id=dnf-fedora-45,target=/var/cache/libdnf5 \
     dnf builddep -y kernel && \
     dnf install -y 'autoconf' 'automake' 'makeinfo' 'help2man' 'gperf' 'cmake' 'meson'
