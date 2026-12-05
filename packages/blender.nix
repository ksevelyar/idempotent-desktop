{pkgs, ...}: let
  blenderMcp = pkgs.python3Packages.buildPythonPackage {
    pname = "mcp-for-blender";
    version = "2.3.3";
    pyproject = true;
    src = pkgs.fetchPypi {
      pname = "mcp_for_blender";
      version = "2.3.3";
      hash = "sha256-CUyq3roNmk0XC5ON37M3t0rjnKDdKq24K/tvuTyL7Cc=";
    };
    build-system = [pkgs.python3Packages.setuptools];
    dependencies = [pkgs.python3Packages.mcp_1 pkgs.python3Packages.httpx];
    pythonImportsCheck = ["blender_mcp.server"];
  };

  blender-mcp-server = pkgs.writeShellScriptBin "blender-mcp-server" ''
    exec ${blenderMcp}/bin/mcp-for-blender "$@"
  '';

  blender = pkgs.writeShellScriptBin "blender" ''
    exec ${pkgs.blender}/bin/blender --python ${pkgs.writeText "enable-blender-mcp.py" ''
      import importlib.util

      import bpy

      bpy.context.preferences.view.show_splash = False

      specification = importlib.util.spec_from_file_location("blender_mcp_addon", "${blenderMcp}/${pkgs.python3.sitePackages}/blender_mcp/bundled/addon.py")
      addon = importlib.util.module_from_spec(specification)
      specification.loader.exec_module(addon)
      addon.register()
    ''} "$@"
  '';
in {
  environment.systemPackages = [blender blender-mcp-server];
}
