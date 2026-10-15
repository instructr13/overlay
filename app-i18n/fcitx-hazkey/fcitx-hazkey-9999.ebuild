# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic git-r3 xdg-utils

DESCRIPTION="Japanese input method for fcitx5, powered by azooKey engine"
HOMEPAGE="https://github.com/7ka-Hiira/hazkey"

EGIT_REPO_URI="https://github.com/7ka-Hiira/hazkey.git"

LICENSE="MIT"
SLOT="5"

# SwiftPM won't work without disabling network-sandbox
RESTRICT="network-sandbox test"

DEPEND="
	app-i18n/fcitx:5
	dev-libs/protobuf:=
	dev-qt/qtbase:6[gui,network,widgets]
	media-libs/vulkan-loader
"
RDEPEND="${DEPEND}"
BDEPEND="
	>=dev-lang/swift-6.1
	dev-qt/qttools:6[linguist]
	dev-util/vulkan-headers
	media-libs/shaderc
	sys-devel/gettext
	virtual/pkgconfig
"

PATCHES=(
	"${FILESDIR}/${PN}-settings-std.patch"
	"${FILESDIR}/${PN}-musl-sock-stream.patch"
)

src_configure() {
	local mycmakeargs=(
		-DHAZKEY_SERVER_ENABLE_ZENZAI=ON
		-DHAZKEY_SERVER_INSTALL_DICTIONARY=ON
		-DHAZKEY_SERVER_STATIC_SWIFT_STDLIB=ON
	)

	append-cppflags -DNDEBUG

	cmake_src_configure
}

pkg_postinst() {
	xdg_icon_cache_update
	xdg_desktop_database_update
}

pkg_postrm() {
	xdg_icon_cache_update
	xdg_desktop_database_update
}


