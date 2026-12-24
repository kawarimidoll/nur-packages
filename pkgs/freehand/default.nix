{
  lib,
  python3Packages,
  versionCheckHook,
  sources,
}:
python3Packages.buildPythonApplication {
  pname = "freehand";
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
}
