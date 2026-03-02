# Determinar si el valor de t0=6 es par o no (guardar en t1 1 si es par o 0 si es impar)
.data
.text
.globl main
main:
    li t0, 6
    andi t1, t0, 1
    xori t1, t1, 1
    mv a0, t1
    li a7, 1
    ecall
    li a0, 0
    li a7, 93
    ecall
