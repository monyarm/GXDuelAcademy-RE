.file "_F_080D2864.S"
.thumb
F_080D2864:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r4, =0xFFFFE8C4
    add	sp, r4
    ldr	r1, =0x00001734
    add	r0, sp, #8
    bl	FastClearMemory
    movs	r6, #0
    movs	r5, #4
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x00001734
    add	r0, r0, r1
    mov	r9, r0
.L_loop_2:
    add	r7, r6, #0
    movs	r4, #0
    ldr	r1, =UnkRam_0203B630
    add	r2, r1, #0
    mov	sl, r2
    sub	r0, r5, #1
    mov	r8, r0
    mov	r2, r9
    ldrh	r2, [r2, #0]
    cmp	r4, r2
    bge	.L_skip
.L_loop:
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #26
    lsr	r3, r1, #26
    ldrh	r2, [r0, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #29
    ldr	r0, [r0, #0]
    lsl	r0, r0, #10
    lsr	r0, r0, #19
    cmp	r1, r5
    bne	.L_skip_2
    str	r5, [sp, #0]
    str	r0, [sp, #4]
    add	r0, sp, #8
    add	r1, r7, #0
    add	r2, r6, #0
    bl	F_080D2754
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_2:
    add	r4, #1
    ldr	r1, =UnkRam_0203B630
    mov	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    mov	r5, r8
    cmp	r5, #0
    bge	.L_loop_2
    ldr	r4, =0x00001734
    mov	r0, sl
    add	r1, sp, #8
    add	r2, r4, #0
    bl	LoadDataInWordChuncks
    add	r4, sl
    strh	r6, [r4, #0]
    ldr	r3, =0x0000173C
    add	sp, r3
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
