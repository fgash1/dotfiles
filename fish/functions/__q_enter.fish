function __q_enter
    set -l line (commandline)
    set -l first (string split -f1 ' ' -- $line)

    if not string match -qr '^[A-Z]' -- $line
        or string match -q '*=*' -- $first
        or type -q -- $first
        or test -e "$first"
        commandline -f execute
        return
    end

    set -l answer
    if not set -q q_anthropic_key
        set answer 'No API key, run: read -sU q_anthropic_key'
    else
        set -l os (uname -sr)
        if test -r /etc/os-release
            set os (string match -rg '^PRETTY_NAME="?([^"]*)' </etc/os-release)" ($os)"
        end
        set -l prompt "OS: $os" "Shell: fish" "Date: "(date '+%A %Y-%m-%d %H:%M %Z') "Working directory: $PWD" \
            "Recent commands (newest first):" (history -n 10) "" "Question: $line"

        # aichat reads stdin when it is not a tty, which would hang inside a key binding
        set answer (CLAUDE_API_KEY=$q_anthropic_key aichat -S -r shellqa -- (string join \n -- $prompt) </dev/null 2>&1 | string collect)
        set answer (string replace -ra '(?s)<think>.*?</think>\s*' '' -- "$answer" | string trim)
    end

    set -l cmd (string split -f1 ' ' -- $answer[1])
    if test (count $answer) -eq 1; and type -q -- $cmd
        commandline -r -- $answer
        commandline -f end-of-line
    else
        __fish_echo printf '%s\n' $answer
        commandline -r ''
    end
end
