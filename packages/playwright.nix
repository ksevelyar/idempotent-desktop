{pkgs, ...}: let
  playwright-cli = pkgs.buildNpmPackage rec {
    pname = "playwright-cli";
    version = "0.1.22";

    src = pkgs.fetchFromGitHub {
      owner = "microsoft";
      repo = "playwright-cli";
      tag = "v${version}";
      hash = "sha256-80xzHvf7BHGvoKvMdkGeNUsUrpZrpw5eryuQM8NKT/E=";
    };

    npmDepsHash = "sha256-mGD7a/v1cx/xPGZo8nN3WA40mYGgF/KzMKiGbvUeX4E=";
    dontNpmBuild = true;
    nativeBuildInputs = [pkgs.makeWrapper];

    postInstall = ''
      pkg_dir="$out/lib/node_modules/@playwright/cli"
      rm -rf "$pkg_dir/node_modules/playwright" "$pkg_dir/node_modules/playwright-core"
      ln -s ${pkgs.playwright-test}/lib/node_modules/playwright "$pkg_dir/node_modules/playwright"
      ln -s ${pkgs.playwright-test}/lib/node_modules/playwright-core "$pkg_dir/node_modules/playwright-core"

      wrapProgram "$out/bin/playwright-cli" \
        --set PLAYWRIGHT_BROWSERS_PATH "${pkgs.playwright-driver.browsers}" \
        --set-default PLAYWRIGHT_MCP_BROWSER chromium
    '';
  };
in {
  environment.systemPackages = [playwright-cli];
}
