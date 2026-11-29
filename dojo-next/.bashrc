# dojo next
dojo() {
    if [ "$1" = "next" ]; then
        shift
        ~/dojo-next.sh "$@"
    fi
}
