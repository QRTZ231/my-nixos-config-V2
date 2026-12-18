{
  nixpkgs.overlays = [
    (final: prev: {
      localsend = prev.symlinkJoin {
        name = "localsend-fixed-${prev.localsend.version}";
        paths = [ prev.localsend ];
        nativeBuildInputs = [ prev.makeWrapper ];
        postBuild = ''
          wrapProgram $out/bin/localsend_app \
            --prefix LD_LIBRARY_PATH : "${final.lib.makeLibraryPath [ final.zlib ]}"
        '';
        meta = prev.localsend.meta;
      };
    })
  ];
}
