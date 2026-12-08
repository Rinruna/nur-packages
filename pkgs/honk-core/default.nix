# Prebuilt static honk-core engine; the full build embeds doona.
{
  lib,
  stdenvNoCC,
  sources,
  versionCheckHook,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "honk-core";
  inherit (sources) version;

  src = sources.src;

  dontUnpack = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    tar -xzf $src --strip-components=1 -C $out/bin \
      honk-core-v${finalAttrs.version}-x86_64-unknown-linux-musl-full/honk-core
    chmod +x $out/bin/honk-core

    runHook postInstall
  '';

  doInstallCheck = true;

  nativeInstallCheckInputs = [ versionCheckHook ];

  meta = {
    description = "Transparent proxy engine and dae successor";
    homepage = "https://github.com/daeuniverse/honk";
    license = lib.licenses.gpl3Only;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "honk-core";
  };
})
