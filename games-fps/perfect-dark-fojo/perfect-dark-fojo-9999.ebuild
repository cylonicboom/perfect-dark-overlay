# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Perfect Dark: Friends of Joanna. Experimental fork of Perfect Dark with a 4-player co/counter-operative mode. (requires original ROM)"
HOMEPAGE="https://github.com/cylonicboom/pd-friends-of-joanna"
EGIT_REPO_URI="https://github.com/cylonicboom/pd-friends-of-joanna.git"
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
        amd64) newexe "${BUILD_DIR}/"pd.x86_64  perfect-dark-fojo;;
        arm64) newexe "${BUILD_DIR}}/"pd.arm64  perfect-dark-fojo;;
        *)     die "Unsupported architecture: ${ARCH}" ;;
    esac

    make_desktop_entry "/usr/bin/perfect-dark-fojo" "Perfect Dark - Friends of Joanna"
}

pkg_postinst() {
    elog "You must provide your own Perfect Dark ROM (see README.md for details)."
    elog "Place your ROM in ~/.local/share/perfectdark-friends-of-joanna as pd.ntsc-final.z64."
    elog "See https://github.com/cylonicboom/pd-friends-of-joanna for more info."
}
