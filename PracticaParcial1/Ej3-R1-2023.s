# Calcular el cuadrado de un entero positivo como suma consecutiva de impares
# SI n=3, 3^2 = 1 + 3 + 5 = 9
# a0 valor de n
# a1 cuadrado de n
.text
main:
    li a0, 1000
    jal cuad
    li a7, 93 
    ecall

cuad:
    li t0, 1
    j cuadloop

cuadloop:
    add a1, a1, t0
    addi t0, t0, 2
    addi t1, t1, 1
    beq t1, a0, endloop
    j cuadloop

endloop:
    ret
