# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Perfect Dark port - a modern platform port of the N64 game (requires original ROM)"
HOMEPAGE="https://github.com/fgsfdsfgs/perfect_dark"
EGIT_REPO_URI="https://github.com/fgsfdsfgs/perfect_dark.git"
S="${WORKDIR}/${P}"

PROPERTIES="live"
LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

DEPEND="
    media-libs/libsdl2
    media-libs/libglvnd
    sys-libs/zlib
    dev-lang/python
    sys-devel/gcc
    dev-build/cmake
"
RDEPEND="${DEPEND}"
inherit git-r3 cmake desktop

src_install() {
    exeinto /usr/bin
    case "${ARCH}" in
        amd64) newexe "${BUILD_DIR}/"pd.x86_64  perfect-dark;;
        arm64) newexe "${BUILD_DIR}}/"pd.arm64  perfect-dark;;
        x86)   newexe "${BUILD_DIR}}/"pd.i686   perfect-dark;;
        *)     die "Unsupported architecture: ${ARCH}" ;;
    esac

    make_desktop_entry "/usr/bin/perfect-dark" "Perfect Dark"
}

pkg_postinst() {
    elog "You must provide your own Perfect Dark ROM (see README.md for details)."
    elog "Place your ROM in ~/.local/share/perfectdark/data as pd.ntsc-final.z64 or as appropriate."
    elog "See https://github.com/fgsfdsfgs/perfect_dark for more info."
}
