ARG BASE_IMAGE
FROM ${BASE_IMAGE:-quay.io/ceph/ceph:latest}

COPY patches/rbd-target-api.patch /tmp/fix-rbd.patch

RUN dnf install -y patch nftables iproute \
    && patch -p0 --fuzz=2 /usr/bin/rbd-target-api < /tmp/fix-rbd.patch \
    && rm -f /tmp/fix-rbd.patch \
    && chmod +x /usr/bin/rbd-target-api \
    && dnf clean all

