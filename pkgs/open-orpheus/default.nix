# Prebuilt Electron app; package the upstream .deb.
{
  lib,
  stdenv,
  sources,
  dpkg,
  makeWrapper,
  autoPatchelfHook,
  alsa-lib,
  at-spi2-atk,
  at-spi2-core,
  atk,
  cairo,
  cups,
  dbus,
  expat,
  glib,
  gtk3,
  libgbm,
  nspr,
  nss,
  pango,
  systemd,
  libx11,
  libxcb,
  libxcomposite,
  libxdamage,
  libxext,
  libxfixes,
  libxkbcommon,
  libxrandr,
  libxscrnsaver,
  libdrm,
  libxshmfence,
  libGL,
  libpulseaudio,
  libsecret,
}:

let
  # Loaded at runtime by Chromium, not listed in the ELF header.
  runtimeLibs = [
    libGL
    libpulseaudio
    libsecret
    libdrm
    libxshmfence
    libxscrnsaver
  ];
in

stdenv.mkDerivation (finalAttrs: {
  pname = "open-orpheus";
  inherit (sources) version;

  src = sources.src;

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = [
    (lib.getLib stdenv.cc.cc)
    alsa-lib
    at-spi2-atk
    at-spi2-core
    atk
    cairo
    cups
    dbus
    expat
    glib
    gtk3
    libgbm
    nspr
    nss
    pango
    systemd
    libx11
    libxcb
    libxcomposite
    libxdamage
    libxext
    libxfixes
    libxkbcommon
    libxrandr
  ];

  # Keep the bundled Electron libraries (ffmpeg, Vulkan, SwiftShader) usable.
  appendRunpaths = [ "$ORIGIN" ];

  unpackPhase = ''
    runHook preUnpack
    # Skip the setuid chrome-sandbox mode, which the build sandbox cannot restore.
    dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner --no-same-permissions
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib $out/share/icons
    cp -r usr/lib/open-orpheus $out/lib/open-orpheus

    # The store cannot hold setuid binaries; use the user-namespace sandbox.
    rm -f $out/lib/open-orpheus/chrome-sandbox

    cp -r usr/share/icons/hicolor $out/share/icons/

    makeWrapper $out/lib/open-orpheus/open-orpheus $out/bin/open-orpheus \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs} \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"

    install -Dm644 usr/share/applications/open-orpheus.desktop \
      $out/share/applications/open-orpheus.desktop
    sed -i 's|^Exec=.*|Exec=open-orpheus %U|' \
      $out/share/applications/open-orpheus.desktop
    # Declare the scheme so the app can become the default orpheus:// handler.
    sed -i '/^MimeType=/ s|;*$|;x-scheme-handler/orpheus;|' \
      $out/share/applications/open-orpheus.desktop
    grep -q '^StartupWMClass=' $out/share/applications/open-orpheus.desktop \
      || echo 'StartupWMClass=open-orpheus' >> $out/share/applications/open-orpheus.desktop

    runHook postInstall
  '';

  meta = {
    description = "Open-source implementation of Netease Cloud Music's Orpheus browser host";
    homepage = "https://github.com/YUCLing/open-orpheus";
    license = lib.licenses.mit;
    mainProgram = "open-orpheus";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
