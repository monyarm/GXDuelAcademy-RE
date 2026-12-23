.file "_F_080F176C.S"
.thumb
F_080F176C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    add	r4, r1, #0
    mov	sl, r2
    mov	r9, r3
    ldr	r5, =SoundDriver
    movs	r0, #217
    lsl	r0, r0, #2
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r0, r3, #0
    orr	r0, r1
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #129
.L_F_080F1798:
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r6, r2, #0
    movs	r7, #129
.L_loop:
    add	r0, r5, #0
.L_F_080F17A4:
    bl	UpdateTracks
    ldrh	r1, [r6, #0]
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
.L_skip:
    ldr	r0, =0x00000381
    add	r6, r5, r0
    ldrb	r7, [r6, #0]
    mov	r1, r8
    cmp	r1, #0
    blt	.L_skip_2
    mov	r0, r8
    mov	r1, r9
    mov	r2, sl
    ldr	r3, [sp, #32]
    bl	F_080F0E64
    bl	StartSong
    movs	r1, #0
    strb	r1, [r6, #0]
    ldr	r2, =0x0000037E
    add	r0, r5, r2
    strh	r1, [r0, #0]
    movs	r7, #16
    b	.L_skip_2
    .ltorg
.L_loop_2:
    add	r0, r5, #0
    bl	UpdateTracks
.L_skip_2:
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_2
    ldr	r3, =0x00000381
    add	r0, r5, r3
    strb	r7, [r0, #0]
    movs	r0, #217
    lsl	r0, r0, #2
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
