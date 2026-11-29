# dojo next
dojo() {
    if [ "$1" = "next" ]; then
        shift
        ~/scripts/dojo-next.sh "$@"
    else
        command dojo "$@"
    fi
}
