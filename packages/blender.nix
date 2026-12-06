{pkgs, ...}: let
  blenderLabSource = pkgs.fetchgit {
    url = "https://projects.blender.org/lab/blender_mcp.git";
    rev = "dbbf836ad4b1025f14a2b3b504c43903f39e0b04";
    hash = "sha256-7+v0AzVpDvDqddnDdCObQRirUpo6gF6aMiUFCsyrW3E=";
  };

  blenderLab = pkgs.python3Packages.buildPythonApplication {
    pname = "blender-lab-mcp";
    version = "1.0.2";
    pyproject = true;
    src = "${blenderLabSource}/mcp";
    build-system = [pkgs.python3Packages.setuptools];
    dependencies = with pkgs.python3Packages; [docutils mcp_1 pyyaml];
    pythonImportsCheck = ["blmcp"];
  };

  blenderCommunity = pkgs.python3Packages.buildPythonPackage {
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

  blender-mcp = pkgs.writeShellScriptBin "blender-mcp" ''
    exec ${blenderLab}/bin/blender-mcp "$@"
  '';

  blender-community-mcp = pkgs.writeShellScriptBin "blender-community-mcp" ''
    exec ${blenderCommunity}/bin/mcp-for-blender "$@"
  '';

  blender = pkgs.writeShellScriptBin "blender" ''
    exec ${pkgs.blender}/bin/blender --online-mode --python ${pkgs.writeText "enable-blender-lab-mcp.py" ''
      import sys

      import addon_utils
      import bpy

      bpy.context.preferences.view.show_splash = False
      sys.path.insert(0, "${blenderLabSource}/addon")
      addon_utils.enable("blender_mcp_addon", default_set=True, persistent=True)
    ''} "$@"
  '';

  blender-community = pkgs.writeShellScriptBin "blender-community" ''
    exec ${pkgs.blender}/bin/blender --python ${pkgs.writeText "enable-blender-community-mcp.py" ''
      import importlib.util

      import bpy

      bpy.context.preferences.view.show_splash = False

      specification = importlib.util.spec_from_file_location("blender_mcp_addon", "${blenderCommunity}/${pkgs.python3.sitePackages}/blender_mcp/bundled/addon.py")
      addon = importlib.util.module_from_spec(specification)
      specification.loader.exec_module(addon)
      addon.register()
    ''} "$@"
  '';
in {
  environment.systemPackages = [blender blender-mcp blender-community blender-community-mcp];
}
