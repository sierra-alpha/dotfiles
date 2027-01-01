if status is-interactive
    # Setup my stuff
    if [ -e ~/.config/fish/functions/sa-fish-bootstrap.fish ]
        sa-fish-bootstrap
    end

    # I like vi key bindings
    fish_vi_key_bindings

    # Run a work config file if it exists
    test -e ~/.work_fish.config && source ~/.work_fish.config

    # Define a fish function to run hooks on prompt, should ideally be backgrounded and disowned.
    function fish_prompt_hooks
        if type work_prompt_hooks >/dev/null 2>&1
            work_prompt_hooks
        end
    end
end

fish_add_path ~/.local/bin

# Go's bin directory, where `go install` puts binaries: $GOPATH/bin when GOPATH
# is set, ~/go/bin otherwise. Does not call `go`, and is skipped when the
# directory does not exist.
begin
    set -l go_bin ~/go/bin
    if test -n "$GOPATH[1]"
        set go_bin $GOPATH[1]/bin
    end
    test -d $go_bin; and fish_add_path $go_bin
end

if test $TERM = "dumb"
    function fish_prompt
        echo "\$ "
    end
end

# Created by `pipx` on 2025-04-06 04:49:36
set PATH $PATH /home/shaun/.local/bin

alias assume="source (brew --prefix)/bin/assume.fish"
