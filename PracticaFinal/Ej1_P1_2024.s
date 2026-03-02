# Realize un programa en assembler que actualize el salario de los empleados de una empresa que cobran salario
# familiar. El importe por hijo es $44000. Si el salario es mayor a $1.799.733 no cobran salario extra
.data
empleados: .word 15
sMax: .word 0x001B7635
sueldos: .word 1500000, 2000000, 800000, 1200000, 1799733, 1800000, 950000, 1650000, 2500000, 750000, 1100000, 1799000, 2200000, 1400000, 600000
hijos: .word 2, 1, 3, 0, 2, 4, 1, 2, 1, 5, 3, 2, 0, 2, 4

.text
.globl main

main:
  addi sp, sp, -8
  sw s0, 0(sp)
  sw s1, 4(sp)
  la t0, empleados
  la t1, sMax
  la s0, sueldos  # s0 es el puntero iterador de sueldos
  la s1, hijos    # s1 es el puntero iterador de hijos
  lw t2, 0(t0)    # t2 guarda la cantidad de empleados
  lw t3, 0(t1)    # t3 guarda el sueldo maximo para el beneficio
  li t4, 0        # t4 es el iterador del bucle
loop:
  beq t4, t2, loop_end
  lw t0, 0(s0)
  lw t1, 0(s1)
  bge t0, t3, no_aumento
  li t5, 44000
  mul t6, t1, t5
  add t0, t0, t6
  sw t0, 0(s0)

no_aumento:
  addi t4, t4, 1
  addi s0, s0, 4
  addi s1, s1, 4
  j loop

loop_end:
  lw s0, 0(sp)
  lw s1, 4(sp)
  addi sp, sp, 8


