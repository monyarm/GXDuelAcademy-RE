.file "_F_080DD72C.S"
.thumb
    push {r4, r5, r6, r7, lr}
    lsl r0, r0, #16
    lsr r5, r0, #16
    mov r4, #1
    ldr r0, .L_pool1
    ldrh r2, [r0, #0]
    add r2, #1
    mov r7, #1
    add r6, r2, #0
    ldr r0, .L_pool2
    mov ip, r0
.L_loop:
    add r0, r4, r2
    lsr r1, r0, #31
    add r0, r0, r1
    asr r1, r0, #1
    lsl r0, r1, #1
    add r0, ip
    ldrh r0, [r0, #0]
    add r3, r0, #0
    cmp r0, r5
    bne .L_compare
    lsl r0, r1, #16
    lsr r0, r0, #16
    b .L_exit
    .align 2
.L_pool1:
    .word card_total_number
.L_pool2:
    .word card_number_to_id
.L_compare:
    cmp r4, r2
    beq .L_ret_zero
    cmp r0, r5
    bcs .L_skip_lo
    add r4, r1, #0
.L_skip_lo:
    cmp r3, r5
    bls .L_skip_hi
    add r2, r1, #0
.L_skip_hi:
    cmp r7, r4
    bne .L_next_iter
    cmp r6, r2
    bne .L_next_iter
.L_ret_zero:
    mov r0, #0
    b .L_exit
.L_next_iter:
    add r7, r4, #0
    add r6, r2, #0
    b .L_loop
.L_exit:
    pop {r4, r5, r6, r7}
    pop {r1}
    bx r1
