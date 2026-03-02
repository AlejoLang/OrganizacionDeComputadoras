# Dados los valores en t0 = 3, t1 = 5, y t2 = 7, calcular t3 = t0 + t1 + t2

.data

.text
.globl main
main:
    li t0, 3
    li t1, 5
    li t2, 7
    add t3, t0, t1
    add t3, t3, t2

    li a0, 0
    li a7, 93
    ecall