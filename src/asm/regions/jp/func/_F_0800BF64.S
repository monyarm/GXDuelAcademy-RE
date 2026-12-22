.file "_F_0800BF64.S"
.thumb
.balign 4
F_0800BF64:
    push	{lr}
    bl	F_0809B9AC
    ldr	r0, .L_data_1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_loc_2
    b	.L_loc_12
.L_loc_2:
    ldr	r0, .L_data_2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    sub	r0, #1
    cmp	r0, #11
    bhi	.L_loc_11
    lsl	r0, r0, #2
    ldr	r1, .L_data_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word DuelSettings
.L_data_2:
    .word DuelState
.L_data_3:
    .word 0x00000437
.L_data_4:
    .word .L_data_5
.L_data_5:
    .word .L_loc_3
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_11
    .word .L_loc_4
    .word .L_loc_11
    .word .L_loc_11
    .word .L_loc_6
    .word .L_loc_7
    .word .L_loc_9
    .word .L_loc_10
    .word .L_loc_3
.L_loc_3:
    ldr	r0, .L_data_6
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    b	.L_loc_11
.L_data_6:
    .word str_transmitting
.L_loc_4:
    ldr	r0, .L_data_7
    ldr	r2, .L_data_8
    add	r0, r0, r2
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, .L_data_9
    cmp	r1, #0
    bne	.L_loc_5
    movs	r3, #219
    lsl	r3, r3, #4
    add	r0, r0, r3
.L_loc_5:
    ldr	r1, .L_data_10
    add	r2, r1, #0
    add	r2, #10
    bl	F_0809BBD4
    b	.L_loc_11
.L_data_7:
    .word UnkRam_03000270
.L_data_8:
    .word DuelState_unk_42C_0
.L_data_9:
    .word str_opponent_is_processing
.L_data_10:
    .word str_single
.L_loc_6:
    ldr	r0, .L_data_11
    ldr	r2, .L_data_12
    add	r1, r0, r2
    ldr	r3, .L_data_13
    b	.L_loc_8
    .hword 0x0000
.L_data_11:
    .word str_opponent_is_processing
.L_data_12:
    .word 0xFFFFE9DC
.L_data_13:
    .word 0xFFFFE9E4
.L_loc_7:
    ldr	r0, .L_data_14
    ldr	r2, .L_data_15
    add	r1, r0, r2
    ldr	r3, .L_data_16
.L_loc_8:
    add	r2, r0, r3
    bl	F_0809BBD4
    b	.L_loc_11
.L_data_14:
    .word str_select_heads_or_tails
.L_data_15:
    .word 0x00002A22
.L_data_16:
    .word 0x00002A2A
.L_loc_9:
    ldr	r0, .L_data_17
    add	r1, r0, #0
    add	r1, #28
    add	r2, r0, #0
    add	r2, #34
    bl	F_0809BBD4
    b	.L_loc_11
.L_data_17:
    .word str_select_to_go_first_or_second
.L_loc_10:
    ldr	r0, .L_data_18
    add	r1, r0, #0
    sub	r1, #36
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
.L_loc_11:
    ldr	r1, .L_data_19
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_loc_13
    .hword 0x0000
.L_data_18:
    .word str_opponent_is_processing
.L_data_19:
    .word DuelSettings
.L_loc_12:
    bl	F_0809BDDC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_loc_13:
    pop	{r1}
    bx	r1
