{
  description = "Qt 6 port of PhantomStyle, packaged as a QStyle plugin";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    {
      self,
      nixpkgs,
    }:
    let
      inherit (nixpkgs) lib;
      systems = lib.filter (lib.hasSuffix "-linux") lib.systems.flakeExposed;
      forAllSystems = f: lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      package =
        pkgs:
        pkgs.stdenv.mkDerivation {
          pname = "phantomstyle";
          version = "git-${self.shortRev or "dirty"}";
          src = self;

          nativeBuildInputs = [ pkgs.qt6.qtbase ];
          buildInputs = [ pkgs.qt6.qtbase ];
          dontWrapQtApps = true;

          buildPhase = ''
            runHook preBuild
            cd "$NIX_BUILD_TOP/$sourceRoot/src/styleplugin"
            ${pkgs.qt6.qtbase}/bin/qmake6 phantomstyleplugin.pro
            make -j"$NIX_BUILD_CORES"
            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall
            cd "$NIX_BUILD_TOP/$sourceRoot"
            install -Dm755 src/styleplugin/libphantomstyleplugin.so \
              "$out/${pkgs.qt6.qtbase.qtPluginPrefix}/styles/libphantomstyleplugin.so"
            install -Dm644 README.md \
              "$out/share/doc/phantomstyle/README.md"
            install -Dm644 LICENSE \
              "$out/share/licenses/phantomstyle/LICENSE"
            runHook postInstall
          '';

          meta = {
            description = "Qt 6 port of PhantomStyle";
            homepage = "https://github.com/surfaceflinger/phantomstyle";
            license = pkgs.lib.licenses.lgpl21Plus;
            platforms = pkgs.lib.platforms.linux;
          };
        };

      homeModule =
        {
          lib,
          pkgs,
          ...
        }:
        let
          phantomstyle = self.lib.mkPackage pkgs;
        in
        {
          qt.enable = lib.mkDefault true;
          qt.style.name = lib.mkForce "phantom";
          qt.style.package = lib.mkForce [ phantomstyle ];
        };
    in
    {
      lib.mkPackage = package;

      packages = forAllSystems (pkgs: {
        default = package pkgs;
        phantomstyle = package pkgs;
      });

      homeModules = {
        default = homeModule;
        phantomstyle = homeModule;
      };
    };
}
