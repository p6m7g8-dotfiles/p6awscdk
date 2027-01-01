#!/bin/sh

main() {

    # The harness runs from the repo root; CI checks p6common out at ./p6common
    local mod_dir
    mod_dir="$(pwd)"

    local p6common_dir="$mod_dir/p6common"
    [ -d "$p6common_dir" ] || p6common_dir="$mod_dir/../p6common"

    . "$p6common_dir/lib/_bootstrap.sh"
    p6_bootstrap "$p6common_dir"

    . "$mod_dir/init.zsh"
    p6_bootstrap "$mod_dir"

    p6_test_setup "1"

    p6_test_start "p6awscdk"
    (
        p6_test_run "p6_awscdk_prompt_info"
        p6_test_assert_blank "$(p6_test_run_stderr)" "no stderr"
    )
    p6_test_finish

    p6_test_teardown
}

main "$@"
