# Con los datos del ej 1, realize una rutina que permita obtener los dos mayores sueldos
.data
empleados: .word 15
sMax: .word 0x001B7635
sueldos: .word 1500000, 2000000, 800000, 1200000, 1799733, 1800000, 950000, 1650000, 2500000, 750000, 1100000, 1799000, 2200000, 1400000, 600000
hijos: .word 2, 1, 3, 0, 2, 4, 1, 2, 1, 5, 3, 2, 0, 2, 4
mayS: .word 0, 0

.text
.globl main

main:
  addi sp, sp, -8
  sw s0, 0(sp)  # Guarda el mayor sueldo
  sw s1, 0(sp)  # Guarda el segundo mayor sueldo
  la t0, empleados
  la t1, sueldos
  lw t3, 0(t0)
  li t4, 0
loop:
  beq t4, t3, loop_end
  lw t5, 0(t1)
  bgt t5, s0, cambiar_mayor_sueldo
  bgt t5, s1, cambiar_segundo_sueldo
  addi t4, t4, 1
  addi t1, t1, 4
  j loop
cambiar_mayor_sueldo:
  mv s1, s0
  mv s0, t5
  addi t4, t4, 1
  addi t1, t1, 4
  j loop
cambiar_segundo_sueldo:
  mv s1, t5
  addi t4, t4, 1
  addi t1, t1, 4
  j loop
loop_end:
  la t0, mayS
  sw s0, 0(t0)
  sw s1, 4(t0)
  lw s0, 0(sp)  # Guarda el mayor sueldo
  lw s1, 0(sp)  # Guarda el segundo mayor sueldo
  addi sp, sp, 8
