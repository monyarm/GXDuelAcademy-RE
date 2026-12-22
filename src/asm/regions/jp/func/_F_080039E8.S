.file "_F_080039E8.S"
.thumb
.balign 4
F_080039E8:
    push	{r4, lr}
    ldr	r2, .L_data_1
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    mov	ip, r2
    cmp	r0, #0
    beq	.L_loc_2
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #1
    b	.L_loc_11
.L_data_1:
    .word SysState
.L_loc_2:
    ldr	r0, .L_data_2
    ldrh	r1, [r0, #6]
    add	r4, r0, #0
    cmp	r1, #0
    beq	.L_loc_3
    sub	r0, r1, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_3
    movs	r0, #1
    b	.L_loc_11
.L_data_2:
    .word UnkRam_0200A240
.L_loc_3:
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, ip
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_6
    ldr	r0, .L_data_3
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #129
    ldr	r2, [r4, #28]
    add	r0, r2, r0
    ldr	r3, [r4, #32]
    cmp	r0, r3
    bge	.L_loc_4
    add	r0, r2, #1
    lsr	r1, r1, #30
    add	r0, r0, r1
    b	.L_loc_5
.L_data_3:
    .word SaveData
.L_loc_4:
    add	r0, r2, #0
    add	r0, #128
    cmp	r0, r3
    bge	.L_loc_6
    add	r0, r2, #1
.L_loc_5:
    str	r0, [r4, #28]
.L_loc_6:
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, ip
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_9
    ldr	r0, .L_data_4
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    ldr	r2, [r4, #28]
    cmp	r2, r0
    ble	.L_loc_7
    sub	r0, r2, #1
    lsr	r1, r1, #30
    sub	r0, r0, r1
    b	.L_loc_8
.L_data_4:
    .word SaveData
.L_loc_7:
    cmp	r2, #0
    ble	.L_loc_9
    sub	r0, r2, #1
.L_loc_8:
    str	r0, [r4, #28]
.L_loc_9:
    movs	r1, #164
    lsl	r1, r1, #1
    add	r1, ip
    movs	r0, #4
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r1, .L_data_5
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loc_10
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	F_080030A8
.L_loc_10:
    movs	r0, #0
.L_loc_11:
    pop	{r4}
    pop	{r1}
    bx	r1
.L_data_5:
    .word SaveData
