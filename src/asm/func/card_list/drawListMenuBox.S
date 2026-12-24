.file "drawListMenuBox.S"
.thumb
DrawListMenuBox:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #1
    add	r1, r1, r0
    str	r1, [sp, #0]
    ldr	r4, =CardListScreen
    movs	r0, #193
    lsl	r0, r0, #5
    add	r4, r4, r0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #27
    sub	r0, #1
    ldr	r1, [sp, #0]
    mul	r0, r1
    add	r6, r0, #0
    add	r6, #24
    add	r0, #48
    movs	r1, #64
    lsl	r1, r1, #16
    mov	sl, r1
    orr	r0, r1
    ldr	r1, =0x00008040
    mov	r9, r1
    ldr	r2, =0x0000442B
    bl	AddOamEntry
    ldrh	r4, [r4, #0]
    lsl	r0, r4, #22
    lsr	r0, r0, #27
    sub	r5, r0, #1
    cmp	r5, #0
    blt	.L_skip
    lsl	r0, r5, #1
    add	r0, r0, r5
    movs	r1, #162
    add	r1, r1, r0
    mov	r8, r1
    add	r7, r0, #0
    add	r7, #160
    ldr	r0, =0x00004421
    mov	r9, r0
.L_loop:
    add	r0, r6, #0
    movs	r1, #136
    lsl	r1, r1, #15
    orr	r0, r1
    add	r2, r7, #0
    movs	r1, #208
    lsl	r1, r1, #6
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x00008080
    bl	AddOamEntry
    add	r4, r6, #0
    add	r4, #16
    add	r0, r4, #0
    movs	r1, #136
    lsl	r1, r1, #15
    orr	r0, r1
    mov	r2, r8
    movs	r1, #208
    lsl	r1, r1, #6
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =0x00008040
    bl	AddOamEntry
    add	r0, r6, #0
    mov	r1, sl
    orr	r0, r1
    ldr	r1, =0x00008080
    mov	r2, r9
    bl	AddOamEntry
    mov	r0, sl
    orr	r4, r0
    add	r0, r4, #0
    ldr	r1, =0x00008040
    mov	r2, r9
    bl	AddOamEntry
    ldr	r1, [sp, #0]
    sub	r6, r6, r1
    movs	r0, #3
    neg	r0, r0
    add	r8, r0
    sub	r7, #3
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
.L_skip:
    movs	r1, #64
    lsl	r0, r1, #16
    movs	r1, #16
    orr	r0, r1
    ldr	r1, =0x00008040
    ldr	r2, =0x00004420
    bl	AddOamEntry
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
