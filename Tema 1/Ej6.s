# Almacenar el máximo entre t0=8 y t1=12 en t2
.data
.text
.globl main
main:
    li t0, 8
    li t1, 12
    add t2, x0, t0
    blt t0, t1, assignm # if t0 < t1 then target
    li a0, 0
    li a7, 93
    ecall
    
assignm:
    add t2, x0, t1
    li a0, 0
    li a7, 93
    ecall