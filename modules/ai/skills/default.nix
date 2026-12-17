{ ... }:
{
  den.aspects.ai.skills.homeManager =
    { lib, ... }:
    let
      skillsDirectory = ./.;
      skills = lib.filterAttrs (_: type: type == "directory") (builtins.readDir skillsDirectory);
    in
    {
      home.file = lib.mergeAttrsList (
        map
          (
            directory:
            lib.mapAttrs' (
              name: _: lib.nameValuePair "${directory}/${name}" { source = skillsDirectory + "/${name}"; }
            ) skills
          )
          [
            ".agents/skills"
            ".claude/skills"
            ".codex/skills"
            ".gemini/config/skills"
          ]
      );
    };
}
