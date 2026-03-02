.data
num: .word 10

.text
main:
    la t0, num
    lw t1, 0(t0)
    li t2, 0

for:
    beq t2, t1, end
    add a0, x0, t2
    li a7, 1
    ecall
    addi t2, t2, 1
    j for
end:
    li a0, 0
    li a7, 93
    ecall
