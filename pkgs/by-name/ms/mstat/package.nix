{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule {
  pname = "mstat";
  version = "0-unstable-2026-03-04";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "bpowers";
    repo = "mstat";
    rev = "3ef2c762335c7d7966b7c2ca7246bc633a49469a";
    hash = "sha256-UvdP2msj/C6mI5mQ7mkXF2uusJUMucMxsKF8l6xJXVg=";
  };

  vendorHash = "sha256-4fPuftiOIHMAbbH9EAWIY+PPV/RZRpxxCQGXl89YFQw=";

  # Match the upstream Makefile, which builds a static executable.
  env.CGO_ENABLED = 0;

  meta = {
    description = "Cgroup-based memory profiler for process trees";
    homepage = "https://github.com/bpowers/mstat";
    license = lib.licenses.isc;
    maintainers = [ lib.maintainers.aral01 ];
    mainProgram = "mstat";
    platforms = lib.platforms.linux;
  };
}
