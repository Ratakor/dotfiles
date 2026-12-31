{
  lib,
  appimageTools,
  sources,
}:

let
  pname = "archon";
  version = sources._meta.${pname}.version;
  src = sources.${pname};

  appImageContents = appimageTools.extract {
    inherit pname version src;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;

  passthru = { inherit appImageContents; };

  extraInstallCommands = ''
    desktop="$out/share/applications/${pname}.desktop"
    install -Dm644 "${appImageContents}/${pname}.desktop" "$desktop"
    sed -i -e 's/^Exec=.*/Exec=${pname} %U/' -e 's/^Icon=.*/Icon=${pname}/' "$desktop"

    install -Dm644 "${appImageContents}/usr/share/icons/hicolor/512x512/apps/${pname}.png" \
      "$out/share/icons/hicolor/512x512/apps/${pname}.png"
    install -Dm644 -t "$out/share/licenses/${pname}" ${appImageContents}/LICENSE.* ${appImageContents}/LICENSES.*
  '';

  meta = {
    description = "Desktop uploader for Archon";
    homepage = "https://www.archon.gg/download";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
