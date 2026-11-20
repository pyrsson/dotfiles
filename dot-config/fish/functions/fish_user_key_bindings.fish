function fish_user_key_bindings
    for mode in default insert
        bind -M $mode ctrl-alt-n 'cw -n; commandline -f repaint'
        bind -M $mode ctrl-alt-p 'cw -p; commandline -f repaint'
    end
end
