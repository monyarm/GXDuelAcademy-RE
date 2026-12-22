.file "_F_080A985C.S"
.thumb
.balign 4
F_080A985C:
    push	{r4, lr}
    ldr	r0, .L_data_1
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #64
    ldrh	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_loc_2
    ldr	r0, .L_data_2
    ldr	r1, .L_data_3
    ldrh	r2, [r0, #20]
    and	r1, r2
    movs	r2, #192
    orr	r1, r2
    strh	r1, [r0, #20]
    movs	r1, #13
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #2]
    and	r1, r2
    strb	r1, [r0, #2]
    add	r0, #44
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #0
    bl	PlaySfx
.L_loc_2:
    movs	r0, #128
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_3
    ldr	r0, .L_data_2
    ldr	r1, .L_data_3
    ldrh	r2, [r0, #20]
    and	r1, r2
    strh	r1, [r0, #20]
    movs	r1, #13
    neg	r1, r1
    ldrb	r2, [r0, #0]
    and	r1, r2
    strb	r1, [r0, #0]
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #2]
    and	r1, r2
    strb	r1, [r0, #2]
    add	r0, #44
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    movs	r0, #0
    bl	PlaySfx
.L_loc_3:
    movs	r0, #48
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_4
    ldr	r3, .L_data_2
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #28
    lsr	r1, r1, #30
    movs	r0, #1
    and	r0, r1
    add	r0, #1
    lsl	r0, r0, #2
    movs	r1, #13
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #0]
    movs	r0, #0
    bl	PlaySfx
.L_loc_4:
    movs	r2, #1
    add	r0, r2, #0
    ldrh	r4, [r4, #0]
    and	r0, r4
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r4, .L_data_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_loc_5
    cmp	r0, #2
    beq	.L_loc_7
    b	.L_loc_10
    .hword 0x0000
.L_data_1:
    .word SysState
.L_data_2:
    .word ScreenWork
.L_data_3:
    .word 0xFFFFFC3F
.L_loc_5:
    ldrb	r3, [r4, #2]
    movs	r0, #240
    and	r0, r3
    cmp	r0, #0
    beq	.L_loc_6
    lsr	r1, r3, #4
    sub	r1, #1
    lsl	r2, r1, #4
    movs	r0, #15
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #2]
    movs	r0, #15
    and	r1, r0
    add	r0, r4, #4
    add	r1, r1, r0
    movs	r0, #0
    strb	r0, [r1, #0]
    bl	F_080A9CCC
    movs	r0, #2
    bl	PlaySfx
    b	.L_loc_10
.L_loc_6:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loc_10
.L_loc_7:
    ldrb	r0, [r4, #4]
    cmp	r0, #0
    bne	.L_loc_8
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_10
.L_loc_8:
    bl	F_080A84E8
    cmp	r0, #0
    beq	.L_loc_9
    bl	F_080A84EC
    b	.L_loc_6
.L_loc_9:
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
    b	.L_loc_11
.L_loc_10:
    movs	r0, #0
.L_loc_11:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
