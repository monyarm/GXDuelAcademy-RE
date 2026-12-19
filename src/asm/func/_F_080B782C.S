.file "_F_080B782C.S"
.thumb
F_080B782C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r7, #0
    movs	r0, #72
    mov	r9, r0
    movs	r6, #0
    ldr	r1, =CardListData + 0xE18C
    mov	sl, r1
.L_loop:
    mov	r3, sl
    ldrh	r1, [r3, #0]
    asr	r1, r6
    movs	r0, #1
    and	r1, r0
    sub	r0, #9
    add	r0, r9
    mov	r8, r0
    cmp	r1, #0
    beq	.L_skip
    ldr	r0, =CardListScreen
    ldr	r1, =0x00001821
    add	r5, r0, r1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #26
    lsr	r0, r0, #28
    cmp	r6, r0
    bne	.L_skip_2
    lsl	r4, r7, #4
    add	r0, r4, #0
    add	r0, #23
    mov	r1, r9
    sub	r1, #1
    bl	F_080B7790
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #26
    lsr	r1, r1, #28
    add	r4, #32
    movs	r0, #192
    lsl	r0, r0, #14
    orr	r4, r0
    movs	r0, #3
    add	r2, r4, #0
    bl	F_080AE5A8
.L_skip_2:
    lsl	r4, r7, #4
    add	r4, #24
    mov	r1, r9
    lsl	r0, r1, #16
    orr	r0, r4
    lsl	r2, r7, #1
    add	r2, #160
    movs	r3, #144
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    mov	r1, r8
    lsl	r0, r1, #16
    orr	r4, r0
    add	r0, r4, #0
    ldr	r1, =0x00008080
    ldr	r2, =0x00004421
    bl	AddOamEntry
    add	r0, r7, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
.L_skip:
    add	r6, #1
    cmp	r6, #11
    ble	.L_loop
    mov	r3, r8
    lsl	r4, r3, #16
    movs	r0, #16
    orr	r0, r4
    ldr	r5, =0x00008040
    ldr	r2, =0x00004420
    add	r1, r5, #0
    bl	AddOamEntry
    lsl	r0, r7, #4
    add	r0, #24
    orr	r0, r4
    ldr	r2, =0x0000442B
    add	r1, r5, #0
    bl	AddOamEntry
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
