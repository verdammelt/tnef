# Coding standards

tnef is in deep maintenance (see [AGENTS.md](AGENTS.md)), so changes
should be small and look like the code around them.

## C style

Match the surrounding code. In general:

- 4-space indentation, spaces not tabs.
- The return type goes on its own line, with the function name starting
  in column 0.
- Opening braces go on their own line.
- Use `/* ... */` comments.
- New source files start with the GPL header used by the existing files.
- Reuse the existing helpers instead of adding new ones:
  - the allocation macros in `alloc.h` (`CHECKED_XMALLOC`,
    `CHECKED_XCALLOC`, `..._ADDNULL`), which check for overflow and apply
    the `--maxsize` limit
  - `GETINT16`/`GETINT32` in `util.h` for reading little-endian integers
  - `unicode_to_utf8` for UTF-16 strings

## Handling untrusted input

Everything read from a TNEF file is hostile input, and most past security
fixes came from breaking these rules:

- **Check before you read.** Before every read from a buffer, check that
  the offset plus the size you're reading fits within the buffer's
  length (`CHECKINT16`/`CHECKINT32` before `GETINT16`/`GETINT32`).
- **Keep the offset within the buffer.** After advancing an offset, make
  sure it is still within the buffer before using it. Remaining-length
  calculations use unsigned sizes, which wrap around instead of going
  negative.
- **Never assume strings are NUL-terminated.** Copy them with an explicit
  length into a buffer allocated with room for a terminator (the
  `_ADDNULL` allocation macros).
- **Check sizes for overflow** before allocating. The `CHECKED_` allocation
  macros do this for you.
- Don't use `assert()` to validate input data; see issue #59.
- Filenames from the file go through `munge_fname` (`path.c`) before
  touching the filesystem.

## Tests

- Every bug fix comes with a regression test and an example file; see
  [AGENTS.md](AGENTS.md).
- Tests in `tests/files` unpack `datafiles/<name>.tnef`. They compare
  tnef's debug output with `baselines/<name>.baseline`, and each extracted
  file listed in `datafiles/<name>.list` with `baselines/<file>.baseline`.
- Tests in `tests/cmdline` exercise command-line options and compare their
  output with `<name>.baseline`.
- New test, data and baseline files must also be added to `EXTRA_DIST` or
  `TESTS` in the matching `Makefile.am`, or `make distcheck` will fail.
