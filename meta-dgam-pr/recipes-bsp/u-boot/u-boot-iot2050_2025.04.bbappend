# ftp.denx.de is unreachable from our runner. Same change upstream meta-iot2050 made in 4b72d1e (for v2026.07).
# Pinned to 2025.04 on purpose: after a meta-iot2050 bump this fails loudly (dangling bbappend) -> delete this file.
# shortcut: GitLab archives are not guaranteed byte-stable; mirror the tarball internally if the checksum ever breaks.
# Archive unpacks to u-boot-v2025.04/. The secureboot tar --delete in u-boot-iot2050.inc still assumes u-boot-${PV}/ (only used with SB_USE_LOCAL_KEY=1, not enabled here).
SRC_URI:remove = "https://ftp.denx.de/pub/u-boot/u-boot-${PV}.tar.bz2"
SRC_URI:prepend = "https://git.u-boot-project.org/u-boot/u-boot/-/archive/v${PV}/u-boot-v${PV}.tar.bz2 "
SRC_URI[sha256sum] = "d6088a4cecc6b3cac34b3593b96455594a7f1942ec6b6ed45a03504ad2ae96b4"
S = "${WORKDIR}/u-boot-v${PV}"
