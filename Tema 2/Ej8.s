.text
main:
    li a0, 14
    li a1, 2
    jal max
    li a7, 93
    ecall
max:
    bge a0, a1, retu
    mv a0, a1
retu:
    ret