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
in {
  environment.systemPackages = [blender blenderLab];
}
