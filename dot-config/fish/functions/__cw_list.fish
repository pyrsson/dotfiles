function __cw_list --description "List non-bare git worktrees as name<TAB>path"
    set -l path
    set -l name
    for line in (git worktree list --porcelain 2>/dev/null) ''
        switch $line
            case 'worktree *'
                set path (string sub -s 10 -- $line)
                set name (path basename -- $path)
            case 'branch *'
                set name (string replace -- 'branch refs/heads/' '' $line)
            case bare
                set path ''
            case ''
                test -n "$path"; and printf '%s\t%s\n' $name $path
                set path ''
        end
    end
end
