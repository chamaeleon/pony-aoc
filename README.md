# Overview

This a repository of [Pony](https://www.ponylang.io/) solutions to
[Advent of Code](https://adventofcode.com/) problems.

# Compilation

```bash
corral run -- ponyc
```
or simply
```bash
ponyc
```

# Usage

Input data files need to be placed in a directory structure that
looks like

```plain
input/
    2026/
        day01.txt
        day02.txt
```

After compilation simply run `pony-aoc` (or `pony-aoc.exe` on Windows).

# Requirements

Currently no external dependencies are required to be downloaded, only
the Pony compiler and optionally corral for building (without any
depdenccies being involved, a simple `ponyc` will suffice).
