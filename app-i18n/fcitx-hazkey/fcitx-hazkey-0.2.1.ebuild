# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic xdg-utils

BUNDLED_MODULES=(
	"hazkey-server/azooKey_dictionary_storage:e9796e052793c0d4ac304a27f9db4b7beb7cd43c:azooKey/azooKey_dictionary_storage"
	"hazkey-server/azooKey_emoji_dictionary_storage:08f82252fb90ef8f0949a7e3c554e9e1787ce121:azooKey/azooKey_emoji_dictionary_storage"
	"hazkey-server/llama.cpp:10295c26a2a18c3c48863b179c5e6bf34a4057d1:7ka-Hiira/llama.cpp"
)

DESCRIPTION="Japanese input method for fcitx5, powered by azooKey engine"
HOMEPAGE="https://github.com/7ka-Hiira/hazkey"
SRC_URI="
	https://github.com/7ka-Hiira/hazkey/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
"
S="${WORKDIR}/${P/fcitx-/}"

for _m in "${BUNDLED_MODULES[@]}"; do
	_rest=${_m#*:}
	_commit=${_rest%%:*}
	_repo=${_rest#*:}
	SRC_URI+=" https://github.com/${_repo}/archive/${_commit}.tar.gz"
	SRC_URI+=" -> ${_repo##*/}-${_commit}.tar.gz"
done
unset _m _rest _commit _repo

LICENSE="MIT"
SLOT="5"
KEYWORDS="~amd64"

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

# hazkey-server is produced by SwiftPM, which does not honour CFLAGS/LDFLAGS
QA_FLAGS_IGNORED="usr/lib.*/hazkey/hazkey-server"

src_prepare() {
	local m rest path commit repo src

	for m in "${BUNDLED_MODULES[@]}"; do
		path=${m%%:*}
		rest=${m#*:}
		commit=${rest%%:*}
		repo=${rest#*:}
		src="${WORKDIR}/${repo##*/}-${commit}"

		[[ -d ${src} ]] || die "submodule source ${src} is missing"
		rm -rf "${S}/${path}" || die
		mkdir -p "${S}/${path%/*}" || die
		mv "${src}" "${S}/${path}" || die
	done

	local mycmakeargs=(
		-DHAZKEY_SERVER_ENABLE_ZENZAI=ON
		-DHAZKEY_SERVER_INSTALL_DICTIONARY=ON
		-DHAZKEY_SERVER_STATIC_SWIFT_STDLIB=ON
	)

	cmake_src_prepare
}

src_configure() {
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

