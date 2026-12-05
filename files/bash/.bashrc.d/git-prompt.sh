# 输出当前 git 分支；detached HEAD 时显示短 hash，非 git 目录输出为空
git_branch() {
    local branch_name
    branch_name=$(git branch --show-current 2>/dev/null)
    if [[ -n "$branch_name" ]]; then
        echo " ($branch_name)"
        return
    fi
    # detached HEAD：--show-current 输出为空，用短 hash 标记
    branch_name=$(git rev-parse --short HEAD 2>/dev/null) && echo " ($branch_name...)"
}

GREEN='\[\033[01;32m\]'
BLUE='\[\033[01;34m\]'
YELLOW='\[\033[01;33m\]'
RESET='\[\033[00m\]'

# 把分支段插到现有 PS1 的结尾 "$ " 之前；PS1 形状不符则静默跳过
_wire_git_prompt() {
    local tail='\$ '
    [[ $PS1 == *"$tail" ]] || return 1
    PS1="${PS1%"$tail"}${YELLOW}\$(git_branch)${RESET}\$ "
}
_wire_git_prompt

case "$TERM" in
    xterm*|rxvt*) PS1="\[\e]0;\u@\h: \w\a\]$PS1";;
esac
