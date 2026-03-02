
.globl _start

.section .vectors, "ax"
_start:
    j main

.section .text
main:
    # Inicialización del stack pointer
    la sp, _stack_end
    # Operaciones aritméticas básicas
    li a0, 15 # a0 = 15
    li a1, 7  # a1 = 7
    # Suma: a2 = a0 + a1
    add a2, a0, a1 # a2 = 22
    # Resta: a3 = a0 - a1
    sub a3, a0, a1 # a3 = 8
    # Operaciones lógicas
    and a4, a0, a1 # AND: 15 & 7 = 7
    or a5, a0, a1  # OR: 15 | 7 = 15
    xor a6, a0, a1 # XOR: 15 ^ 7 = 8
    mv a1, a0
    li a0, 10
    sub a2, x0, a0
