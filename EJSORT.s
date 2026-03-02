#Ordenar un grupo de 20 elementos empezando en 0x10010000
.data
v: .word 23, 45, 6546, 23, 656, 23, 1, 65, 86, 546, 34, 868, 567, 240, 796, 67, 98, 45, 84, 12

.text
.equ vecStart,       0x10010000
.equ vecSize,      19

main:
    li a0, 0x10010000
    li t0, 19
    li t1, 4
    mul t0, t0, t1
    add a1, a0, t0
    jal quicksort
    li a7, 93
    ecall

# Recibe en a0 y direcciones iniciales y finales e intercambia los elementos en relacion a un pivote
# El pivote es el elemento en la direccion final
# Retorna la direccion del pivote una vez ordenado
divide:
    lw t0, 0(a1) # t0 guarda el pivote
    mv t1, a0 # t1 guarda el iterador principal
    addi t2, a0, -4 # t2 guarda el iterador para el intercambio
    j divideLoop

divideLoop:
    bge t1, a1, endDiv # Una vez que se itero toda la seccion se retorna
    lw t3, 0(t1) # Se carga el valor del iterador
    bgt t0, t3, swap # Si el valor en el iterador es menor que el pivote, se intercambia
    addi t1, t1, 4 # i + 1
    j divideLoop

swap:
    addi t2, t2, 4
    lw t4, 0(t2)
    sw t3, 0(t2)
    sw t4, 0(t1)
    addi t1, t1, 4
    j divideLoop

endDiv:
    # Se intercambia primero el pivote que sigue en la posicion final
    addi t2, t2, 4
    lw t4, 0(t2)
    sw t0, 0(t2)
    sw t4, 0(a1)
    mv  a0, t2
    ret
    

# Ordena un vector
# Recibe en a0 la direccion inicial y en a1 la final
quicksort:
    bgt a0, a1, endqs
    addi sp, sp, -12
    sw ra, 8(sp)
    sw a1, 4(sp)
    sw a0 0(sp)
    jal divide
    mv a1, a0
    lw a0, 0(sp)
    sw a1, 0(sp)
    addi a1, a1, -4
    jal quicksort
    lw a0, 0(sp)
    lw a1, 4(sp)
    addi sp, sp, 8
    addi a0, a0, 4
    jal quicksort
    lw ra, 0(sp)
    addi sp, sp, 4
    ret

endqs:
    ret
