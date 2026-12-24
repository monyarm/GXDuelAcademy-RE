.file "_F_080E745C.S"
.thumb
F_080E745C:
    push	{r4, r5, lr}
    bl	FadeOutCardDetail
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #0]
    ldr	r2, =NextScreen
    ldr	r3, =ScreenWork + 0x10
    movs	r1, #0
    bl	OpenCardDetailScreen
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r1, =SysState
    ldr	r0, =0x000001F3
    add	r0, r0, r1
    mov	ip, r0
    ldrb	r5, [r0, #0]
    lsr	r0, r5, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r4, r1, r2
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    sub	r1, #2
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r5
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r4, #0]
    and	r0, r1
    strh	r0, [r4, #0]
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
