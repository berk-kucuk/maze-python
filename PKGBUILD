# Maintainer: Berk Küçük <dev.berkkucukk@gmail.com>
#
# maze-python — the shared Python runtime of the Maze desktop apps.
#
# One virtual environment, /opt/maze/venv. maze-guard, maze-cloak, haze,
# hazedrop, qlam and sentinai depend on this package and run as
# `/opt/maze/venv/bin/python3 <their code>` — none of them creates a venv of
# its own any more. Before this, each shipped a private venv with its own copy
# of Qt (three copies of PyQt6-Qt6 on one machine, ~970 MB), which pacman
# never tracked and a Python major upgrade silently broke.
#
# WHERE THE LIBRARIES COME FROM (1.1.0). The venv is created with
# --system-site-packages, and every library that Arch packages is a plain
# pacman dependency below: python-pyqt6 uses the Qt6 the desktop already has,
# python-numpy, python-cryptography, ... come from an Arch mirror on the user's
# machine. Only the handful of libraries with no Arch package (see the pip-only
# block of requirements.txt) are pip-installed INTO the venv, with --no-deps,
# their own dependencies being Arch packages too. That is what keeps this
# package small: 1.0.0 shipped the whole resolved tree as wheels — 462 MB
# unpacked, 141 MB to download from the Maze repo — of which 250 MB was pip's
# PyQt6 wheel carrying a second, private Qt6 runtime (libicudata, libavcodec,
# Quick3D, Designer, Pdf...) next to the system one. Now it is a few MB.
#
# Every file of the venv belongs to this package, so pacman -Qkk sees it,
# pacman -R removes it, and an upgrade replaces it atomically.
#
# Python is pinned to one minor version: the venv's lib/python3.X path and the
# pip-only .so files are built for it, so when Arch moves to the next Python
# this package has to be rebuilt first — pacman refuses the partial upgrade
# instead of leaving six broken apps behind, which is exactly the behaviour
# every python-* package has.

pkgname=maze-python
pkgver=1.1.0
pkgrel=3
pkgdesc="Shared Python virtual environment for the Maze Linux desktop apps (/opt/maze/venv)"
arch=('x86_64' 'aarch64')
url="https://mazelinux.berkkucukk.com.tr"
license=('GPL-3.0-or-later')
depends=(
    'python>=3.14' 'python<3.15'
    'python-dbus'              # maze-guard: NetworkManager over D-Bus
    'dbus'

    # ── Qt (maze-guard, maze-cloak, haze, hazedrop, qlam, sentinai) ──
    'python-pyqt6'             # system Qt6, not pip's bundled copy
    'python-qasync'            # maze-guard, hazedrop
    'python-qtawesome'         # qlam

    # ── network / crypto (maze-guard, haze, hazedrop) ──
    'scapy'                    # maze-guard
    'python-httpx'             # maze-guard, google-genai
    'python-cryptography'      # maze-guard, haze, hazedrop
    'python-stem'              # haze, hazedrop
    'python-python-socks'      # haze, hazedrop
    'python-aiohttp'           # haze, hazedrop
    'python-argon2-cffi'       # hazedrop

    # ── media / misc (haze, hazedrop, qlam) ──
    'python-qrcode' 'python-pillow'   # haze, hazedrop
    'python-numpy'             # haze
    'python-click'             # hazedrop
    'python-rich'              # hazedrop
    'python-watchdog'          # qlam
    'python-cffi' 'portaudio'  # sounddevice (haze voice notes)

    # ── sentinai ──
    'python-dotenv'
    'python-beautifulsoup4'    # also googlesearch-python, social-analyzer
    'python-requests'          # google-genai, googlesearch-python, social-analyzer
    # google-genai
    'python-anyio' 'python-google-auth' 'python-pydantic' 'python-tenacity'
    'python-websockets' 'python-typing_extensions' 'python-distro' 'python-sniffio'
    # selenium
    'python-certifi' 'python-trio' 'python-trio-websocket' 'python-urllib3'
    'python-pysocks' 'python-websocket-client'
    # social-analyzer
    'python-langdetect' 'python-lxml' 'python-termcolor' 'python-tld'
)
makedepends=('python-pip'
             'python-setuptools')   # builds pyClamd from its sdist, offline (see package())
# The pip-only .so files are prebuilt wheels, not something makepkg compiled —
# stripping them just floods the log and the -debug split is meaningless.
options=('!strip' '!debug')
# The pip-only libraries are fetched by makepkg, each as ONE exact file
# checked against its sha256 (the digests PyPI publishes for these versions),
# and pip installs them from $srcdir with no index at all. pip used to resolve
# requirements.txt against PyPI inside package(): versions were pinned, the
# files were not checked, and whatever PyPI — or anything between it and the
# build host — served went straight into a signed package that six apps run.
# Bump a version by updating the URL, the noextract entry and the sum together.
_pypi=https://files.pythonhosted.org/packages
source=('requirements.txt' 'maze-python'
        "$_pypi/72/1f/62eef605172bddc1017508469a12f75bc7c4194ece35c734f822795f53b1/sounddevice-0.5.6-py3-none-any.whl"
        "$_pypi/13/73/97a0518b59f1b6aefa2ac851566038d2c9128f8a5503bcf4cd0adf8b0072/pyClamd-0.4.0.tar.gz"
        "$_pypi/84/5b/87913fe392ba7b6402577259289ed3740c577956554a674b191a2971d33e/google_genai-2.24.0-py3-none-any.whl"
        "$_pypi/60/a6/c1fe6a46a7ac2d3b08acfe88ce3d2b12cd8351c697ee4b300bfa350b7c9a/googlesearch_python-1.3.0-py3-none-any.whl"
        "$_pypi/7c/ce/fbd8987bffad130556307abad83adb524797703347e818ad1c19167d5bae/selenium-4.49.0-py3-none-any.whl"
        "$_pypi/a8/91/04fdadbda3ab7d9abcd4efc20bcc412e5d754d799fe75f5fae0694e1fde6/social_analyzer-0.45-py3-none-any.whl"
        "$_pypi/27/99/344375b0ae900d627b02d232728dbac525e462322cdc1b1026f31f6394b7/galeodes-0.7-py3-none-any.whl")
