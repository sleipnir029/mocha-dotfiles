# ─── Conda Integration ───────────────────────────────
# NOTE: The block below is a TEMPLATE. Run `conda init zsh` on your machine
# to regenerate the correct init block for your conda installation path.

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$("$HOME/miniforge3/bin/conda" 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "$HOME/miniforge3/etc/profile.d/conda.sh" ]; then
        . "$HOME/miniforge3/etc/profile.d/conda.sh"
    else
        export PATH="$HOME/miniforge3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# Conda aliases
alias ca="conda activate"
alias cda="conda deactivate"
alias cel="conda env list"
alias cec="conda create -n"
alias ci="conda install"
