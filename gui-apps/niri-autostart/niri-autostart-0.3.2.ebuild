# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.94.0"

CRATES="
	ahash@0.8.12
	allocator-api2@0.2.21
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	base64@0.21.7
	cfg-if@1.0.4
	chumsky@0.9.3
	clap@4.6.1
	clap_builder@4.6.0
	clap_derive@4.6.1
	clap_lex@1.1.0
	colorchoice@1.0.5
	hashbrown@0.14.5
	heck@0.4.1
	heck@0.5.0
	is_terminal_polyfill@1.70.2
	itoa@1.0.18
	knuffel-derive@3.2.0
	knuffel@3.2.0
	libc@0.2.189
	memchr@2.8.0
	miette-derive@5.10.0
	miette@5.10.0
	niri-ipc@26.4.0
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	proc-macro-error-attr@1.0.4
	proc-macro-error@1.0.4
	proc-macro2@1.0.106
	quote@1.0.45
	serde@1.0.228
	serde_core@1.0.228
	serde_derive@1.0.228
	serde_json@1.0.149
	strsim@0.11.1
	syn@1.0.109
	syn@2.0.117
	thiserror-impl@1.0.69
	thiserror-impl@2.0.18
	thiserror@1.0.69
	thiserror@2.0.18
	unicode-ident@1.0.24
	unicode-segmentation@1.13.2
	unicode-width@0.1.14
	utf8parse@0.2.2
	version_check@0.9.5
	windows-link@0.2.1
	windows-sys@0.61.2
	zerocopy-derive@0.8.48
	zerocopy@0.8.48
	zmij@1.0.21
"

inherit cargo

DESCRIPTION="Declarative autostart and layout restoration for the niri Wayland compositor"
HOMEPAGE="https://github.com/partanskiy/niri-autostart"
SRC_URI="https://github.com/partanskiy/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}"

LICENSE="GPL-3+"
# Dependent crate licenses
LICENSE+=" Apache-2.0 BSD-2 MIT Unicode-3.0 Unlicense"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND=">=gui-wm/niri-26.04"

QA_FLAGS_IGNORED="usr/bin/${PN}"

DOCS=( README.md )

src_install() {
	cargo_src_install
	einstalldocs

	docompress -x /usr/share/doc/${PF}
	docinto examples
	dodoc examples/autostart.kdl
}

pkg_postinst() {
	elog "Place your configuration at:"
	elog "  \${XDG_CONFIG_HOME:-\${HOME}/.config}/${PN}/config.kdl"
	elog
	elog "An example configuration is installed at:"
	elog "  /usr/share/doc/${PF}/examples/autostart.kdl"
	elog
	elog "Launch it from your niri config with:"
	elog "  spawn-at-startup \"${PN}\""
}
