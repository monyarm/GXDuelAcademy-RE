.file "_F_0808BA5C.S"
.thumb
F_0808BA5C:
    push	{r4, lr}
    ldr	r0, =SysState
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =UnkRam_02028210
    movs	r3, #4
    ldrsh	r2, [r1, r3]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r2, #55
    ble	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r2, #23
    bgt	.L_skip
.L_skip_3:
    ldr	r4, =UnkRam_02028218
    add	r0, r4, #0
    movs	r1, #2
    movs	r2, #1
    bl	ObjAnimeSetAnim
    sub	r4, #8
    ldrh	r0, [r4, #4]
    add	r0, #4
    strh	r0, [r4, #4]
    ldr	r1, =REG_BG2VOFS
    movs	r2, #4
    ldrsh	r0, [r4, r2]
    neg	r0, r0
    strh	r0, [r1, #0]
.L_skip:
    ldr	r0, =SysState
    movs	r3, #163
    lsl	r3, r3, #1
    add	r1, r0, r3
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =UnkRam_02028210
    movs	r0, #4
    ldrsh	r2, [r1, r0]
    movs	r0, #1
    ldrb	r3, [r1, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #56
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r0, #24
.L_skip_6:
    sub	r2, r0, r2
    ldrh	r3, [r1, #2]
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    add	r0, r2, #0
    add	r0, #96
    cmp	r0, r3
    blt	.L_skip_8
    b	.L_skip_4
.L_skip_7:
    add	r0, r2, #0
    add	r0, #128
    cmp	r0, r3
    bge	.L_skip_4
.L_skip_8:
    ldr	r4, =UnkRam_02028218
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	ObjAnimeSetAnim
    sub	r4, #8
    ldrh	r0, [r4, #4]
    sub	r0, #4
    strh	r0, [r4, #4]
    ldr	r1, =REG_BG2VOFS
    movs	r2, #4
    ldrsh	r0, [r4, r2]
    neg	r0, r0
    strh	r0, [r1, #0]
.L_skip_4:
    bl	F_0808973C
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
