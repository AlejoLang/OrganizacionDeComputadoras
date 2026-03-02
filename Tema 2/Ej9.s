.data
num: .word 10

.text
main:
    la t0, num
    lw a0, 0(t0)
    li a1, 1
    li a2, 1
    jal fact
    mv a1, a0
    li a7, 93
    ecall

fact:
    bgt a2, a0, endfact
    mul a1, a1, a2
    addi a2, a2, 1 
    j fact

endfact:
    ret