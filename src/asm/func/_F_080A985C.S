.file "_F_080A985C.S"
.thumb
F_080A985C:
    push	{r4, lr}
.ifdef REGION_JP
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #64
.else
    movs	r1, #0
    ldr	r0, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r4, r0, r2
    movs	r0, #48
.endif
    ldrh	r2, [r4, #0]
    and	r0, r2
.ifndef REGION_JP
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =ScreenWork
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
    movs	r1, #1
.L_skip:
    cmp	r1, #0
    bne	.L_skip_2
    movs	r0, #64
    ldrh	r1, [r4, #0]
    and	r0, r1
.endif
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =ScreenWork
    ldr	r1, =~ScreenWork_unk_14_6_MASK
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
.L_skip_3:
    movs	r0, #128
.ifdef REGION_JP
    ldrh	r1, [r4, #0]
    and	r0, r1
.else
    ldrh	r4, [r4, #0]
    and	r0, r4
.endif
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =ScreenWork
    ldr	r1, =~ScreenWork_unk_14_6_MASK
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
.L_skip_2:
.ifdef REGION_JP
    movs	r0, #48
    ldrh	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_jp
    ldr	r3, =ScreenWork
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
.else
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
.endif
.L_jp:
    movs	r2, #1
    add	r0, r2, #0
.ifdef REGION_JP
    ldrh	r4, [r4, #0]
    and	r0, r4
.else
    ldrh	r1, [r1, #0]
    and	r0, r1
.endif
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r4, =ScreenWork
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldrb	r3, [r4, #2]
    movs	r0, #240
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_7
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
    b	.L_skip_4
.L_skip_7:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_4
.L_skip_6:
    ldrb	r0, [r4, #4]
    cmp	r0, #0
    bne	.L_skip_8
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
.L_skip_8:
    bl	F_080A84E8
    cmp	r0, #0
    beq	.L_skip_9
    bl	F_080A84EC
    b	.L_skip_7
.L_skip_9:
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
