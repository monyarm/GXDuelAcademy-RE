.file "_F_0808D060.S"
.thumb
F_0808D060:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r4, =DuelState
    ldrb	r0, [r4, #14]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
    cmp	r5, #0
    bne	.L_skip_6
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #7
    movs	r1, #12
    orr	r0, r1
    bl	PlaceToCursor
    ldr	r2, =DuelFieldState
    add	r1, r2, #0
    add	r1, #40
    strb	r0, [r1, #0]
    lsr	r0, r0, #8
    add	r1, #1
    strb	r0, [r1, #0]
    ldr	r0, =0x0000FFFD
    ldrh	r1, [r2, #4]
    and	r0, r1
    strh	r0, [r2, #4]
.L_skip_6:
    add	r0, r5, #0
    bl	F_0808CFD4
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r0, =DuelFieldState
    add	r0, #89
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    blt	.L_skip_8
    cmp	r0, #3
    bgt	.L_skip_9
    ldr	r1, =REG_BLDY
    add	r0, #1
    lsl	r0, r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_8
    .ltorg
.L_skip_9:
    cmp	r0, #10
    bgt	.L_skip_8
    cmp	r0, #7
    blt	.L_skip_8
    ldr	r2, =REG_BLDY
    sub	r1, r0, #6
    lsl	r1, r1, #1
    movs	r0, #8
    sub	r0, r0, r1
    strh	r0, [r2, #0]
.L_skip_8:
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =0x00340028
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_10
    .ltorg
.L_skip_5:
    ldr	r0, =REG_BLDCNT
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
.L_skip_7:
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
.L_skip_10:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
