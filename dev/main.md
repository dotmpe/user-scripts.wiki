# Main Dev Doc

- Design in main doc still ongoing.

-


- Immediate objectives:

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

2018-10-17

## Static analysis

2018-11-14

Objectives:
- Find prerequisite commands (possibly resolve some vars like '$ggrep' etc.)
- Trace variable usage (possibly handle compound AST words, ie. "dynamic" Id's)
- Analyze routine complexity, gather other stats.

### bashlex
idank/bashlex (Python, used by explainshell.com) was less than satisfactory on
larger routines and complex scripts

### shellcheck
shellcheck (Haskell) does a nice job, looks like I have not written anything it
could not parse. But what libs does it use and does it have an API to the AST.

<https://github.com/koalaman/shellcheck/blob/master/ShellCheck.cabal>
It does expose stuff but I don't know Haskell.

### bash-parser
another promising canidate was the NPM package bash-parser [2018-04-23] But
open issues are:

- Here-doc implementation <https://github.com/vorpaljs/bash-parser/issues/52>
- Sub-shell nesting ``dirname "$(dirname "$(dirname "$1")")"``

Need to learn Bison. If above issues are solved and I can see how then I think
other blocking issues would be minor.

### Oil
An ambitious project, that takes the success of the Unix shell at heart.

Python based. Provides an AST for shell script (and much more), that was easily
extended with an initial CLI
<https://github.com/bvberkum/oil/tree/feature/ast-visitor-cli>

Based initial project skeleton setup somewhat on that from Oil as well.

### TODO
* TODO: https://github.com/ok-borg/borg


## Code formatting

### Formatting
Shellcheck is used to keep common issues out, but it by default is rather
zealous. The following directives should be disabled globally (using
``SHELCHECK_OPTS`` env), while [other issues can be disabled locally or per file](1).

#include-literal: tools/init.. env..

[1]: https://github.com/koalaman/shellcheck/wiki/Ignore
