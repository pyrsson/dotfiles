function cw --description "cd to another git worktree"
    argparse n/next p/prev h/help -- $argv; or return 1
    if set -q _flag_help
        echo "usage: cw [name]    pick a worktree (fzf) or jump to one by branch/dir name"
        echo "       cw -n | -p   cycle to the next/previous worktree"
        return 0
    end

    set -l top (git rev-parse --show-toplevel 2>/dev/null)
    or begin
        echo "cw: not in a git repository" >&2
        return 1
    end
    set -l prefix (git rev-parse --show-prefix)

    set -l entries (__cw_list)
    set -l names
    set -l paths
    for e in $entries
        set -l parts (string split -m1 \t -- $e)
        set -a names $parts[1]
        set -a paths $parts[2]
    end

    set -l count (count $paths)
    if test $count -lt 2
        echo "cw: no other worktrees" >&2
        return 1
    end
    set -l cur (contains -i -- $top $paths); or set cur 1

    set -l target
    if set -q _flag_next
        set target $paths[(math "$cur % $count + 1")]
    else if set -q _flag_prev
        set target $paths[(math "($cur + $count - 2) % $count + 1")]
    else
        set -l matches
        if set -q argv[1]
            for i in (seq $count)
                if test "$names[$i]" = "$argv[1]"; or test (path basename -- $paths[$i]) = "$argv[1]"
                    set matches $paths[$i]
                    break
                end
                string match -q -- "*$argv[1]*" $names[$i] $paths[$i]; and set -a matches $paths[$i]
            end
        end

        if test (count $matches) -eq 1
            set target $matches[1]
        else
            set -l others
            for i in (seq $count)
                test $i -ne $cur; and set -a others $entries[$i]
            end
            set -l choice (printf '%s\n' $others | fzf --height 40% --reverse \
                --delimiter \t --query "$argv[1]" --select-1 --exit-0 \
                --preview 'git -C {2} -c color.status=always status -sb; echo; git -C {2} log --oneline --color=always -15')
            or return 1
            set target (string split -m1 \t -- $choice)[2]
        end
    end

    if test -n "$prefix" -a -d "$target/$prefix"
        cd "$target/$prefix"
    else
        cd "$target"
    end
end
