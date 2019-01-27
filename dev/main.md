# Main Dev Doc

- Design in main doc still ongoing.
- Probably consolidate all CI/CD and shell script dev related logs into
  github.com/user-tools/user-scripts/wiki.

- Immediate dev objectives:

- record script body under ID (using some key/value store CLI client)
- record script executions (idem ditto)

* Bourne shell compatible dist. But building all dev/build components out of
  Bash, Dash compat.

## Status

- Initial project setup, slightly unorganized docs
- Code still in other repos, looking at dev and [ci](ci) setup.

## Overview

- [tasks](/todo.txt), .done.txt
- ``test/*.sh`` to maintain project for now
- ``build/*.sh`` later for env init, profile
- ``src/sh`` for source
- ``dist/sh`` etc. perhaps

- [[Static Analysis]]

## Code formatting

### Formatting
Shellcheck is used to keep common issues out, but it by default is rather
zealous. The following directives should be disabled globally (using
``SHELCHECK_OPTS`` env), while [other issues can be disabled locally or per file](1).

### Transliterations
A type of pre-processing (static processing) on scripts but with (in case of
+U_s) limited rewritten parts. Ie. like Bats preprocess.

###
- Includes some dynamic c
- Dynamic evaluation for sets of functions first used for std-stack.


#include-literal: tools/init.. env..

[1]: https://github.com/koalaman/shellcheck/wiki/Ignore
