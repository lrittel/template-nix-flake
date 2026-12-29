# Runs every check.
[group("test")]
check: run-tests

[group("test")]
clean-test-projects:
    find test -path "*/files" -exec rm -rf \{\} \+ || true

# Makes a test project its own repository. `use flake` only sees files that Git
# tracks, and this repository ignores the test projects.
[group("test")]
_track-test-project name:
    git -C "test/{{ name }}/files" init --quiet
    git -C "test/{{ name }}/files" add .

[group("test")]
[positional-arguments]
_create-test-project name *EXTRA_ARGS:
    mkdir -p "test/{{ name }}/files"

    shift && \
        copier copy . "test/{{ name }}/files" --trust --defaults \
            "$@"

    just _track-test-project "{{ name }}"
    test ! -f "test/{{ name }}/files/.envrc" || direnv allow "test/{{ name }}/files"

[group("test")]
create-test-projects: clean-test-projects
    mkdir -p test

    # Without packages
    just _create-test-project without-packages \
        --data packages=""

    # With packages
    just _create-test-project with-packages \
        --data packages="cowsay"

    # App only
    just _create-test-project app-only \
        --data add_devshell=false \
        --data add_app=true

    # Everything
    just _create-test-project all-features \
        --data add_package=true \
        --data add_app=true \
        --data use_github_workflow=true \
        --data add_lfs=true \
        --data lfs_patterns="*.bin"

    # Via nix run
    nix run "." -- copy test/nix-run/files --trust --defaults \
        --data packages="cowsay"
    just _track-test-project nix-run
    direnv allow test/nix-run/files

[group("test")]
_run-test name:
    #!/usr/bin/env bash
    set -euxo pipefail

    test_dir="$(realpath "test/{{ name }}")"
    test_script="$(realpath "$test_dir/run_test.sh")"

    # cd to control the directory that gets mounted into the Docker container.
    cd "$test_dir/files"

    if [ -x "$test_script" ]; then
        echo "running $test_script ..."
        # Avoid infinite recursion in case of bugs.
        export JUSTFILE_CEILING="$test_dir"
        direnv exec "." "$test_script"
        echo "$test_script done"
    else
        echo "$test_script does not exist, skipping tests for \"{{ name }}\""
    fi

[group("test")]
run-tests: \
        clean-test-projects \
        create-test-projects
    #!/usr/bin/env bash
    set -euxo pipefail

    for d in test/*; do
        just _run-test "$(basename "$d")"
    done

