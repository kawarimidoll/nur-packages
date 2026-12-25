{
  lib,
  python3,
  python3Packages,
  runCommand,
  versionCheckHook,
  sources,
}:
let
  freehand = python3Packages.buildPythonPackage {
    pname = "freehand-ai";
    version = sources.freehand.version;
    pyproject = true;

    src = sources.freehand.src;

    build-system = [ python3Packages.setuptools ];

    # Upstream caps anthropic below 2 only because SDK 2.x changes API-key
    # authentication while Anthropic-compatible endpoints still require
    # `x-api-key`. Those endpoints are not used here, so take 2.x from nixpkgs
    # instead of packaging 1.x separately.
    pythonRelaxDeps = [ "anthropic" ];

    dependencies = with python3Packages; [
      anthropic
      pillow
      prompt-toolkit
      rich
    ];

    nativeCheckInputs = [ versionCheckHook ];

    meta = {
      description = "An agent harness that leaves the decisions to the model, including what stays in its context";
      homepage = "https://github.com/microsoft/FreeHand";
      license = lib.licenses.mit;
      mainProgram = "freehand";
    };
  };

  # Freehand starts its helpers, and tells the model to reach MCP servers, through
  # `sys.executable`. With buildPythonApplication that is the bare interpreter,
  # which cannot import freehand; in an environment it can.
  env = python3.withPackages (_: [ freehand ]);
in
runCommand "freehand-${freehand.version}"
  {
    pname = "freehand";
    inherit (freehand) version meta;
  }
  ''
    # sys.executable must be able to import freehand
    ${env}/bin/python3 -c 'import freehand.cli, anthropic'
    mkdir -p $out/bin
    # Only the command: the rest of the environment would clash with other Pythons in a profile
    ln -s ${env}/bin/freehand $out/bin/freehand
  ''
