.file "_F_080A2C74.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldrh	r1, [r0, #0]
    lsl	r0, r1, #16
    lsr	r2, r0, #31
    mov	r8, r2
    lsr	r6, r0, #30
    movs	r0, #1
    and	r6, r0
    movs	r0, #252
    lsl	r0, r0, #6
    and	r0, r1
    lsr	r7, r0, #8
    movs	r5, #255
    and	r5, r1
    cmp	r5, #0
    beq	.L_skip
    cmp	r5, #1
    beq	.L_skip_2
    ldr	r1, =sound_music_index
    lsl	r0, r5, #1
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_080E6DF4
    b	.L_skip_3
.L_skip_2:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00003844
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	FastModulo
    cmp	r0, #6
    beq	.L_skip_4
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_4:
    movs	r4, #0
    b	.L_skip_3
    .ltorg
.L_skip_5:
    movs	r4, #1
.L_skip_3:
    cmp	r5, #0
    beq	.L_skip_6
    cmp	r6, #1
    bne	.L_skip_7
    add	r0, r4, #0
    add	r1, r7, #0
    bl	F_080F0DAC
    b	.L_skip_6
.L_skip_7:
    mov	r2, r8
    cmp	r2, #1
    bne	.L_skip_8
    add	r0, r4, #0
    bl	F_080E6DAC
    b	.L_skip_6
.L_skip_8:
    add	r0, r4, #0
    bl	F_080E6DAC
.L_skip_6:
    movs	r0, #1
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    push	{lr}
    bl	F_080A2C74
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    bl	F_080E6DF4
    movs	r0, #1
    pop	{r1}
    bx	r1
    push	{lr}
    ldrb	r1, [r0, #0]
    cmp	r1, #0
    bne	.L_skip_9
    bl	F_080F1CF0
    b	.L_skip_10
.L_skip_9:
    ldr	r0, =sound_sfx_index
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    bl	F_080E6D88
.L_skip_10:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
