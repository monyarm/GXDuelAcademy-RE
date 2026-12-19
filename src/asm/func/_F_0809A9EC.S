.file "_F_0809A9EC.S"
.thumb
F_0809A9EC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    ldr	r5, =DuelFieldState + 0x38
    add	r0, r5, #0
    movs	r1, #3
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r1, r4, #0
    add	r1, #128
    lsl	r1, r1, #16
    add	r0, r5, #0
    movs	r2, #0
    movs	r3, #2
    bl	ObjAnimeDraw
    add	r4, #136
    lsl	r7, r4, #16
    movs	r4, #228
    lsl	r4, r4, #2
    movs	r0, #120
    mov	sl, r0
    movs	r5, #212
    lsl	r5, r5, #2
    movs	r0, #0
    mov	r9, r0
    movs	r0, #3
    mov	r8, r0
.L_loop:
    mov	r3, r9
    orr	r3, r7
    ldr	r1, =DuelSettings
    movs	r0, #1
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #164
    lsl	r0, r0, #8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #3
.L_skip_2:
    orr	r0, r5
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    movs	r1, #129
    lsl	r1, r1, #7
    bl	AddOamEntry
    mov	r3, sl
    orr	r3, r7
    movs	r6, #129
    lsl	r6, r6, #7
    ldr	r1, =DuelSettings
    movs	r0, #1
    ldrb	r1, [r1, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #164
    lsl	r0, r0, #8
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #3
.L_skip_4:
    orr	r0, r4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r3, #0
    add	r1, r6, #0
    bl	AddOamEntry
    add	r4, #4
    movs	r0, #32
    add	sl, r0
    add	r5, #4
    add	r9, r0
    sub	r0, #33
    add	r8, r0
    mov	r0, r8
    cmp	r0, #0
    bge	.L_loop
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
