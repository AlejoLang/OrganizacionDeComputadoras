.data
array: .word 4, 2, 7, 13, 5
total: .word 0

.text
main: 
    la t0, array
    li t1, 0
    li t2, 5

loop:
    beq t1, t2, end
    addi t1, t1, 1
    lw t4, 0(t0)
    add t3, t3, t4
    addi t0, t0, 4
    j loop 
end:
    la t4, total
    sw t3, 0(t4)

    li a0, 0
    li a7, 93
    ecall
