.data
num: .word 10

.text
main:
    la t0, num
    lw a0, 0(t0)
    li a1, 0
    li a2, 1
    addi a0, a0, -2
    jal fib
    mv a0, a2
    li a7, 93
    ecall

fib:
    blt a0, x0, endfib
    addi a0, a0, -1
    mv a3, a2
    add a2, a2, a1
    mv a1, a3
    j fib

endfib:
    ret