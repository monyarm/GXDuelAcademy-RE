.file "_F_080A99A8.S"
.thumb
.balign 4
F_080A99A8:
    push	{r4, r5, r6, lr}
    ldr	r1, .L_data_1
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_6
    ldr	r1, .L_data_2
    ldrh	r2, [r1, #20]
    movs	r0, #240
    lsl	r0, r0, #2
    and	r0, r2
    add	r3, r1, #0
    cmp	r0, #0
    bne	.L_loc_4
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    cmp	r0, #12
    bhi	.L_loc_2
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #4
    b	.L_loc_3
    .hword 0x0000
.L_data_1:
    .word SysState
.L_data_2:
    .word ScreenWork
.L_loc_2:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #8
.L_loc_3:
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_loc_5
.L_loc_4:
    lsl	r0, r2, #22
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, .L_data_3
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #20]
.L_loc_5:
    movs	r0, #0
    bl	PlaySfx
.L_loc_6:
    ldr	r1, .L_data_4
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_11
    ldr	r1, .L_data_5
    ldrh	r4, [r1, #20]
    lsl	r2, r4, #22
    lsr	r0, r2, #28
    add	r3, r1, #0
    cmp	r0, #2
    bhi	.L_loc_7
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, .L_data_3
    and	r1, r4
    orr	r1, r0
    strh	r1, [r3, #20]
    b	.L_loc_10
    .hword 0x0000
.L_data_3:
    .word 0xFFFFFC3F
.L_data_4:
    .word SysState
.L_data_5:
    .word ScreenWork
.L_loc_7:
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    cmp	r0, #12
    bhi	.L_loc_8
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #4
    b	.L_loc_9
.L_loc_8:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #8
.L_loc_9:
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r3, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_loc_10:
    movs	r0, #0
    bl	PlaySfx
.L_loc_11:
    ldr	r0, .L_data_6
    movs	r1, #164
    lsl	r1, r1, #1
    add	r6, r0, r1
    movs	r0, #32
    ldrh	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_12
    ldr	r5, .L_data_7
    ldrb	r4, [r5, #20]
    lsl	r0, r4, #26
    lsr	r0, r0, #26
    add	r0, #25
    movs	r1, #26
    bl	__modsi3
    movs	r1, #63
    and	r0, r1
    movs	r1, #64
    neg	r1, r1
    and	r1, r4
    orr	r1, r0
    strb	r1, [r5, #20]
    movs	r0, #0
    bl	PlaySfx
.L_loc_12:
    movs	r0, #16
    ldrh	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_13
    ldr	r5, .L_data_7
    ldrb	r4, [r5, #20]
    lsl	r0, r4, #26
    lsr	r0, r0, #26
    add	r0, #1
    movs	r1, #26
    bl	__modsi3
    movs	r1, #63
    and	r0, r1
    movs	r1, #64
    neg	r1, r1
    and	r1, r4
    orr	r1, r0
    strb	r1, [r5, #20]
    movs	r0, #0
    bl	PlaySfx
.L_loc_13:
    movs	r0, #1
    ldrh	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_loc_14
    bl	F_080A97F8
    ldr	r2, .L_data_7
    ldrb	r0, [r2, #11]
    cmp	r0, #0
    beq	.L_loc_14
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #8
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #2]
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r2, #2]
    add	r0, r2, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_loc_14:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
.L_data_6:
    .word SysState
.L_data_7:
    .word ScreenWork
