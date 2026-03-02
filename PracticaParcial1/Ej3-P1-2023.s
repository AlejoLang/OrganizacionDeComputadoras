# Encontrar la potencia de 2 mas proxima a n
# Si n = 12, 2^3 = 8, 2^4 = 16 => x = 3
.text 
main:
    li a0, 48
    li a1, 0
    li a2, 1
    jal calpot
    li a7, 93
    ecall

calpot:
    bgt a2, a0, checklast
    slli a2, a2, 1
    addi a1, a1, 1
    j calpot

checklast:
    srli t0, a2, 1
    sub t1, a0, t0
    sub t2, a2, a0
    bge t2, t1, uselast
    ret

uselast:
    addi a1, a1, -1
    ret
