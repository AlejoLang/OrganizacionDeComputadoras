# Calcular t2 = t0 * t1 usando sumas repetidas. (t0 = 4 y t1= 3)
.data

.text
.globl main
main:
    li t0, 4
    li t1, 3
    li t2, 0
loop:
    add t2, t2, t0
    add t1, t1, -1
    bnez t1, loop

    add a0, x0, t2
    li a7, 93
    ecall