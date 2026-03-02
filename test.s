.data
arreglo: .word 10, 20, 30, 40, 50

.text
main:
    la t0, arreglo
    li t1, 2
    addi t2, t1, 2
    add t3, t0, t2
    lw a0, 0(t3)