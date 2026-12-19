# mkexef

A lightweight Bash utility for creating executable Bash script files and command files quickly.

## Overview

`mkexef` simplifies the process of creating executable files by automatically generating a Bash file with the appropriate shebang and execution permissions.

By default, it creates a `.sh` script file. It can also create command files without a file extension using the `-c` option.

Files are created in `$HOME/scripts` by default, but users can specify a custom destination or choose the current working directory.

## Features

- Create executable Bash script files (`.sh`)
- Create executable command files without file extensions
- Automatically add the Bash shebang (`#!/bin/bash`)
- Automatically assign execution permissions (`chmod +x`)
- Create files in a custom directory
- Create files in the current working directory
- Optionally open newly created files in Nano
- Prevent accidental overwriting of existing files

## Requirements

- Bash
- Linux or a Unix-like environment
- Nano (optional, required only when using `-L`)

## Installation

Clone the repository:

```bash
git clone https://github.com/JohnMawe/make-executable-file.git
```

Navigate into the project directory:

```bash
cd mkexef
```

Make the utility executable:

```bash
chmod +x mkexef
```

To use `mkexef` from anywhere in your terminal, place it in a directory included in your `$PATH`.

For example:

```bash
mkdir -p "$HOME/bin"
cp mkexef "$HOME/bin/"
```

Ensure `$HOME/bin` is included in your `PATH`.

## Usage

```bash
mkexef [OPTIONS] [FILENAME]
```

If no filename is provided, the utility prompts you to enter one.

If the filename is left empty, it uses `new_script_file` as the default.

### Options

| Option    | Description                                         |
|-----------|-----------------------------------------------------|
| `-c`      | Create a command file without the `.sh` extension.  |
| `-C`      | Create the file in the current working directory.   |
| `-d PATH` | Specify a destination directory.                    |
| `-L`      | Open the created file in Nano.                      |
| `-h`      | Display the help message.                           |

## Examples

### 1. Create a Bash script

```bash
mkexef backup
```

Creates:

```
~/scripts/backup.sh
```

### 2. Create a command file

```bash
mkexef -c backup
```

Creates:

```
~/scripts/backup
```

The command file has no `.sh` extension but remains an executable Bash file.

### 3. Create a script in the current directory

```bash
mkexef -C backup
```

Creates:

```
./backup.sh
```

### 4. Create a command file in the current directory

```bash
mkexef -c -C backup
```

Creates:

```
./backup
```

### 5. Specify a custom destination

```bash
mkexef -d "$HOME/tools" backup
```

Creates:

```
~/tools/backup.sh
```

### 6. Open the created file in Nano

```bash
mkexif -L backup
```

Creates the script and opens it in Nano.

Options can be combined:

```bash
mkexef -c -C -L backup
```

Creates a command file in the current directory and opens it in Nano.

## How It Works

When a file is created, `mkexef` automatically:

1. Determines the requested file type and destination.
2. Checks whether the filename already exists.
3. Creates the file with a Bash shebang:

   ```bash
   #!/bin/bash
   ```

4. Assigns execution permissions using `chmod +x`.
5. Optionally opens the file in Nano.

Existing files are not intentionally overwritten.

## Notes

- Script files use the `.sh` extension by default.
- Command files are Bash scripts without a file extension.
- The `-C` and `-d` options cannot be used together.
- Both file types can be executed directly when their directory is accessible and executable.
