.file "_F_080E6564.S"
.thumb
F_080E6564:
    push	{r4, r5, lr}
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =0x00005B04
    add	r5, r4, r0
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080E64BC
.L_skip:
    ldr	r3, =0x00007FFF
    ldrh	r5, [r5, #0]
    and	r3, r5
    cmp	r3, #0
    beq	.L_skip_2
    ldr	r0, =UnkRam_0200384D - BaseMemoryAddr
    add	r5, r4, r0
    lsl	r0, r3, #3
    add	r2, r0, r4
.L_loop:
    ldr	r1, =0x00004F06
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r0, r1, #30
    cmp	r0, #3
    beq	.L_skip_3
    ldr	r4, =0x00004F04
    add	r0, r2, r4
    ldrh	r0, [r0, #0]
    cmp	r0, #64
    bne	.L_skip_3
    ldrb	r4, [r5, #0]
    lsl	r0, r4, #26
    lsr	r1, r1, #30
    lsr	r0, r0, #30
    cmp	r1, r0
    bne	.L_skip_3
    ldr	r1, =0x00004F07
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #7
    cmp	r0, #1
    beq	.L_skip_3
    add	r0, r3, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    sub	r2, #8
    sub	r3, #1
    cmp	r3, #0
    bne	.L_loop
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
