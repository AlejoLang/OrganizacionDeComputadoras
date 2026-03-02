# Calcular el valor absoluto de t0 = -42 y guardarlo en t1.
.data

.text
.globl main
main:
    li t0, -42
    bltz t0, change

    add a0, x0, t1
    li a7, 93
    ecall
change:
    addi t1, t0, -1
    xori t1, t1, -1
    
