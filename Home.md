# Bourne shell compatible scripts.

Primary objective: group sh-compat scripts together, in sensible modules,
and provide for distribution mechanism.

Secondary objective: provide configuration and transpilation scripts, create
bash variants from sources, toggle features.

Topics to cover:

- Provisioning
- Versioning
- Packaging
- Testing
- Analysis
- Distribution

# Log (recent first)

- [2018-11-20] Favor standards beside Sh, ie. cpp, make, readline, m4,
  configure. Avoid locking into package (ie. bashisms). Maybe do evaluation and
  write up specs of one of those, for now have added main points of eval of th
  e `cpp` </doc/dev/pre-processor>.

- [2018-11-14] Made some more design points, working on tooling setup and docs
  structure a bit. Some initial design points:

  - Distribution using vanilla GIT. Composure has no help here. Maybe use VC
    abstraction (at some point).
  - Composure uses AST to store metadata. Using vars and naming conventions seems
    like a good alternative to me.
  - Provide a GIT (plus other modern SCM) framework for code versioning workflows

- TODO: Have a gander at <https://github.com/timurb/shell-test-frameworks>
- [2018-10-17] Committed intial "Home" doc.
- [2018-08-24] Shell history but better:

# Req'ments
1. record shell scripts like a bookmark collection
2. auto-determine dependencies and prerequisite settings (static analysis)
3. record execution and context, track when/where/what has run per user (for
   some selected subset of scripts)
4. assemble CLI tools from collection subsets (ie. by prefix, metadata, host, etc.)
5. distribute collection using existing code VCS
6. code client in shell or compiled distributable, provide server with REST.
   Wrap it up by providing containerized dist.

- Recent updates: [ChangeLog][7]
- Planning and progress: [Dev Docs][8]

# See also
- [Composure][1], 7 basic shell functions to rule them all: draft, revise and
  others to create new functions from the last shell history and use the Bash
  AST to store metadata. Distribution using vanilla GIT.

- [commandlinefu.com][2], like the now-defunct [alias.sh][3], share snippets
  (public only) with an online community.

- [Explainshell][4], an online and now/almost [CLI][5] tool too for getting all
  the manpage bits for a given shell invocation or pipeline.

- [client9/shlib][6], another random set of sh functions.

[1]: https://github.com/erichs/composure
[2]: https://www.commandlinefu.com/commands/browse
[3]: http://web.archive.org/web/*/alias.sh
[4]: https://explainshell.com
[5]: https://github.com/idank/explainshell/issues/4
[6]: https://github.com/client9/shlib

[7]: https://github.com/bvberkum/user-scripts/blob/r0.0/CHANGELOG.md

[8]: dev/main
