.file "_F_080F2574.S"
.thumb
    cmp r1, #0
    beq .L_div_zero
    mov r3, #1
    mov r2, #0
    push {r4}
    cmp r0, r1
    bcc .L_done
    mov r4, #1
    lsl r4, r4, #28
.L_shift16:
    cmp r1, r4
    bcs .L_scaled
    cmp r1, r0
    bcs .L_scaled
    lsl r1, r1, #4
    lsl r3, r3, #4
    b .L_shift16
.L_scaled:
    lsl r4, r4, #3
.L_shift3:
    cmp r1, r4
    bcs .L_sub_loop
    cmp r1, r0
    bcs .L_sub_loop
    lsl r1, r1, #1
    lsl r3, r3, #1
    b .L_shift3
.L_sub_loop:
    cmp r0, r1
    bcc .L_sub_1
    sub r0, r0, r1
    orr r2, r3
.L_sub_1:
    lsr r4, r1, #1
    cmp r0, r4
    bcc .L_sub_2
    sub r0, r0, r4
    lsr r4, r3, #1
    orr r2, r4
.L_sub_2:
    lsr r4, r1, #2
    cmp r0, r4
    bcc .L_sub_3
    sub r0, r0, r4
    lsr r4, r3, #2
    orr r2, r4
.L_sub_3:
    lsr r4, r1, #3
    cmp r0, r4
    bcc .L_sub_4
    sub r0, r0, r4
    lsr r4, r3, #3
    orr r2, r4
.L_sub_4:
    cmp r0, #0
    beq .L_done
    lsr r3, r3, #4
    beq .L_done
    lsr r1, r1, #4
    b .L_sub_loop
.L_done:
    add r0, r2, #0
    pop {r4}
    mov pc, lr
    @ div-by-zero path falls into the next not-yet-decoded region (0x0F25E2)
.L_div_zero:
