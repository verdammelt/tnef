# AGENTS.md

Guidance for coding agents (and humans) working on tnef. See also
[CODING_STANDARDS.md](CODING_STANDARDS.md).

## Maintenance policy

tnef is in **very deep maintenance**. The only acceptable changes are:

- **bug fixes**, and
- **upgrades to dependencies and the toolchain** (autotools, compilers,
  CI).

No refactors, new features, or drive-by cleanups, even when they look
easy. Every change costs the maintainer review time and risks regressions
in a parser of untrusted input. If a larger change would prevent a whole
class of bugs, mention it once and leave the decision to the maintainer.

## Bug fixes need an example file and a test

No fix without a regression test, and no test without an example file.

- Every bug fix, and especially every "this file doesn't unpack" report,
  needs an example `.tnef` file that reproduces the bug, so that a test
  can be written around it.
- Add the file to `tests/files/datafiles/` and add a test that fails
  before the fix and passes after it.
- Real `winmail.dat` files can contain private mail. Get the reporter's
  permission to publish the file, or ask for a sanitized one.
- When possible, prefer a small crafted file that triggers exactly the
  bug.
- If no example file can be obtained or crafted, the bug can't be fixed
  yet.

## Security issues

Treat suspected memory-safety bugs (out-of-bounds reads or writes,
overflows, path traversal) as **embargoed**:

- Don't describe them in public issues, PRs or commit messages until the
  maintainer has a fix ready and has decided on disclosure (advisory, CVE,
  release).
- Reproduce them with an AddressSanitizer build:
  `./configure CFLAGS="-g -O1 -fsanitize=address -fno-omit-frame-pointer"`.

## Build and test

```sh
autoreconf -i && ./configure && make check   # build and run the tests
make distcheck                               # what CI runs; run before a PR
```

- `configure.ac` uses `AM_MAINTAINER_MODE`, so after editing any
  `Makefile.am` or `configure.ac`, re-run `autoreconf && ./configure`.
  Otherwise stale Makefiles are used silently.
- Tests are shell scripts in `tests/cmdline` (command-line options) and
  `tests/files` (unpacking sample files). They compare output against
  `*.baseline` files.

## Every change

- Add a NEWS entry for user-visible changes, linking the issue or PR.
- Credit contributors and bug reporters in `AUTHORS` (see the sections
  there).
