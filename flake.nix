{
  description = "Generate customized NixOS logo SVGs with configurable colors using Nix flakes";

  # Nixpkgs / NixOS version to use.
  inputs.nixpkgs.url = "nixpkgs/nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      supportedSystems = [
        "x86_64-linux"
        "x86_64-darwin"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs supportedSystems;
      nixpkgsFor = forAllSystems (system: import nixpkgs { inherit system; });

    in
    {

      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgsFor.${system};

          # Function to render mustache templates
          renderMustache =
            name: template: data:
            # Render mustache `template` called `name` by converting `data` to JSON
            pkgs.stdenv.mkDerivation {
              name = "${name}";

              # Disable phases which are not needed. In particular the unpackPhase will
              # fail, if no src attribute is set
              nativeBuildInputs = [ pkgs.mustache-go ];

              # Pass Json as file to avoid escaping
              passAsFile = [ "jsonData" ];
              jsonData = builtins.toJSON data;

              phases = [
                "buildPhase"
                "installPhase"
              ];

              buildPhase = ''
                ${pkgs.mustache-go}/bin/mustache $jsonDataPath ${template} > rendered_file
              '';

              installPhase = ''
                cp rendered_file $out
              '';
            };

        in
        {
          # Rendered NixOS logo SVG with customizable colors and text
          default = pkgs.lib.makeOverridable (
            {
              # Background
              background_color ? "none",
              # Lambda 1 (top-left)
              lambda1_stroke ? "#800080",
              lambda1_fill ? "none",
              # Lambda 2 (left)
              lambda2_stroke ? "#aa0000",
              lambda2_fill ? "none",
              # Lambda 3 (bottom-left)
              lambda3_stroke ? "#0000ff",
              lambda3_fill ? "none",
              # Lambda 4 (bottom-right)
              lambda4_stroke ? "#008000",
              lambda4_fill ? "none",
              # Lambda 5 (top-right)
              lambda5_stroke ? "#ffff00",
              lambda5_fill ? "none",
              # Lambda 6 (right)
              lambda6_stroke ? "#00ffff",
              lambda6_fill ? "none",
              # Text
              text_content ? "NixOS",
              text_color ? "#00ffff",
              text_font ? "Berkeley Mono",
            }:
            renderMustache "nixos-logo.svg" ./logo-template.svg {
              inherit
                background_color
                lambda1_stroke
                lambda1_fill
                lambda2_stroke
                lambda2_fill
                lambda3_stroke
                lambda3_fill
                lambda4_stroke
                lambda4_fill
                lambda5_stroke
                lambda5_fill
                lambda6_stroke
                lambda6_fill
                text_content
                text_color
                text_font
                ;
            }
          ) { };
        }
      );
    };
}
