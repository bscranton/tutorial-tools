#!/bin/sh
set -eu

target=""
copyfrom=""

usage() {
    echo "Usage: $0 [-c copyfrom] projectname" >&2
    exit 1
}

while getopts ":c:" opt; do
    case "$opt" in
        c)
            copyfrom="$OPTARG"
            ;;
        :)
            echo "-$OPTARG requires an argument" >&2
            usage
            ;;
        \?)
            echo "Invalid option -$OPTARG" >&2
            usage
            ;;
    esac
done

shift $((OPTIND - 1))
if [ $# -lt 1 ]; then
    echo "Project name is required" >&2
    usage
fi

target="$1"
shift

if [ -z "$target" ]; then
    echo "Missing project name parameter" >&2
    usage
fi

if [ -d "$target" ]; then
    echo "$target already exists."
    exit 1
fi

if [ -n "$copyfrom" ]; then
    if [ ! -e "$copyfrom" ]; then
        echo "Project to copy from doesn't exist"
        usage
    fi
    cd "$copyfrom"
    make clean
    cd ..
    cp -R "$copyfrom" "$target"
    mv "$target/$copyfrom.c" "$target/$target.c"
    sed 's/'"$copyfrom.c"'/'"$target.c"'/g' "$copyfrom/Makefile" > "$target/Makefile"
    sed 's/'"$copyfrom.c"'/'"$target.c"'/g' "$copyfrom/Makefile.w32" > "$target/Makefile.w32"
else
    mkdir "$target"
    sed 's/main\.c/'"$target.c"'/g' "Makefile.example" > "$target/Makefile"
    sed 's/main\.c/'"$target.c"'/g' "Makefile.w32.example" > "$target/Makefile.w32"
    cp skel.c "$target/$target.c"
fi

