# Cargar el número 5 al registro t0

.data

.text
.globl main
main:
    li t0, 5       # Cargar el número 5 en el registro t0
    li t1, 7
    add t0, t0, t1
    
    # Terminar el programa
    li a7, 93    
    li a0, 0
    ecall          # Ejecutar la llamada al sistema