# pip installs these files as they are; makepkg must not unpack them.
noextract=(sounddevice-0.5.6-py3-none-any.whl pyClamd-0.4.0.tar.gz
           google_genai-2.24.0-py3-none-any.whl googlesearch_python-1.3.0-py3-none-any.whl
           selenium-4.49.0-py3-none-any.whl social_analyzer-0.45-py3-none-any.whl
           galeodes-0.7-py3-none-any.whl)
sha256sums=('a0f168cc4f9c359ab0f0f1b7bf57b7d2ddf8970117318e865a219967ee1ecd89'
            'ae468f3051050cb7779360de7a7fde138673a30314525a566d37b6c7f638513a'
            'de099612311ad81e55d31ccbd83f43ea6bf4d87b48f9b6ea55a1fbcde0eee4e0'
            'ddd588577e5db123760b6ddaac46b5c4b1d9044a00b5d9422de59f83a55c20fe'
            '59e5f2d88bc2d6ed04aa1aa14cb5629090cfe9458401745e620b24d1fe9893d7'
            '808c4dd390dc4c6a1cfba2f5151f5ef16dceb0a200d9770b388dcd39162b4e19'
            '0d1de9ec6977aa2d5f766d923d5076fdffa91681a8d4ffc9e3381a36839a20f2'
            '3f47114ceb1e5c4adeddf4dff67c50e9a96dbd379b403caad2608e6b24ff7a7b'
            '0b8a57841f39c1c7eb20e4f42c4fa27b149804a7a55682dca4abc5fc9f5290f6')

_venv="/opt/maze/venv"

package() {
    # Build the venv at its final absolute path so nothing inside it ever
    # carries a build-time prefix (pyvenv.cfg, the bin/ shebangs, RECORD).
    #
    # --system-site-packages: the Arch python-* packages in depends= are what
    # the apps import; the venv only adds the pip-only layer on top.
    # --without-pip: a private pip is ~5 MB of package for nothing — the
    # system pip can operate on this venv with `pip --python`, which is how
    # the pip-only libraries are installed right here.
    install -dm755 "$pkgdir$_venv"
    python -m venv --system-site-packages --without-pip "$pkgdir$_venv"

    # Only the pip-only block of requirements.txt is uncommented; --no-deps
    # because every dependency of those libraries is an Arch package listed in
    # depends= (pip would otherwise download its own copies of them).
    # --no-index + --find-links: only the files makepkg fetched and checked
    # above, never PyPI. --no-build-isolation: pyClamd has no wheel, and an
    # isolated build would download setuptools from PyPI, unchecked, to build
    # it; the system python-setuptools (makedepends) is used instead.
    pip --python "$pkgdir$_venv/bin/python3" install --quiet \
        --no-deps --no-warn-script-location \
        --require-virtualenv \
        --no-index --find-links "$srcdir" --no-build-isolation \
        -r "$srcdir/requirements.txt"

    # The interpreter is the system one; everything the fakeroot prefix
    # leaked into has to point at the real path.
    find "$pkgdir$_venv/bin" -type f -exec sed -i "s|$pkgdir||g" {} +
    sed -i "s|$pkgdir||g" "$pkgdir$_venv/pyvenv.cfg"
    find "$pkgdir$_venv" -name 'RECORD' -exec sed -i "s|$pkgdir||g" {} +

    # selenium's universal wheel carries its Rust helper (selenium-manager) for
    # every platform — 15 MB of binaries for systems this package can never
    # run on. Keep only this architecture's Linux build (and drop the rest
    # from RECORD so pacman -Qkk and pip stay consistent).
    local _venv_site _other
    case "$CARCH" in
        aarch64) _other=linux-x86_64 ;;
        *)       _other=linux-arm64 ;;
    esac
    _venv_site="$(find "$pkgdir$_venv/lib" -maxdepth 2 -type d -name site-packages | head -1)"
    if [[ -d "$_venv_site/selenium/webdriver/common" ]]; then
        for _plat in macos windows "$_other"; do
            rm -rf "$_venv_site/selenium/webdriver/common/$_plat"
            sed -i "\|^selenium/webdriver/common/$_plat/|d" "$_venv_site"/selenium-*.dist-info/RECORD
        done
    fi

    # Byte-code caches are per-machine noise: they carry absolute paths and
    # timestamps, pacman would have to track thousands of them, and Python
    # rebuilds them on first import anyway.
    find "$pkgdir$_venv" -type d -name __pycache__ -prune -exec rm -rf {} +
    # Python's Unicode easter-egg symlink (𝜋thon): bsdtar cannot encode the name.
    find "$pkgdir$_venv/bin" -name '*𝜋*' -delete

    # A convenience entry point for scripts and for people poking at the env.
    install -Dm755 "$srcdir/maze-python" "$pkgdir/usr/bin/maze-python"
    install -Dm644 "$srcdir/requirements.txt" "$pkgdir/opt/maze/requirements.txt"
}
