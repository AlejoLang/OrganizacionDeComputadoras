.data
num1: .word 15
num2: .word 8
sum: .word 0
res: .word 0
mult: .word 0
divi: .word 0

.text
main:
    la t0, num1
    la t1, num2
    lw t2, 0(t0)
    lw t3, 0(t1)
    add t4, t2, t3
    sub t5, t2, t3
    mul t6, t2, t3
    div a0, t2, t3
    la t0, sum
    la t1, res
    la t2, mult
    la t3, divi
    sw t4, 0(t0)
    sw t5, 0(t1)
    sw t6, 0(t2)
    sw a0, 0(t3)

    li a0, 0
    li a7, 93
    ecall
