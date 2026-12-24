# nur-packages

**kawarimidoll [NUR](https://github.com/nix-community/NUR) repository**

![Build](https://github.com/kawarimidoll/nur-packages/workflows/Build/badge.svg)

## Packages

<!-- packages-table-start -->
| Package | Version | Description |
|---------|---------|-------------|
| difit | v5.0.12 | A lightweight CLI tool to display Git diffs in GitHub-style web viewer |
| fff-mcp | 0.12.1 | The fastest and most accurate file search toolkit for AI agents (MCP server) |
| flow | v1.2.0 | Real-time network bandwidth monitor for the terminal |
| freehand | 0.1.6 | An agent harness that leaves the decisions to the model, including what stays in its context |
| ghost | v0.3.1 | Simple background process manager for Unix systems |
| jsmigemo | 0.5.2 | Migemo library for JavaScript - search Japanese text with Roman characters |
| kakehashi | 1.0.0 | Language server that bridges the gap between languages, editors, and tooling |
| lightpanda | 1.0.10 | Lightweight browser engine for AI agents and web automation |
| lolcrab | v0.4.1 | Like lolcat but with noise and more colorful |
| plamo-translate | 1.2.1 | A CLI for translation using the plamo-2-translate model with local execution |
| rustmigemo | v0.1.6 | Migemo library and CLI written in Rust |
| rxpipes | v1.3.0 | 2D recreation of the ancient Pipes screensaver for terminals |
| stormy | v0.3.3 | A minimal, customizable neofetch-like weather CLI |
| zabrze | 0.7.4 | Zsh abbreviation expansion plugin |
| zmx | 1.0.2 | Session attach/detach for the terminal |
<!-- packages-table-end -->

### Notes

- **plamo-translate**: This package uses `uv tool install` at runtime instead of
  a pure Nix build. This is because nixpkgs' mlx package lacks Metal (GPU)
  support, which makes translation unusably slow. The wrapper installs the tool
  via uv on first run, requiring network access and Xcode for Metal support.

## Usage

Add this repository to your flake inputs:

```nix
{
  inputs.nur-packages = {
    url = "github:kawarimidoll/nur-packages";
    inputs.nixpkgs.follows = "nixpkgs";
  };
}
```

Then use the packages:

```nix
home.packages = [
  inputs.nur-packages.packages.${system}.ghost
  inputs.nur-packages.packages.${system}.lolcrab
];
```
