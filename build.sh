#!/usr/bin/env bash

set -euo pipefail

docker_started_by_script=0

cleanup() {
    local exit_code=$?
    trap - EXIT

    if (( docker_started_by_script )); then
        echo "Stopping Docker daemon..."
        if ! sudo systemctl stop docker; then
            echo "Error: failed to stop the Docker daemon." >&2
            if (( exit_code == 0 )); then
                exit_code=1
            fi
        fi
    fi

    exit "$exit_code"
}
trap cleanup EXIT

if ! docker info >/dev/null 2>&1; then
    echo "Docker daemon is not running; starting it..."
    sudo systemctl start docker
    docker_started_by_script=1

    for _ in {1..30}; do
        if docker info >/dev/null 2>&1; then
            break
        fi
        sleep 1
    done

    if ! docker info >/dev/null 2>&1; then
        echo "Error: Docker daemon did not become available." >&2
        exit 1
    fi
fi

docker build -t latex .
docker run --rm -i -v "$PWD":/data latex sh -c \
    "pdflatex Priyansh_Modi_Resume.tex && pdftoppm -r 150 -png -singlefile Priyansh_Modi_Resume.pdf preview"
