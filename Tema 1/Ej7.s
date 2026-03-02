# Contar cuantos bits estan en 1 en t0 = 21 (10101) y guardar el resultado en t1

.data
.text
.globl main
main:
    li t0, 21
    li t1, 0
    li t3, 32 # bits del registro

loop:
    beq x0, t3, end
    andi t2, t0, 1
    add t1, t1, t2
    srli t0, t0, 1
    addi t3, t3, -1
    j loop
end:
    mv a0, t1
    li a7, 1
    ecall
    li a0, 0
    li a7, 93
    ecall
