.file "_F_080DB344.S"
.thumb
F_080DB344:
    push	{r4, r5, r6, lr}
    sub	sp, #4
    ldr	r5, =UnkRam_02019E60
    ldrb	r4, [r5, #3]
    cmp	r4, #0
    beq	.L_skip
    cmp	r4, #1
    beq	.L_skip_2
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =VRAM + 0xE800
    movs	r1, #128
    lsl	r1, r1, #4
    bl	CallsFastClearMemory
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003E41
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    strb	r4, [r5, #4]
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldrb	r0, [r5, #4]
    add	r0, #1
    strb	r0, [r5, #4]
    ldrb	r4, [r5, #4]
    add	r0, r4, #0
    movs	r1, #6
    bl	FastModulo
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    cmp	r6, #0
    bne	.L_skip_5
    add	r0, r4, #0
    movs	r1, #6
    bl	F_080F2574
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #11
    bls	.L_skip_6
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, =F_080DA768+1
    str	r1, [r0, #0]
    strb	r6, [r5, #4]
.L_skip_4:
    ldrb	r0, [r5, #3]
    add	r0, #1
    strb	r0, [r5, #3]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, =scene_card_rotation_hero_signal
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, [r0, #0]
    movs	r0, #240
    lsl	r0, r0, #5
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #16
    movs	r2, #1
    bl	F_080DA51C
.L_skip_5:
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
