AUTO_VENV_LAST_DIR=""

# PROMPT_COMMAND 钩子：目录树里有 .venv 就自动激活，离开就清理
auto_venv() {
    # 目录没变就不处理，保证手动 deactivate 不被撤销
    if [[ "$PWD" == "$AUTO_VENV_LAST_DIR" ]]; then
        return
    fi
    AUTO_VENV_LAST_DIR="$PWD"

    # 裸 source activate 不会清 AUTO_VENV，靠失配检测归类为手动
    if [[ -n "$VIRTUAL_ENV" && "${AUTO_VENV:-}" != "$VIRTUAL_ENV" ]]; then
        return
    fi
    if [[ -n "$VIRTUAL_ENV" && "$VIRTUAL_ENV" -ef "${PWD}/.venv" ]]; then
        return
    fi

    local dir="$PWD"
    while [[ "$dir" != "/" ]]; do
        if [[ -f "$dir/.venv/bin/activate" ]]; then
            source "$dir/.venv/bin/activate"
            AUTO_VENV="$VIRTUAL_ENV"
            return
        fi
        dir=$(dirname "$dir")
    done

    if [[ -n "$VIRTUAL_ENV" ]]; then
        deactivate
        unset AUTO_VENV
    fi
}
PROMPT_COMMAND="auto_venv${PROMPT_COMMAND:+;$PROMPT_COMMAND}"

# 手动激活指定路径的虚拟环境，之后钩子不再自动切换
use_venv() {
    local target
    target=$(realpath -e "$1" 2>/dev/null) || {
        echo "use_venv: $1 不存在" >&2
        return 1
    }
    if [[ ! -f "$target/bin/activate" ]]; then
        echo "use_venv: $target 不是有效的虚拟环境" >&2
        return 1
    fi
    source "$target/bin/activate"
    unset AUTO_VENV
}
