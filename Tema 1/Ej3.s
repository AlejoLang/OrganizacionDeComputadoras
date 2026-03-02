# Intercambiar los valores de t0 = 10 y t1 = 20 sin usar registros adicionales.

.data

.text
.globl main
main:
    li t0, 10
    li t1, 20
    add t1, t0, t1
    sub t0, t1, t0
    sub t1, t1, t0

    li a7, 93
    li a0, 0
    ecall