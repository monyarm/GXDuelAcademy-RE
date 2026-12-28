.file "drawGlyphRowOnTiles.S"
.thumb
DrawGlyphRowOnTiles:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r4, [sp, #36]
    add	r6, r0, #0
    ldrh	r3, [r3, #0]
    lsl	r5, r3, #16
    lsr	r5, r1
    lsl	r5, r2
    movs	r0, #0
    movs	r1, #128
    lsl	r1, r1, #24
    mov	sl, r1
    lsl	r4, r4, #28
    mov	r8, r4
    movs	r4, #240
    lsl	r4, r4, #24
    mov	r9, r4
.L_loop_2:
    movs	r3, #0
    movs	r2, #0
    ldr	r1, [r6, #0]
    add	r7, r6, #0
    add	r7, #32
    str	r7, [sp, #0]
    add	r0, #1
    mov	ip, r0
    movs	r4, #7
.L_loop:
    lsr	r3, r3, #4
    lsr	r2, r2, #4
    add	r0, r5, #0
    mov	r7, sl
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip
    mov	r0, r8
    orr	r3, r0
    mov	r7, r9
    orr	r2, r7
.L_skip:
    lsl	r5, r5, #1
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    bic	r1, r2
    orr	r1, r3
    str	r1, [r6, #0]
    ldr	r6, [sp, #0]
    mov	r0, ip
    cmp	r0, #2
    ble	.L_loop_2
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
