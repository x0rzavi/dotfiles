#!/usr/bin/env dash

## Agents
# shelly install --upgrade claude-code
# shelly install --upgrade claude-desktop
# shelly install --upgrade opencode

## Tools
uv tool install --upgrade "headroom-ai[all]" # https://github.com/headroomlabs-ai/headroom
# headroom wrap opencode
# headroom wrap claude
npx rea-agents@latest setup # https://github.com/morluto/rea

## Skills
npx skills@latest add JuliusBrussee/caveman --global --agent claude-code opencode                          # https://github.com/JuliusBrussee/caveman
claude plugins install mattpocock-skills                                                                   # https://github.com/mattpocock/skills
npx skills@latest add mattpocock/skills --global --agent claude-code opencode                              # https://github.com/mattpocock/skills
claude plugins marketplace add DietrichGebert/ponytail && claude plugins install ponytail@ponytail         # https://github.com/DietrichGebert/ponytail
npx skills@latest add janestreet/agent_skills --skill socratic-tutor --global --agent claude-code opencode # https://github.com/janestreet/agent_skills/tree/master/socratic-tutor

## Cleanup
uv cache prune
cargo cache --autoclean
npm cache verify
