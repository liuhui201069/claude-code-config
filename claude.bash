# Bash completion for Claude Code CLI
# Source this file in your .bashrc:
#   source ~/.claude/completions/claude.bash

_claude_completions() {
    local cur prev words cword
    _init_completion || return

    # Build the command chain (skip the program name)
    local cmd_chain=""
    local i
    for (( i=1; i < cword; i++ )); do
        case "${words[i]}" in
            -*) ;; # skip flags
            *)  cmd_chain="${cmd_chain:+${cmd_chain} }${words[i]}" ;;
        esac
    done

    # Top-level options
    local top_opts="--add-dir --agent --agents --allow-dangerously-skip-permissions --allowedTools --allowed-tools --append-system-prompt --bare --betas --brief --chrome -c --continue --dangerously-skip-permissions -d --debug --debug-file --disable-slash-commands --disallowedTools --disallowed-tools --effort --fallback-model --file --fork-session --from-pr -h --help --ide --include-partial-messages --input-format --json-schema --max-budget-usd --mcp-config --mcp-debug --model -n --name --no-chrome --no-session-persistence --output-format --permission-mode --plugin-dir -p --print --replay-user-messages -r --resume --session-id --setting-sources --settings --strict-mcp-config --system-prompt --tmux --tools --verbose -v --version -w --worktree"

    # Top-level subcommands
    local top_cmds="agents auth auto-mode doctor install mcp plugin plugins setup-token update upgrade"

    case "$cmd_chain" in
        "mcp add")
            COMPREPLY=( $(compgen -W "--callback-port --client-id --client-secret -e --env -H --header -h --help -s --scope -t --transport" -- "$cur") )
            return
            ;;
        "mcp add-json")
            COMPREPLY=( $(compgen -W "--client-secret -h --help -s --scope" -- "$cur") )
            return
            ;;
        "mcp add-from-claude-desktop")
            COMPREPLY=( $(compgen -W "-h --help -s --scope" -- "$cur") )
            return
            ;;
        "mcp remove")
            COMPREPLY=( $(compgen -W "-h --help -s --scope" -- "$cur") )
            return
            ;;
        "mcp serve")
            COMPREPLY=( $(compgen -W "-d --debug -h --help --verbose" -- "$cur") )
            return
            ;;
        mcp*)
            COMPREPLY=( $(compgen -W "add add-from-claude-desktop add-json get help list remove reset-project-choices serve -h --help" -- "$cur") )
            return
            ;;
        "auth login")
            COMPREPLY=( $(compgen -W "--claudeai --console --email -h --help --sso" -- "$cur") )
            return
            ;;
        "auth status")
            COMPREPLY=( $(compgen -W "-h --help --json --text" -- "$cur") )
            return
            ;;
        "auth logout")
            COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
            return
            ;;
        auth*)
            COMPREPLY=( $(compgen -W "help login logout status -h --help" -- "$cur") )
            return
            ;;
        "auto-mode critique")
            COMPREPLY=( $(compgen -W "-h --help --model" -- "$cur") )
            return
            ;;
        "auto-mode config"|"auto-mode defaults")
            COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
            return
            ;;
        auto-mode*)
            COMPREPLY=( $(compgen -W "config critique defaults help -h --help" -- "$cur") )
            return
            ;;
        install*)
            COMPREPLY=( $(compgen -W "--force -h --help stable latest" -- "$cur") )
            return
            ;;
        agents*)
            COMPREPLY=( $(compgen -W "-h --help --setting-sources" -- "$cur") )
            return
            ;;
        "plugin marketplace add"|"plugins marketplace add")
            COMPREPLY=( $(compgen -W "-h --help --scope --sparse" -- "$cur") )
            return
            ;;
        "plugin marketplace list"|"plugins marketplace list")
            COMPREPLY=( $(compgen -W "-h --help --json" -- "$cur") )
            return
            ;;
        "plugin marketplace remove"|"plugins marketplace remove"|"plugin marketplace rm"|"plugins marketplace rm")
            COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
            return
            ;;
        "plugin marketplace update"|"plugins marketplace update")
            COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
            return
            ;;
        "plugin marketplace"|"plugins marketplace")
            COMPREPLY=( $(compgen -W "add help list remove rm update -h --help" -- "$cur") )
            return
            ;;
        "plugin install"|"plugins install"|"plugin i"|"plugins i")
            COMPREPLY=( $(compgen -W "-h --help -s --scope" -- "$cur") )
            return
            ;;
        "plugin uninstall"|"plugins uninstall"|"plugin remove"|"plugins remove")
            COMPREPLY=( $(compgen -W "-h --help --keep-data -s --scope" -- "$cur") )
            return
            ;;
        "plugin list"|"plugins list")
            COMPREPLY=( $(compgen -W "--available -h --help --json" -- "$cur") )
            return
            ;;
        "plugin disable"|"plugins disable")
            COMPREPLY=( $(compgen -W "-a --all -h --help -s --scope" -- "$cur") )
            return
            ;;
        "plugin enable"|"plugins enable")
            COMPREPLY=( $(compgen -W "-h --help -s --scope" -- "$cur") )
            return
            ;;
        "plugin update"|"plugins update")
            COMPREPLY=( $(compgen -W "-h --help -s --scope" -- "$cur") )
            return
            ;;
        "plugin validate"|"plugins validate")
            COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
            return
            ;;
        plugin*|plugins*)
            COMPREPLY=( $(compgen -W "disable enable help install i list marketplace uninstall remove update validate -h --help" -- "$cur") )
            return
            ;;
        update*|upgrade*)
            COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
            return
            ;;
        doctor*|setup-token*)
            COMPREPLY=( $(compgen -W "-h --help" -- "$cur") )
            return
            ;;
    esac

    # Handle option arguments that expect specific values
    case "$prev" in
        --effort)
            COMPREPLY=( $(compgen -W "low medium high max" -- "$cur") )
            return
            ;;
        --input-format)
            COMPREPLY=( $(compgen -W "text stream-json" -- "$cur") )
            return
            ;;
        --output-format)
            COMPREPLY=( $(compgen -W "text json stream-json" -- "$cur") )
            return
            ;;
        --permission-mode)
            COMPREPLY=( $(compgen -W "acceptEdits bypassPermissions default dontAsk plan auto" -- "$cur") )
            return
            ;;
        --model|--fallback-model)
            COMPREPLY=( $(compgen -W "sonnet opus haiku claude-opus-4-6 claude-sonnet-4-6 claude-haiku-4-5-20251001" -- "$cur") )
            return
            ;;
        --scope|-s)
            COMPREPLY=( $(compgen -W "local user project" -- "$cur") )
            return
            ;;
        --transport|-t)
            COMPREPLY=( $(compgen -W "stdio sse http" -- "$cur") )
            return
            ;;
        --setting-sources)
            COMPREPLY=( $(compgen -W "user project local" -- "$cur") )
            return
            ;;
        --debug-file|--mcp-config|--settings|--plugin-dir)
            _filedir
            return
            ;;
    esac

    # If current word starts with -, complete options; otherwise complete subcommands
    if [[ "$cur" == -* ]]; then
        COMPREPLY=( $(compgen -W "$top_opts" -- "$cur") )
    else
        COMPREPLY=( $(compgen -W "$top_cmds" -- "$cur") )
    fi
}

complete -F _claude_completions claude
