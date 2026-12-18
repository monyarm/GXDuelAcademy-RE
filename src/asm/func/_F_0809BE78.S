.file "_F_0809BE78.S"
.thumb
F_0809BE78:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r2, =UnkRam_03002EF0
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r5, r1, r2
    movs	r0, #226
    lsl	r0, r0, #1
    add	r2, r5, r0
    movs	r3, #0
    ldrsh	r1, [r2, r3]
    add	r0, r1, #1
    add	r4, r1, #0
    mul	r4, r0
    mov	r8, r4
    movs	r1, #227
    lsl	r1, r1, #1
    add	r0, r5, r1
    movs	r3, #0
    ldrsh	r1, [r0, r3]
    add	r0, r1, #1
    add	r7, r1, #0
    mul	r7, r0
    movs	r6, #0
    ldrh	r1, [r2, #0]
    movs	r4, #0
    ldrsh	r0, [r2, r4]
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #224
    lsl	r0, r0, #1
    add	r2, r5, r0
    ldrh	r1, [r2, #0]
    movs	r3, #220
    lsl	r3, r3, #1
    add	r0, r5, r3
    strh	r1, [r0, #0]
    movs	r4, #225
    lsl	r4, r4, #1
    add	r3, r5, r4
    ldrh	r0, [r3, #0]
    sub	r4, #8
    add	r1, r5, r4
    strh	r0, [r1, #0]
    movs	r1, #222
    lsl	r1, r1, #1
    add	r0, r5, r1
    strh	r6, [r0, #0]
    add	r4, #4
    add	r0, r5, r4
    strh	r6, [r0, #0]
    strh	r6, [r2, #0]
    strh	r6, [r3, #0]
    movs	r6, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    sub	r0, r1, #1
    strh	r0, [r2, #0]
    movs	r0, #224
    lsl	r0, r0, #1
    add	r4, r5, r0
    movs	r1, #0
    ldrsh	r0, [r4, r1]
    movs	r2, #222
    lsl	r2, r2, #1
    add	r1, r5, r2
    movs	r3, #0
    ldrsh	r1, [r1, r3]
    sub	r0, r0, r1
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r1, r7, #0
    bl	BiosDiv
    ldrh	r4, [r4, #0]
    sub	r0, r4, r0
    movs	r2, #220
    lsl	r2, r2, #1
    add	r1, r5, r2
    strh	r0, [r1, #0]
    movs	r3, #225
    lsl	r3, r3, #1
    add	r4, r5, r3
    movs	r1, #0
    ldrsh	r0, [r4, r1]
    add	r2, #6
    add	r1, r5, r2
    movs	r3, #0
    ldrsh	r1, [r1, r3]
    sub	r0, r0, r1
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r1, r7, #0
    bl	BiosDiv
    ldrh	r4, [r4, #0]
    sub	r0, r4, r0
    movs	r2, #221
    lsl	r2, r2, #1
    add	r1, r5, r2
    strh	r0, [r1, #0]
.L_skip_2:
    add	r0, r6, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
