# xtool — legacy ARMv7 fork

This is a fork of [xtool-org/xtool](https://github.com/xtool-org/xtool).
The `legacy-armv7` branch adds a command for building CMake objects for
older iOS targets.

## Build ARMv7 objects

Build this branch with `swift build --product xtool` (Swift 6.2+). The binary
is at `.build/debug/xtool`.

Run from a CMake project with an `ios-armv7` configure and build preset:

```sh
xtool dev build-armv7
```

Use `--preset <name>` to select another preset. The project’s CMake toolchain
chooses the compiler and SDK. This command does not install the SDK, package
an app, or sign anything.

## Using upstream xtool

For the standard SwiftPM app workflow, see the installation guides for
[Linux and WSL](https://xtool.sh/documentation/xtooldocs/installation-linux)
and [macOS](https://xtool.sh/documentation/xtooldocs/installation-macos),
or start with the [first-app tutorial](https://xtool.sh/tutorials/xtooldocs/first-app).
`xtool --help` lists the available commands.
