#!/bin/bash

sed -E '
/^[[:space:]]*extern[[:space:]]+"C"[[:space:]]/{
    s/[[:space:]]+\*/*/g
    s/[[:space:]]+\(&/(\&/
    s/^([[:space:]]*)extern[[:space:]]+"C"[[:space:]]+(.*)\(&[[:space:]]*([A-Za-z_][A-Za-z0-9_]*)[[:space:]]*\)[[:space:]]*\((.*)\)[[:space:]]*;/\1auto\& \3 = *reinterpret_cast<\2(*)(\4)>(SYM_\3);/
}
' mikanos.hpp > mikanos_calls.cpp

awk '/^auto/ {printf " T %s$\n", $2}' mikanos_calls.cpp > mikanos_symbols.txt
nm -g ../../kernel/kernel.elf | grep -f mikanos_symbols.txt | awk '{printf "#define SYM_%s 0x%s\n", $3, $1}' > mikanos_symbols.hpp

cat mikanos_symbols.hpp mikanos_calls.cpp > libmikanos.cpp
