.data
vec: .word 14, 56, 12, 67, 78, 23, 704, 123, 64, 15, 9, 553, 3, 112, 12, 55, 985, 1
sz: .word 18

.text
main:
    la s0, vec
    la s1, sz
    li t0, 4
    mv a0, s0
    lw a1, 0(s1)
    addi a1, a1, -1
    li t0, 4
    mul a1, t0, a1
    add a1, a1, a0
    jal quicksort
    li a7, 93
    li a0, 93
    ecall

partition: #a0: lowr bound, a1: upper bound
    lw a2, 0(a1)        # Set pivot as the value on high
    addi a3, a0, -4     # Reduce iterator i by 1
    j partitionloop     # Start partitio loop

partitionloop: # a0: lower bound, a1: upper bound, a2: pivot (a1), a3: swap iterator (a0)
    bge a0, a1, endpart # If low >= high, return
    lw a4, 0(a0)        # Load the value on the iterator vec[j]
    bge a2, a4, switch  # if vec[j] >= pivot then switch
    addi a0, a0, 4      # Add 1 to the iterator
    j partitionloop     # Loop

switch: # increase a3 to next address and swap value on a4 (vec[j]) with a0 (vec[i])  
    addi a3, a3, 4  # Add 1 to the iterator
    lw a5, 0(a3)    # Load the value on address a3 (vec[i])
    sw a4, 0(a3)    # Swap value of vec[j] and vec[i]
    sw a5, 0(a0)
    addi a0, a0, 4  # Add 1 to the vector iterator
    j partitionloop # Coninue loop

endpart: # swap vec[i+1] with high (a3 + 4 and a1)
    addi a3, a3, 4  # Add 1 to the iterator
    lw a5, 0(a3)    # Load the value on address a3 (vec[i])
    lw a4, 0(a1)    # Load the value on address a1 (high)
    sw a4, 0(a3)    # Swap values of vec[i+1] and high (pivot)
    sw a5, 0(a1)
    ret

quicksort:
    blt a1, a0, endqs   # Si a0 (low) > a1 (high) return
    addi sp, sp, -12    # Move stack pointer for 3 words
    sw ra, 8(sp)        # Push current sburutine return address
    sw a1, 4(sp)        # Push high address
    sw a0, 0(sp)        # Push low address
    jal partition       # Partition from low to high, a3 now stores the pivot position
    addi a3, a3, -4     # Reduce pivot address (i-1)
    mv  a1, a3          # Set last pivot as high
    lw a0, 0(sp)        # Load curren iteration low address
    sw a1, 0(sp)        # Save pivot on stack (next iteration will change a1)
    jal quicksort       # Recursive call to quicksort to sort [low-pivot]
    lw a0, 0(sp)        # Load pivot address as low
    addi a0, a0, 8      # Increment low by 2 positions
    lw a1, 4(sp)        # Load high from stack
    addi sp, sp, 8      # Reduce stack pointer (poped 2 elements)
    jal quicksort       # Recursive call to quicksort to sort [pivot-high]
    lw ra, 0(sp)        # Retrieve return address
    addi sp, sp, 4      # Reduce stack pointer (popped 1 item)

endqs:
  ret

