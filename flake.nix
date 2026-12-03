{
  description = "Qt 6 port of PhantomStyle, with QtWidgets and Qt Quick Controls styles";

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

      version = "git-${self.shortRev or "dirty"}";

      package =
        pkgs:
        pkgs.stdenv.mkDerivation {
          pname = "phantomstyle";
          inherit version;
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

      qqc2Package =
        pkgs:
        pkgs.stdenvNoCC.mkDerivation {
          pname = "phantomstyle-qqc2";
          inherit version;
          src = self;

          dontBuild = true;

          installPhase = ''
            runHook preInstall
            cd "$NIX_BUILD_TOP/$sourceRoot"
            mkdir -p "$out/${pkgs.qt6.qtbase.qtQmlPrefix}"
            cp -r qqc2/Phantom "$out/${pkgs.qt6.qtbase.qtQmlPrefix}/Phantom"
            install -Dm644 qqc2/README.md \
              "$out/share/doc/phantomstyle-qqc2/README.md"
            install -Dm644 LICENSE \
              "$out/share/licenses/phantomstyle-qqc2/LICENSE"
            runHook postInstall
          '';

          meta = {
            description = "Phantom-flavoured Qt Quick Controls style";
            homepage = "https://github.com/surfaceflinger/phantomstyle";
            license = pkgs.lib.licenses.lgpl3Plus;
            platforms = pkgs.lib.platforms.linux;
          };
        };

      qqc2Module =
        {
          lib,
          pkgs,
          ...
        }:
        {
          qt.enable = lib.mkDefault true;
          home.packages = [ (self.lib.mkQqc2Package pkgs) ];
          home.sessionVariables.QT_QUICK_CONTROLS_STYLE = lib.mkForce "Phantom";
          systemd.user.sessionVariables.QT_QUICK_CONTROLS_STYLE = lib.mkForce "Phantom";
        };

      homeModule =
        {
          config,
          lib,
          pkgs,
          ...
        }:
        {
          imports = [ qqc2Module ];

          options.qt.phantomstyle.envStyleOverride = lib.mkOption {
            type = lib.types.bool;
            default = false;
            description = ''
              Whether to force the QtWidgets style with QT_STYLE_OVERRIDE.

              The default is false, which is correct: the platform theme selects
              the style. Setting QT_STYLE_OVERRIDE is a hack that bypasses the
              platform theme and can break applications.
            '';
          };

          config = {
            qt.enable = lib.mkDefault true;
            qt.style.name = lib.mkForce "phantom";
            qt.style.package = lib.mkForce [ (self.lib.mkPackage pkgs) ];

            home.sessionVariables.QT_STYLE_OVERRIDE = lib.mkForce (
              if config.qt.phantomstyle.envStyleOverride then "Phantom" else ""
            );
            systemd.user.sessionVariables.QT_STYLE_OVERRIDE = lib.mkForce (
              if config.qt.phantomstyle.envStyleOverride then "Phantom" else ""
            );
          };
        };
    in
    {
      lib.mkPackage = package;
      lib.mkQqc2Package = qqc2Package;

      packages = forAllSystems (pkgs: {
        default = package pkgs;
        phantomstyle = package pkgs;
        phantomstyle-qqc2 = qqc2Package pkgs;
      });

      homeModules = {
        default = homeModule;
        phantomstyle = homeModule;
        qqc2 = qqc2Module;
      };
    };
}
