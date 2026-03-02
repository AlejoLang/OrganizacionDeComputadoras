.data 
num: .word 10

.text
main:
    la t0, num
    lw t1, (t0)
    li t2, 0

while:
    beq t1, t2, end
    add a0, x0, t1
    li a7, 1
    ecall
    addi t1, t1, -1
    j while

end:
    li a0, 0
    li a7, 93
    ecall
