.globl _start
.section .vectors, "ax"

_start:
    j main

.section .data
input: .word 45, 60, 22, 53, -1
threshold: .word 50
result: .word 0

.section .text
main:
    la s0, input
    la s1, threshold
    la s2, result
    lw a0, 0(s1)
    j loop
loop:
    bgt x0, t1, end # if x0 > t0 then end
    lw t1, 0(s0) 
    bgt t1, a0, res # if t1 > a0 then target
    addi s0, s0, 4
    j loop

res:
    li a1, 1
    sw a1, 0(s2) 
    j end

end:

