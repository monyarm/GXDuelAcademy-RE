.file "_F_0808CEF8.S"
.thumb
F_0808CEF8:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    bl	F_0808BE1C
    ldr	r5, =SaveData
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    beq	.L_skip
    bl	ClearScreenFade
    bl	BgResetOffsets
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, =DuelState
    ldr	r2, =0x0000042B
    add	r7, r0, r2
    ldrb	r2, [r7, #0]
    lsr	r1, r2, #5
    ldr	r2, =DuelState_unk_42C_0
    add	r5, r0, r2
    movs	r6, #31
    add	r0, r6, #0
    ldrb	r2, [r5, #0]
    and	r0, r2
    lsl	r0, r0, #3
    orr	r0, r1
    ldr	r4, =ScreenWork
    ldr	r1, [r4, #16]
    bl	F_0800F7D8
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =0x0000F03F
    ldrb	r7, [r7, #0]
    lsr	r2, r7, #5
    add	r1, r6, #0
    ldrb	r5, [r5, #0]
    and	r1, r5
    lsl	r1, r1, #3
    orr	r1, r2
    ldrh	r2, [r4, #16]
    ldrh	r3, [r4, #18]
    bl	QueueDuelCommandThreeArgs
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r2, =ScreenWork
    ldrh	r0, [r2, #8]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r1, r5, #0
    add	r1, #8
    add	r0, r0, r1
    ldr	r1, [r2, #16]
    str	r1, [r0, #0]
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #19
    movs	r2, #0
    strh	r2, [r0, #0]
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r0, =ScreenWork
    strb	r2, [r0, #0]
    strh	r1, [r0, #24]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
