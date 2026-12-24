# Version Update Flow:
#
# Auto-updated:
#   - nvfetcher.toml src.manual (version) - by Renovate
#   - _sources/generated.nix (source hash) - by nvfetcher
#   - README.md packages table - by sync-readme
#
# Manual update required:
#   - pnpmDeps.hash below - only when pnpm-lock.yaml changes
#   - If unchanged: CI passes, auto-merge
#   - If changed: CI fails, manually update hash
{
  lib,
  stdenv,
  nodejs,
  pnpm_11,
  pnpmConfigHook,
  fetchPnpmDeps,
  makeWrapper,
  sources,
}:
stdenv.mkDerivation (finalAttrs: {
  inherit (sources.difit) pname version src;

  nativeBuildInputs = [
    nodejs
    pnpm_11
    pnpmConfigHook
    makeWrapper
  ];

  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs) pname version src;
    pnpm = pnpm_11;
    hash = "sha256-mEThd++/miDYbF9Sv1uGe+cUPsjqWZUeEvj0WWJAUNI=";
    fetcherVersion = 5;
  };

  buildPhase = ''
    runHook preBuild
    pnpm run build
    pnpm run build:cli
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/lib/node_modules/difit
    cp -r dist node_modules package.json $out/lib/node_modules/difit/
    # The workspace link to packages/vscode dangles, as that package is not installed
    rm -f $out/lib/node_modules/difit/node_modules/.pnpm/node_modules/difit-vscode

    mkdir -p $out/bin
    makeWrapper ${nodejs}/bin/node $out/bin/difit \
      --add-flags "$out/lib/node_modules/difit/dist/cli/index.js"

    runHook postInstall
  '';

  meta = {
    description = "A lightweight CLI tool to display Git diffs in GitHub-style web viewer";
    homepage = "https://github.com/yoshiko-pg/difit";
    license = lib.licenses.mit;
    mainProgram = "difit";
  };
})
