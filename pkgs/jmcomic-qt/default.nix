# Prebuilt PyInstaller app; package the upstream .deb.
{
  lib,
  stdenv,
  sources,
  dpkg,
  patchelf,
  makeWrapper,
  dbus,
  libdrm,
  libGL,
  libx11,
  libxcb,
  libxcb-cursor,
  libxcb-image,
  libxcb-keysyms,
  libxcb-render-util,
  libxcb-util,
  libxcb-wm,
  libxkbcommon,
  vulkan-loader,
  wayland,
}:

let
  # System libraries not shipped in the bundle; loaded by Qt and sr_vulkan.
  runtimeLibs = [
    dbus
    libdrm
    libGL
    libx11
    libxcb
    libxcb-cursor
    libxcb-image
    libxcb-keysyms
    libxcb-render-util
    libxcb-util
    libxcb-wm
    libxkbcommon
    vulkan-loader
    wayland
  ];
in

stdenv.mkDerivation (finalAttrs: {
  pname = "jmcomic-qt";
  inherit (sources) version;

  src = sources.src;

  nativeBuildInputs = [
    dpkg
    patchelf
    makeWrapper
  ];

  # The bundle is self-contained; leave its libraries exactly as shipped.
  dontStrip = true;
  dontPatchELF = true;

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb --fsys-tarfile $src | tar -x --no-same-owner --no-same-permissions
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/jmcomic
    cp -a opt/JMComic/. $out/lib/jmcomic/

    # AppRun hardcodes /opt/JMComic; the wrapper below replaces it.
    rm -f $out/lib/jmcomic/AppRun

    # Optional SQL drivers need client libraries that the app never uses.
    rm -f $out/lib/jmcomic/_internal/PySide6/Qt/plugins/sqldrivers/libqsql{mimer,mysql,odbc,psql}.so

    patchelf \
      --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
      --set-rpath '$ORIGIN/_internal' \
      $out/lib/jmcomic/start

    makeWrapper $out/lib/jmcomic/start $out/bin/jmcomic-qt \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs} \
      --prefix LD_LIBRARY_PATH : $out/lib/jmcomic/_internal \
      --prefix LD_LIBRARY_PATH : $out/lib/jmcomic/_internal/PySide6/Qt/lib \
      --set QT_PLUGIN_PATH $out/lib/jmcomic/_internal/PySide6/Qt/plugins

    install -Dm644 $out/lib/jmcomic/JMComic.png \
      $out/share/icons/hicolor/512x512/apps/jmcomic-qt.png

    install -Dm644 $out/lib/jmcomic/JMComic.desktop \
      $out/share/applications/jmcomic-qt.desktop
    substituteInPlace $out/share/applications/jmcomic-qt.desktop \
      --replace-fail 'Exec=/opt/JMComic/AppRun' 'Exec=jmcomic-qt %U' \
      --replace-fail 'Icon=/opt/JMComic/JMComic.png' 'Icon=jmcomic-qt'
    grep -q '^Categories=' $out/share/applications/jmcomic-qt.desktop \
      || echo 'Categories=Network;Graphics;' >> $out/share/applications/jmcomic-qt.desktop
    grep -q '^StartupWMClass=' $out/share/applications/jmcomic-qt.desktop \
      || echo 'StartupWMClass=JMComic' >> $out/share/applications/jmcomic-qt.desktop

    runHook postInstall
  '';

  meta = {
    description = "Desktop client for JMComic";
    homepage = "https://github.com/tonquer/JMComic-qt";
    changelog = "https://github.com/tonquer/JMComic-qt/releases";
    license = lib.licenses.lgpl3Plus;
    mainProgram = "jmcomic-qt";
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
})
