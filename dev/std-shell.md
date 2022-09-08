# 'Standard' shell


`std:argv`
```bash
  <testargs> || {
        <parse and amend argv, or set defaults>
        set -- ...
  } || return <irrecoverable status>
```

std:term [0] [1] [2] [...]
std:fail <Status-Code> <>
std:error <Status-Code>
std:err <Header> <Message> <Exit-if-...?>
std:v -> std:verbose <Numeric-Verbosity-Level>
