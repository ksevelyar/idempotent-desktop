{lib, ...}: {
  home.file.".shodan/settings.json".source = lib.mkDefault ./shodan/settings.json;
  home.file.".shodan/handoff.md".source = lib.mkDefault ./shodan/handoff.md;
  home.file.".shodan/system-prompts/edit.md".source = lib.mkDefault ./shodan/system-prompts/edit.md;
  home.file.".shodan/system-prompts/read.md".source = lib.mkDefault ./shodan/system-prompts/read.md;
  home.file.".shodan/system-prompts/blender.md".source = lib.mkDefault ./shodan/system-prompts/blender.md;
}
