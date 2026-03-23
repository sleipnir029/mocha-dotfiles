# ─── Shell Help Dashboard ────────────────────────────

shell-help() {
    local B='\033[1m'
    local D='\033[2m'
    local R='\033[0m'
    local MAUVE='\033[38;2;203;166;247m'
    local BLUE='\033[38;2;137;180;250m'
    local GREEN='\033[38;2;166;227;161m'
    local PEACH='\033[38;2;250;179;135m'
    local PINK='\033[38;2;245;194;231m'
    local YELLOW='\033[38;2;249;226;175m'
    local TEAL='\033[38;2;148;226;213m'
    local RED='\033[38;2;243;139;168m'
    local TEXT='\033[38;2;205;214;244m'
    local SKY='\033[38;2;137;220;235m'

    printf "\n"
    printf "${MAUVE}${B}  Shell Command Reference${R}\n"
    printf "${D}  ─────────────────────────────────────────────${R}\n\n"

    printf "${BLUE}${B}   Navigation${R}\n"
    printf "    ${GREEN}z ${D}<dir>${R}        ${TEXT}Smart cd (learns your dirs)${R}\n"
    printf "    ${GREEN}zi${R}              ${TEXT}Interactive directory picker${R}\n"
    printf "    ${GREEN}ls${R}              ${TEXT}List files with icons${R}\n"
    printf "    ${GREEN}ll${R}              ${TEXT}Long list with details${R}\n"
    printf "    ${GREEN}la${R}              ${TEXT}List all including hidden${R}\n"
    printf "    ${GREEN}lt${R}              ${TEXT}Tree view (2 levels deep)${R}\n\n"

    printf "${BLUE}${B}   File Search${R}\n"
    printf "    ${GREEN}Ctrl-T${R}          ${TEXT}fzf file picker${R}\n"
    printf "    ${GREEN}Ctrl-R${R}          ${TEXT}fzf history search${R}\n"
    printf "    ${GREEN}Alt-C${R}           ${TEXT}fzf cd into directory${R}\n"
    printf "    ${GREEN}fd ${D}<pattern>${R}    ${TEXT}Find files fast (aliased as find)${R}\n"
    printf "    ${GREEN}rg ${D}<pattern>${R}    ${TEXT}Search file contents (aliased as grep)${R}\n\n"

    printf "${BLUE}${B}   File Viewing${R}\n"
    printf "    ${GREEN}bat ${D}<file>${R}      ${TEXT}Cat with syntax highlighting${R}\n"
    printf "    ${GREEN}v ${D}<file>${R}        ${TEXT}Open in Neovim${R}\n\n"

    printf "${PEACH}${B}   Projects${R}\n"
    printf "    ${GREEN}codepick${R}        ${TEXT}Fuzzy pick project → VS Code${R}\n"
    printf "    ${GREEN}tmuxpick${R}        ${TEXT}Fuzzy pick project → tmux session${R}\n"
    printf "    ${GREEN}mkproject ${D}<n>${R}   ${TEXT}Create new project scaffold${R}\n"
    printf "    ${GREEN}c${R}               ${TEXT}Open current dir in VS Code${R}\n\n"

    printf "${PINK}${B}   Tmux Workspaces${R}\n"
    printf "    ${GREEN}work ${D}[dir]${R}     ${TEXT}Claude + shell │ lazygit │ edit${R}\n"
    printf "    ${GREEN}ai ${D}[dir]${R}       ${TEXT}Claude │ Python lab │ lazygit${R}\n"
    printf "    ${GREEN}data ${D}[dir]${R}     ${TEXT}Analysis │ Claude │ lazygit${R}\n"
    printf "    ${GREEN}side ${D}[dir]${R}     ${TEXT}Claude + shell │ build │ lazygit${R}\n"
    printf "    ${GREEN}game ${D}[dir]${R}     ${TEXT}Same as side layout${R}\n"
    printf "    ${GREEN}notes${R}           ${TEXT}Nvim notes │ shell${R}\n"
    printf "    ${D}    Ctrl-a 1/2/3 to switch windows inside tmux${R}\n"
    printf "    ${D}    Ctrl-a d to detach (session stays alive)${R}\n\n"

    printf "${YELLOW}${B}   Git${R}\n"
    printf "    ${GREEN}lg${R}              ${TEXT}LazyGit (visual git TUI)${R}\n"
    printf "    ${GREEN}gs${R}              ${TEXT}git status${R}\n"
    printf "    ${GREEN}ga${R}              ${TEXT}git add${R}\n"
    printf "    ${GREEN}gc${R}              ${TEXT}git commit${R}\n"
    printf "    ${GREEN}gp${R}              ${TEXT}git push${R}\n"
    printf "    ${GREEN}gl${R}              ${TEXT}git log (graph, 15 entries)${R}\n"
    printf "    ${GREEN}gd${R}              ${TEXT}git diff${R}\n\n"

    printf "${TEAL}${B}   Claude Code${R}\n"
    printf "    ${GREEN}cl${R}              ${TEXT}Launch Claude Code CLI${R}\n"
    printf "    ${D}    Use inside a project dir for full context${R}\n\n"

    printf "${RED}${B}   Conda / Python${R}\n"
    printf "    ${GREEN}ca ${D}<env>${R}       ${TEXT}conda activate${R}\n"
    printf "    ${GREEN}cda${R}             ${TEXT}conda deactivate${R}\n"
    printf "    ${GREEN}cel${R}             ${TEXT}conda env list${R}\n"
    printf "    ${GREEN}cec ${D}<name>${R}     ${TEXT}conda create -n${R}\n"
    printf "    ${GREEN}ci ${D}<pkg>${R}       ${TEXT}conda install${R}\n\n"

    printf "${SKY}${B}   Notes${R}\n"
    printf "    ${GREEN}note${R}            ${TEXT}Open notes dir in nvim${R}\n"
    printf "    ${GREEN}note new ${D}<n>${R}    ${TEXT}New timestamped note${R}\n"
    printf "    ${GREEN}note idea${R}       ${TEXT}Quick idea capture${R}\n"
    printf "    ${GREEN}note search ${D}<t>${R} ${TEXT}Fuzzy search across notes${R}\n"
    printf "    ${GREEN}note today${R}      ${TEXT}Daily scratch note${R}\n\n"

    printf "${MAUVE}${B}   Neovim Basics${R}\n"
    printf "    ${GREEN}Space+e${R}         ${TEXT}File explorer (mini.files)${R}\n"
    printf "    ${GREEN}Space+ff${R}        ${TEXT}Find files (Telescope)${R}\n"
    printf "    ${GREEN}Space+fg${R}        ${TEXT}Live grep (Telescope)${R}\n"
    printf "    ${GREEN}Space+fb${R}        ${TEXT}Open buffers${R}\n"
    printf "    ${GREEN}Space+w${R}         ${TEXT}Save file${R}\n"
    printf "    ${GREEN}Space+q${R}         ${TEXT}Quit${R}\n"
    printf "    ${GREEN}gcc${R}             ${TEXT}Toggle line comment${R}\n"
    printf "    ${GREEN}gbc${R}             ${TEXT}Toggle block comment${R}\n\n"

    printf "${PEACH}${B}   Config Files${R}\n"
    printf "    ${GREEN}zshconfig${R}       ${TEXT}Edit ~/.zshrc${R}\n"
    printf "    ${GREEN}tmuxconfig${R}      ${TEXT}Edit ~/.tmux.conf${R}\n"
    printf "    ${GREEN}nvimconfig${R}      ${TEXT}Edit ~/.config/nvim/init.lua${R}\n\n"

    printf "${D}  ─────────────────────────────────────────────${R}\n"
    printf "${D}  Type ${GREEN}shell-help${D} anytime to see this guide${R}\n\n"
}
