#!/bin/bash

sed -n -E '
/^[[:space:]]+[^;]+;/{
    s/^[[:space:]]+//g
    s/[A-Za-z_][A-Za-z0-9_]*[[:space:]\*]+([A-Za-z_][A-Za-z0-9_]*).*;/ T \1$/
    p
}
' mikanos.h > mikanos_symbols.txt

cat << EOF > funcall.asm
bits 64
section .text

%macro define_funcall 2
global %1
%1:
    mov rax, %2
    jmp rax
%endmacro

EOF

nm -g "$1" | grep -f mikanos_symbols.txt | awk '{printf "define_funcall %s, 0x%s\n", $3, $1}' >> funcall.asm
