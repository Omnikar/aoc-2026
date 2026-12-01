# RISC-V assembly
# Written to be run in Venus (https://venus.cs61c.org)

# See line 127 for how to switch between part 1 and 2

.data
input:

# Puzzle input goes here
.word 57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76

input_end:

.text

    j       main

malloc:
    mv      a1, a0
    li      a0, 9
    ecall
    ret

print_int:
    mv      a1, a0
    li      a0, 1
    ecall
    li      a0, 11
    li      a1, 10
    ecall
    ret

# Multiset { ptr, cap }

multiset_insert:
    lw      t0, 0(a0)
    lw      t1, 4(a0)
    li      t2, 0
multiset_insert_loop:
    beq     t2, t1, multiset_insert_realloc
    slli    t3, t2, 3
    add     t3, t3, t0
    lw      t4, 0(t3)
    lw      t5, 4(t3)
    beq     t4, a1, multiset_insert_match       # Either key = arg
    beq     t5, x0, multiset_insert_empty_match # or count = 0 (empty)
    j       multiset_insert_mismatch
multiset_insert_empty_match:
    sw      a1, 0(t3)
multiset_insert_match:
    addi    t5, t5, 1
    sw      t5, 4(t3)
    j       multiset_insert_end
multiset_insert_mismatch:
    addi    t2, t2, 1
    j       multiset_insert_loop
multiset_insert_realloc:
    addi    sp, sp, -24
    sw      ra, 20(sp)
    sw      s4, 16(sp)
    sw      s3, 12(sp)
    sw      s2, 8(sp)
    sw      s1, 4(sp)
    sw      s0, 0(sp)
    
    mv      s0, a0 # ptr to base of multiset
    mv      s1, a1 # item to insert
    mv      s2, t0 # old ptr
    mv      s3, t1 # old cap
    slli    s4, s3, 1 # Double capacity
    # Ensure new capacity is at least 4
    li      t0, 4
    bge     s4, t0, multiset_insert_realloc_skip_set_cap
    mv      s4, t0
multiset_insert_realloc_skip_set_cap:
    slli    a0, s4, 3
    call    malloc
    li      t0, 0
multiset_insert_realloc_loop_1:
    beq     t0, s3, multiset_insert_realloc_loop_1_end
    slli    t1, t0, 3
    add     t2, t1, a0 # destination
    add     t1, t1, s2 # source
    lw      t3, 0(t1) # key
    lw      t4, 4(t1) # val
    sw      t3, 0(t2)
    sw      t4, 4(t2)
    addi    t0, t0, 1
    j       multiset_insert_realloc_loop_1
multiset_insert_realloc_loop_1_end:
    slli    t1, t0, 3
    add     t2, t1, a0
    sw      s1, 0(t2)
    li      t4, 1
    sw      t4, 4(t2)
    addi    t0, t0, 1
multiset_insert_realloc_loop_2:
    beq     t0, s4, multiset_insert_realloc_loop_2_end
    slli    t1, t0, 3
    add     t2, t1, a0
    sw      x0, 4(t2)
    addi    t0, t0, 1
    j       multiset_insert_realloc_loop_2
multiset_insert_realloc_loop_2_end:
    sw      a0, 0(s0)
    sw      s4, 4(s0)

    lw      s0, 0(sp)
    lw      s1, 4(sp)
    lw      s2, 8(sp)
    lw      s3, 12(sp)
    lw      s4, 16(sp)
    lw      ra, 20(sp)
    addi    sp, sp, 24
multiset_insert_end:
    ret

bubble_sort:
    li      t0, 1
    li      t1, 0
bubble_sort_inner_loop:
    beq     t0, a2, bubble_sort_inner_loop_end
    slli    t2, t0, 2
    add     t3, t2, a0
    lw      t4, -4(t3)
    lw      t5, 0(t3)

    # Use the first line only for part 1,
    # and the second line only for part 2
    # bge     t4, t5, bubble_sort_swap_skip
    ble     t4, t5, bubble_sort_swap_skip

    sw      t4, 0(t3)
    sw      t5, -4(t3)
    add     t3, t2, a1
    lw      t4, -4(t3)
    lw      t5  0(t3)
    sw      t4, 0(t3)
    sw      t5, -4(t3)
    li      t1, 1
bubble_sort_swap_skip:
    addi    t0, t0, 1
    j       bubble_sort_inner_loop
bubble_sort_inner_loop_end:
    addi    a2, a2, -1
    bne     t1, x0, bubble_sort
    ret

main:
    la      s0, input
    la      s1, input_end
    sub     s1, s1, s0
    srli    s1, s1, 2
    
    addi    sp, sp, -8
    sw      x0, 0(sp)
    sw      x0, 4(sp)
    
    li      s2, 0
insert_vals_loop:
    beq     s2, s1, insert_vals_loop_end
    slli    t0, s2, 2
    add     t0, t0, s0
    lw      a1, 0(t0)
    mv      a0, sp
    call    multiset_insert
    addi    s2, s2, 1
    j       insert_vals_loop
insert_vals_loop_end:

    lw      s0, 0(sp)

    li      s2, 0
count_unique_loop:
    addi    s2, s2, 1
    slli    t0, s2, 3
    add     t0, t0, s0
    lw      t0, 4(t0)
    bne     t0, x0, count_unique_loop
    
    slli    a0, s2, 2
    call    malloc
    mv      s1, a0
    
    li      t0, 0
separate_vals_loop:
    beq     t0, s2, separate_vals_loop_end
    slli    t1, t0, 3
    add     t1, t1, s0
    lw      t3, 0(t1)
    lw      t4, 4(t1)
    slli    t1, t0, 2
    add     t2, t1, s1
    add     t1, t1, s0
    sw      t3, 0(t1)
    sw      t4, 0(t2)
    addi    t0, t0, 1
    j       separate_vals_loop
separate_vals_loop_end:

    mv      a0, s1
    mv      a1, s0
    mv      a2, s2
    call    bubble_sort
    
    lw      a0, 0(s0)
    lw      t0, 4(s0)
    mul     a0, a0, t0
    lw      t0, 8(s0)
    mul     a0, a0, t0
    call    print_int
    
    li      a0, 0
