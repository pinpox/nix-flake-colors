# NixOS Wallpaper Generator

Generate customized NixOS logo SVGs with configurable colors and text using Nix flakes.

## Usage

To build the file with default colors:

```bash
nix build
```

Custom colors and text can be set using using `.override`:

```nix
# In your flake.nix or configuration.nix
{
  inputs.nix-flake-colors.url = "github:pinpox/nix-flake-colors";

  # Then use it:
  nix-flake-colors.packages.${system}.default.override {
    background_color = "#282a36";    # Dark background
    lambda1_stroke = "#ff0000";      # Change lambda 1 stroke to red
    lambda1_fill = "#ffcccc";        # Add a light red fill
    text_content = "NixOS 24.11";  # Change the text
    text_color = "#ffffff";        # White text
    text_font = "JetBrains Mono";  # Custom font
  }
}
```

You can also build from the command line:

```bash
nix build --impure --expr '
  let
    flake = builtins.getFlake (toString ./.);
    system = builtins.currentSystem;
  in
    flake.packages.${system}.default.override {
      # Monochrome blue theme
      lambda1_stroke = "#5277c3";
      lambda1_fill = "none";
      lambda2_stroke = "#5277c3";
      lambda2_fill = "none";
      lambda3_stroke = "#5277c3";
      lambda3_fill = "none";
      lambda4_stroke = "#5277c3";
      lambda4_fill = "none";
      lambda5_stroke = "#5277c3";
      lambda5_fill = "none";
      lambda6_stroke = "#5277c3";
      lambda6_fill = "none";
      text_content = "My NixOS System";
    }
'
```

## Available parameters

Lambda positions:

```
      5
   1     6
      ⬢
   2     3
      4
```

All parameters are optional and have defaults. 

| Parameter          | Default           | Description                               |
|--------------------|-------------------|-------------------------------------------|
| `background_color` | `"none"`          | Background color (transparent by default) |
| `lambda1_stroke`   | `"#800080"`       | Lambda 1 stroke color (purple)            |
| `lambda1_fill`     | `"none"`          | Lambda 1 fill color                       |
| `lambda2_stroke`   | `"#aa0000"`       | Lambda 2 stroke color (red)               |
| `lambda2_fill`     | `"none"`          | Lambda 2 fill color                       |
| `lambda3_stroke`   | `"#0000ff"`       | Lambda 3 stroke color (blue)              |
| `lambda3_fill`     | `"none"`          | Lambda 3 fill color                       |
| `lambda4_stroke`   | `"#008000"`       | Lambda 4 stroke color (green)             |
| `lambda4_fill`     | `"none"`          | Lambda 4 fill color                       |
| `lambda5_stroke`   | `"#ffff00"`       | Lambda 5 stroke color (yellow)            |
| `lambda5_fill`     | `"none"`          | Lambda 5 fill color                       |
| `lambda6_stroke`   | `"#00ffff"`       | Lambda 6 stroke color (cyan)              |
| `lambda6_fill`     | `"none"`          | Lambda 6 fill color                       |
| `text_content`     | `""`              | Text displayed in the logo                |
| `text_color`       | `"#00ffff"`       | Text color (cyan)                         |
| `text_font`        | `"Berkeley Mono"` | Text font family                          |

