.file "_F_080314B4.S"
.thumb
F_080314B4:
    push	{r4, r5, lr}
    sub	sp, #24
    add	r4, r0, #0
    add	r5, r1, #0
    mov	r2, sp
    lsr	r1, r4, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #255
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #23
    and	r1, r4
    lsr	r1, r1, #12
    ldr	r0, [sp, #0]
    ldr	r2, =0xFFF81FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [sp, #0]
    mov	r3, sp
    movs	r1, #240
    lsl	r1, r1, #17
    and	r1, r4
    lsr	r1, r1, #20
    ldrb	r2, [r3, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #1]
    mov	r0, sp
    strh	r5, [r0, #4]
    mov	r1, sp
    lsr	r0, r5, #16
    strh	r0, [r1, #6]
    mov	r0, sp
    movs	r1, #0
    bl	F_080303D8
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r4, #0
    add	r1, r5, #0
    bl	TriggerCardEffectEventAtLocation
    movs	r0, #1
.L_skip_2:
    add	sp, #24
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
