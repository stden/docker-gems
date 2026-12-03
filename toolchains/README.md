# stden/toolchains

Compilers and interpreters in one image: C++, Java, JavaScript, Python, Go, Perl, PHP, Ruby.

## What you learn

You learn to run the code of several languages in one Docker container, without installing each one.

## Overview

This image runs the programs of several languages on a computer or in a CI job. It contains:

- GCC 15 (`g++`) for C++.
- OpenJDK 25 (`javac`, `java`) for Java.
- Node.js 22 for JavaScript.
- Python 3.14 (`python3`). The image has no `pip`.
- Perl 5.40, PHP 8.5 CLI, Ruby 3.3, and Go 1.26.
- Git 2.53, which reads the history of a repository.

The base image is `ubuntu:26.04`.
The image has the security updates of the base image at build time. The working directory is
`/workspace`. The default command starts Bash.

## Tags

| Tag | Meaning | Platform |
|-----|---------|----------|
| `latest` | Latest successful build from `main` | `linux/amd64` |

## Run the image

Mount the repository in `/workspace` and run the check script:

```bash
docker run --rm -v "$PWD":/workspace -w /workspace stden/toolchains \
  python3 --version
```
