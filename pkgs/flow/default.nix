{
  lib,
  stdenv,
  buildGoModule,
  sources,
}:
buildGoModule {
  pname = "flow";
  version = sources.flow.version;

  src = sources.flow.src;

  vendorHash = "sha256-jkLNNASxhZ92B/4fd1VmMvmaM3lSgTdNdGiMjdeOKXQ=";

  subPackages = [ "cmd/flow" ];

  ldflags = [
    "-s"
    "-w"
    "-X main.version=${lib.removePrefix "v" sources.flow.version}"
  ];

  # Upstream's CLI tests need a real network interface; this env var skips them.
  env.FLOW_SKIP_NETWORK_TESTS = "1";
  # On darwin the collector execs /usr/sbin/netstat, which the sandbox lacks.
  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    "-skip=TestCLIInvalidInterfaceIsActionable"
  ];

  meta = {
    description = "Real-time network bandwidth monitor for the terminal";
    homepage = "https://github.com/programmersd21/flow";
    license = lib.licenses.mit;
    mainProgram = "flow";
  };
}
