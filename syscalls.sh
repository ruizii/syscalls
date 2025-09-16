#!/bin/bash

RED="\e[31m"
RESET="\e[0m"

usage() {
    local executable="${0##*/}"

    echo -e "\nUsage:"
    echo -e "\t$executable <syscall>"
}

main() {
    if [[ "$#" -ne 1 ]]; then
        echo -e "${RED}[x]${RESET} Wrong number of arguments" >&2
        usage
        exit 1
    fi

    curl -s "https://api.syscall.sh/v1/syscalls/$1" | jq '.[] | select(.arch == "x64")'
}

main "$@"
