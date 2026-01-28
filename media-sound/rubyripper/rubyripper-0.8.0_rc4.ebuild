# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
EAPI=8

PV2=${PV/_}
S="${WORKDIR}/${P/_}"
DESCRIPTION="Fork of the original rubyripper from code.google.com/p/rubyripper + some bugs fixes"
HOMEPAGE="https://github.com/bleskodev/rubyripper"
SRC_URI="https://github.com/bleskodev/rubyripper/archive/refs/tags/v${PV2}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="gtk3"

DEPEND="media-sound/cdparanoia
	gtk3? ( dev-ruby/ruby-gtk3 )
	dev-ruby/rexml
"

RDEPEND="${DEPEND}"

src_configure() {
	econf $(use_enable gtk3 gui) \
		--enable-cli \
		--enable-lang-all
}

src_compile() {
		return
}

# src_install() {
        # You must *personally verify* that this trick doesn't install
        # anything outside of DESTDIR; do this by reading and
        # understanding the install part of the Makefiles.
        # This is the preferred way to install.
        # emake DESTDIR="${D}" install

        # When you hit a failure with emake, do not just use make. It is
        # better to fix the Makefiles to allow proper parallelization.
        # If you fail with that, use "emake -j1", it's still better than make.

        # For Makefiles that don't make proper use of DESTDIR, setting
        # prefix is often an alternative.  However if you do this, then
        # you also need to specify mandir and infodir, since they were
        # passed to ./configure as absolute paths (overriding the prefix
        # setting).
        #emake \
        #       prefix="${D}"/usr \
        #       mandir="${D}"/usr/share/man \
        #       infodir="${D}"/usr/share/info \
        #       libdir="${D}"/usr/$(get_libdir) \
        #       install
        # Again, verify the Makefiles!  We don't want anything falling
        # outside of ${D}.
# }

pkg_postinst() {
	optfeature "gnudb support" media-sound/cd-discid
	optfeature "translations support" dev-ruby/grub-gettext
	optfeature "flac support" media-libs/flac
	optfeature "ogg support" media-libs/libogg
	optfeature "mp3 support" media-sound/lame
	optfeature "acc support" media-libs/vo-aacenc
	optfeature "wav support" media-sound/wavpack
	optfeature "wav gain support" media-sound/wavegain
	optfeature "ogg gain support" media-sound/vorbisgain
	optfeature "mp3 gain support" media-sound/mp3gain
	optfeature "wav gain support" media-sound/wavegain
	optfeature "normalize support" media-sound/normalize
	optfeature "advanced toc analysis support" pp-cdr/cdrdao
}
