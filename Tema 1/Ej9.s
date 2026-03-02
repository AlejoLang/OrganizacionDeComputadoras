# Rotar el valor en t0=13 (1101) en 1 bit a la derecha (el bit que sale por la derecha entra por la izquierda)
.data
.text
.globl main
main:
    li t0, 13
    andi t1, t0, 1
    srli t0, t0, 1
    slli t1, t1, 3
    or t0, t0, t1
    mv a0, t0
    li a7, 1
    ecall
    li a0, 0
    li a7, 93
    ecall