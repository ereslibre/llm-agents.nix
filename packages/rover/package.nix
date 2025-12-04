{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:

buildNpmPackage (finalAttrs: {
  pname = "rover";
  version = "1.7.0";

  src = fetchFromGitHub {
    owner = "endorhq";
    repo = "rover";
    tag = "cli/v${finalAttrs.version}";
    hash = "sha256-qqIHaK8iPpYtocoSNICnvRxWPwHKIDMNR61bm0305K8=";
  };

  npmDepsHash = "sha256-r1mF4Un4bpHTGpKFnaoFhNyMsSbd84luoji1CLMqV24=";

  installPhase = ''
    runHook preInstall
    mkdir -p $out/{bin,share/rover}
    mkdir -p $agent/{bin,share/agent}

    cp -r node_modules $out/share/rover/
    cp -r node_modules $agent/share/agent/

    # Remove symlinks and replace with actual packages
    rm -f $out/share/rover/node_modules/rover-schemas
    rm -f $out/share/rover/node_modules/endor-rover
    rm -f $out/share/rover/node_modules/rover-telemetry
    rm -f $out/share/rover/node_modules/rover-common
    rm -f $out/share/rover/node_modules/@endorhq/agent
    rm -f $out/share/rover/node_modules/@endorhq/rover
    cp -r packages/schemas $out/share/rover/node_modules/rover-schemas
    cp -r packages/extension $out/share/rover/node_modules/endor-rover
    cp -r packages/telemetry $out/share/rover/node_modules/rover-telemetry
    cp -r packages/common $out/share/rover/node_modules/rover-common
    cp -r packages/agent $out/share/rover/node_modules/@endorhq/agent
    cp -r packages/cli $out/share/rover/node_modules/@endorhq/rover

    rm -f $agent/share/agent/node_modules/rover-schemas
    rm -f $agent/share/agent/node_modules/endor-rover
    rm -f $agent/share/agent/node_modules/rover-telemetry
    rm -f $agent/share/agent/node_modules/rover-common
    rm -f $agent/share/agent/node_modules/@endorhq/agent
    rm -f $agent/share/agent/node_modules/@endorhq/rover
    cp -r packages/schemas $agent/share/agent/node_modules/rover-schemas
    cp -r packages/extension $agent/share/agent/node_modules/endor-rover
    cp -r packages/telemetry $agent/share/agent/node_modules/rover-telemetry
    cp -r packages/common $agent/share/agent/node_modules/rover-common
    cp -r packages/agent $agent/share/agent/node_modules/@endorhq/agent
    cp -r packages/cli $agent/share/agent/node_modules/@endorhq/rover

    ln -s $out/share/rover/node_modules/@endorhq/rover/dist/index.js $out/bin/rover
    ln -s $agent/share/agent/node_modules/@endorhq/agent/dist/cli.js $agent/bin/agent

    runHook postInstall
  '';

  outputs = [
    "out"
    "agent"
  ];

  meta = {
    description = "A manager for AI coding agents that works with Claude Code, Cursor, Gemini, Codex, and Qwen";
    homepage = "https://github.com/endorhq/rover";
    license = lib.licenses.asl20;
    sourceProvenance = with lib.sourceTypes; [ fromSource ];
    platforms = lib.platforms.all;
    mainProgram = "rover";
    maintainers = with lib.maintainers; [ ereslibre ];
  };
})
