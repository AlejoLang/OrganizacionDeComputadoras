# Econtrar el numero n tal que 2^n sea lo mas proximo posible a m

# Suponiendo una funcion que recibe m en a0 y retorna n en a1
calc_pot:
    li t0, 1 # Caso inicial 2^0
    li t1, 0 # Contador de n
    sub t2, a0, t0 # Calcula la primer diferencia
    j calc_pot_loop

calc_pot_loop:
    slli t0, t0, 1 # Equivalente a multiplicar por 2
    addi t1, t1, 1 # n + 1
    sub t3, a0, t0 # Se guarda la diferencia actual m-(2^n)
    bltu t3, t2, end_calc_pot_loop
    j calc_pot_loop

end_calc_pot_loop:
    addi t1, t1, -1 # Toma el paso anterior que tenia una distancia menor
    mv a1, t1
    ret