.file "_F_080A99A8.S"
.thumb
F_080A99A8:
    push	{r4, r5, r6, lr}
.ifdef REGION_JP
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
.else
    movs	r1, #0
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r6, r0, r2
    movs	r0, #32
    ldrh	r2, [r6, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    ldr	r5, =ScreenWork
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
    movs	r1, #1
.L_skip:
    movs	r0, #16
    ldrh	r2, [r6, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r5, =ScreenWork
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
    movs	r1, #1
.L_skip_2:
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r0, #64
    ldrh	r6, [r6, #0]
    and	r0, r6
.endif
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =ScreenWork
    ldrh	r2, [r1, #20]
    movs	r0, #240
    lsl	r0, r0, #2
    and	r0, r2
    add	r3, r1, #0
    cmp	r0, #0
    bne	.L_skip_6
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    cmp	r0, #12
    bhi	.L_skip_7
    movs	r0, #13
    neg	r0, r0
.ifdef REGION_JP
    ldrb	r1, [r3, #0]
    and	r0, r1
.else
    ldrb	r2, [r3, #0]
    and	r0, r2
.endif
    movs	r1, #4
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #8
.L_skip_8:
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #16
    neg	r0, r0
.ifdef REGION_JP
    ldrb	r1, [r3, #2]
    and	r0, r1
.else
    ldrb	r2, [r3, #2]
    and	r0, r2
.endif
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
    b	.L_skip_9
.L_skip_6:
    lsl	r0, r2, #22
    lsr	r0, r0, #28
    sub	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, =~ScreenWork_unk_14_6_MASK
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #20]
.L_skip_9:
    movs	r0, #0
    bl	PlaySfx
.L_skip_5:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =ScreenWork
    ldrh	r4, [r1, #20]
    lsl	r2, r4, #22
    lsr	r0, r2, #28
    add	r3, r1, #0
    cmp	r0, #2
    bhi	.L_skip_10
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, =~ScreenWork_unk_14_6_MASK
    and	r1, r4
    orr	r1, r0
    strh	r1, [r3, #20]
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    cmp	r0, #12
    bhi	.L_skip_12
    movs	r0, #13
    neg	r0, r0
.ifdef REGION_JP
    ldrb	r1, [r3, #0]
    and	r0, r1
.else
    ldrb	r2, [r3, #0]
    and	r0, r2
.endif
    movs	r1, #4
    b	.L_skip_13
.L_skip_12:
    movs	r0, #13
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #8
.L_skip_13:
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #16
    neg	r0, r0
.ifdef REGION_JP
    ldrb	r1, [r3, #2]
    and	r0, r1
.else
    ldrb	r2, [r3, #2]
    and	r0, r2
.endif
    movs	r1, #3
    orr	r0, r1
    strb	r0, [r3, #2]
    add	r0, r3, #0
    add	r0, #44
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
.L_skip_11:
    movs	r0, #0
    bl	PlaySfx
.L_skip_4:
.ifdef REGION_JP
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r6, r0, r1
    movs	r0, #32
    ldrh	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_jp
    ldr	r5, =ScreenWork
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
.L_jp:
    movs	r0, #16
    ldrh	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_jp_2
    ldr	r5, =ScreenWork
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
.L_jp_2:
    movs	r0, #1
    ldrh	r6, [r6, #0]
    and	r0, r6
.else
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
.endif
    cmp	r0, #0
    beq	.L_skip_14
    bl	F_080A97F8
    ldr	r2, =ScreenWork
    ldrb	r0, [r2, #11]
    cmp	r0, #0
    beq	.L_skip_14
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
.L_skip_14:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
