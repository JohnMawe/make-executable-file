# make-executable-file (mkexef)

# Creates executable Bash script files or command files.
# By default creates executable file at $HOME/scripts.

#!/bin/bash

launch=false
command_file=false
current_dir=false
default_dir="$HOME/scripts"

# Launch Nano editor
launch_editor() {
    echo "Launching nano text editor..."
    nano "$1" || return 1
}

# Display help
show_help() {
    cat <<EOF
Usage: mkexef.sh [OPTIONS] [FILENAME]

Creates executable Bash script files (.sh) by default.

Options:
  -c         Create a command file without .sh extension
  -C         Create file in the current working directory
  -d PATH    Specify destination directory
  -L         Launch file in Nano text editor
  -h         Display this help message

Examples:
  ./mkexef.sh backup
  ./mkexef.sh -c backup
  ./mkexef.sh -C backup
  ./mkexef.sh -c -C backup
  ./mkexef.sh -d /path/to/scripts backup
  ./mkexef.sh -L backup

EOF
}

# Parse command-line options
while getopts ":d:LhcC" option; do
    case "$option" in
        d)
            scriptDIR="$OPTARG"
            ;;
        L)
            launch=true
            ;;
        c)
            command_file=true
            ;;
        C)
            current_dir=true
            ;;
        h)
            show_help
            exit 0
            ;;
        :)
            echo "Error: -$OPTARG requires an argument." >&2
            exit 1
            ;;
        \?)
            echo "Error: Invalid option -$OPTARG" >&2
            show_help
            exit 1
            ;;
    esac
done

# Remove processed options
shift $((OPTIND - 1))

# Check remaining arguments
if [[ $# -gt 1 ]]; then
    echo "Error: Only one filename is allowed." >&2
    exit 1
fi

# Determine destination directory
if [[ "$current_dir" == true && -n "$scriptDIR" ]]; then
    echo "Error: -C and -d cannot be used together." >&2
    exit 1

elif [[ "$current_dir" == true ]]; then
    scriptDIR="$PWD"

elif [[ -z "$scriptDIR" ]]; then
    scriptDIR="$default_dir"
fi

# Get filename
filename="${1:-}"

if [[ -z "$filename" ]]; then
    read -r -p "Enter file name: " filename || exit 1
fi

if [[ -z "$filename" ]]; then
    filename="new_script_file"
fi

# Validate filename
if [[ "$filename" == */* || "$filename" == "." || "$filename" == ".." ]]; then
    echo "Error: Enter a valid filename without directory paths." >&2
    exit 1
fi

# Determine file extension
if [[ "$command_file" == true ]]; then
    filename="${filename%.sh}"
else
    filename="${filename%.sh}.sh"
fi

# Create destination directory
mkdir -p "$scriptDIR" || {
    echo "Error: Could not create directory: $scriptDIR" >&2
    exit 1
}

file_path="$scriptDIR/$filename"

# Check filename availability
while [[ -e "$file_path" ]]; do
    echo "WARNING! '$filename' already exists." >&2

    read -r -p "Enter another filename: " filename || exit 1

    if [[ -z "$filename" ]]; then
        echo "Error: Filename cannot be empty." >&2
        continue
    fi

    if [[ "$filename" == */* || "$filename" == "." || "$filename" == ".." ]]; then
        echo "Error: Invalid filename." >&2
        continue
    fi

    if [[ "$command_file" == true ]]; then
        filename="${filename%.sh}"
    else
        filename="${filename%.sh}.sh"
    fi

    file_path="$scriptDIR/$filename"
done

# Create file without overwriting existing files
(
    set -o noclobber
    printf '#!/bin/bash\n\n' > "$file_path"
) || {
    echo "Error: Could not create file." >&2
    exit 1
}

# Enable execution permissions
chmod +x "$file_path" || {
    echo "Error: Could not set execution permissions." >&2
    exit 1
}

echo "Created $filename at $scriptDIR"

# Optionally launch Nano
if [[ "$launch" == true ]]; then
    launch_editor "$file_path" || exit 1
fi
