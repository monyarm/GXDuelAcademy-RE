.file "_F_080F166C.S"
.thumb
F_080F166C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    ldr	r4, =SoundDriver
    movs	r0, #217
    lsl	r0, r0, #2
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r0, r3, #0
    orr	r0, r1
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r1, #129
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r5, r2, #0
    movs	r6, #129
.L_loop:
    add	r0, r4, #0
    bl	UpdateTracks
    ldrh	r1, [r5, #0]
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
.L_skip:
    ldr	r0, =0x00000381
.L_F_080F16AA:
    add	r5, r4, r0
    ldrb	r1, [r5, #0]
    mov	r8, r1
    cmp	r7, #0
    blt	.L_skip_2
    add	r0, r7, #0
    bl	PlaySong
    bl	StartSong
    movs	r1, #0
    strb	r1, [r5, #0]
    ldr	r2, =0x0000037E
    add	r0, r4, r2
    strh	r1, [r0, #0]
    movs	r3, #16
    mov	r8, r3
.L_skip_2:
    movs	r0, #217
    lsl	r0, r0, #2
    add	r5, r4, r0
    movs	r1, #128
    lsl	r1, r1, #7
    add	r6, r1, #0
.L_loop_2:
    add	r0, r4, #0
    bl	UpdateTracks
    ldrh	r0, [r5, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r0, [r4, #24]
    cmp	r0, #0
    beq	.L_loop_2
.L_loop_3:
    ldr	r6, [r4, #24]
    add	r0, r4, #0
    bl	UpdateTracks
    ldr	r0, [r4, #24]
    cmp	r0, r6
    blt	.L_skip_3
    movs	r2, #217
    lsl	r2, r2, #2
    add	r0, r4, r2
    ldrh	r1, [r0, #0]
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_3
.L_skip_3:
    ldr	r1, =SoundDriver
    movs	r3, #217
    lsl	r3, r3, #2
    add	r1, r1, r3
    ldrh	r2, [r1, #0]
    movs	r0, #1
    orr	r0, r2
    strh	r0, [r1, #0]
    add	r0, r4, r3
    ldrh	r1, [r0, #0]
    movs	r0, #129
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    add	r5, r4, r3
    movs	r7, #129
.L_F_080F172A:
    add	r0, r4, #0
    bl	UpdateTracks
    ldrh	r1, [r5, #0]
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_F_080F172A
.L_skip_4:
    ldr	r1, =0x00000381
    add	r0, r4, r1
    mov	r2, r8
    strb	r2, [r0, #0]
    movs	r3, #217
    lsl	r3, r3, #2
    add	r2, r4, r3
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    add	r0, r6, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
