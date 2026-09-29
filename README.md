# presentation-maker-skill

Turn the current conversation into a single HTML slide deck that opens in a browser and can be printed to PDF.

## Install for Codex

From a clone of this repository, install for your user:

```sh
./install-codex.sh
```

Or install for one project:

```sh
./install-codex.sh --project /path/to/project
```

The script copies `SKILL.md` to `~/.agents/skills/presentation-maker-skill/` or the project's `.agents/skills/presentation-maker-skill/`. Run it again to update the installed copy. If Codex does not show the skill immediately, restart Codex.

Ask Codex to summarise the current conversation as slides, or invoke `$presentation-maker-skill` explicitly.
