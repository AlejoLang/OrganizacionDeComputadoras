.data
num1: .word 32
num2: .word 21
mayor: .word 0

.text
main:
    la t0, num1
    lw t1, 0(t0)
    la t0, num2
    lw t2, 0(t0)
    la t0, mayor
    add t3, x0, t1
    blt t1, t2, camb
    sw t3, (t0)
    j end

camb:
    add t3, x0, t2
    sw t3, 0(t0)
    j end

end:
    li a0, 0
    li a7, 93
    ecall
