.data
    msg: .ascii "\n"
.text
.globl main
main:
    li t0, 10
    li t1, 0
loop:
    beq t0, t1, end
    mv a0, t1
    li a7, 1
    ecall
    addi t1, t1, 1
    j loop 
end:
    li a0, 0
    li a7, 93
    ecall