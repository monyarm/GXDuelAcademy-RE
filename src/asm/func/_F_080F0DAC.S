.file "_F_080F0DAC.S"
.thumb
F_080F0DAC:
    push	{lr}
    bl	RequestSong
    pop	{r0}
    bx	r0
    .hword 0x0000
    push	{r4, lr}
    add	r2, r0, #0
    ldr	r3, =SoundDriver
    movs	r1, #217
    lsl	r1, r1, #2
    add	r0, r3, r1
    ldrh	r1, [r0, #0]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #0
    ldr	r4, =SoundDriver_unk_36A
    add	r0, r3, r4
    movs	r3, #0
    ldrsh	r0, [r0, r3]
    cmp	r0, r2
    bne	.L_skip_2
    movs	r1, #1
.L_skip_2:
    add	r0, r1, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
