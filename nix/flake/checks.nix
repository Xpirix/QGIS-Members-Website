{
  perSystem =
    {
      geoEnv,
      lib,
      pkgs,
      postgresql,
      pythonEnv,
      self',
      ...
    }:

    let
      qgis-members = self'.packages.qgis-members;
    in

    {
      checks = {
        django-tests = pkgs.runCommand "django-tests" (
          geoEnv
          // {
            nativeBuildInputs = [
              postgresql
              pythonEnv
            ];

            app = qgis-members;
          }
        ) (builtins.readFile ../tests/django-tests.sh);
      }
      # A virtual machine needs KVM, so this one cannot run on darwin.
      // lib.optionalAttrs pkgs.stdenv.hostPlatform.isLinux {
        nixos-service = pkgs.testers.runNixOSTest (
          import ../tests/nixos-service.nix { inherit postgresql qgis-members; }
        );
      };
    };
}
