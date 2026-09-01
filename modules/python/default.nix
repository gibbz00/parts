localFlake:
{ ... }:
{
  imports = [
  ];

  perSystem =
    {
      pkgs,
      config,
      lib,
      ...
    }:
    {
      devShells.python = pkgs.mkShell {
        packages = with pkgs; [
          uv
          ruff
        ];
      };

      pre-commit = {
        settings.hooks = lib.optionalAttrs config.pre-commit.settings.enable {
          ruff.enable = true;
          ruff-format.enable = true;
        };
      };
    };
}
