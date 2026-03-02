# Dado un arreglo, crear un programa que
#   a) Lo ordene de forma creciente
#   b) Calcule el promedio
#   c) Inserte un nuevo elemento, calcule el promedio y guarde el nuevo arreglo en memoria sin pisar el original
.data
cantidad: .word 16
valores: .word 39, 20, 15, 32, 27, 17, 4, 26, 2, 24, 6, 13, 7, 10, 44 , 25
promedio: .space 4
nuevos_valores: .space 64 # Espacio para un arreglo de 16 valores

.text
.globl main

main:
  la a0, valores
  la t0, cantidad
  lw a1, 0(t0)
  jal ordenar_asc
  j end

ordenar_asc:
  addi sp, sp, -8
  sw s0, 0(sp)
  sw s1, 4(sp)
  li s0, 0 # Iterador exterior
  mv t0, a1
  addi t0, t0, -1

loop_ext:
  bge s0, t0, end_loop_ext
  li s1, 0 # Iterador interior
  sub t1, a1, s0
  addi t1, t1, -1
loop_int:
  bge s1, t1, end_loop_int
  li t2, 4
  mul t3, t2, s1
  add t3, a0, t3
  lw t4, 0(t3)
  lw t5, 4(t3)
  ble t4, t5, cont_loop
  # Si t3 > t4, los intercambia en memoria
  sw t4, 4(t3)
  sw t5, 0(t3)
cont_loop:
  addi s1, s1, 1
  j loop_int
end_loop_int:
  addi s0, s0, 1
  j loop_ext
end_loop_ext:
  lw s0, 0(sp)
  lw s1, 4(sp)
  addi sp, sp, 8
  ret

end: