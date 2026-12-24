.file "_F_080B0FB4.S"
.thumb
F_080B0FB4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #64
    mov	sl, r0
    bl	DrawListMenuCursor
    ldr	r0, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r2, r0, r1
    ldrh	r3, [r2, #0]
    lsl	r0, r3, #22
    lsr	r0, r0, #27
    lsl	r1, r0, #1
    movs	r5, #0
    cmn	r1, r0
    beq	.L_skip
    mov	r8, r2
    movs	r0, #176
    lsl	r0, r0, #15
    mov	r9, r0
.L_loop:
    mov	r2, r8
    ldrh	r2, [r2, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #27
    lsl	r0, r1, #1
    add	r0, r0, r1
    sub	r0, r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r1, r0, #0
    cmp	r0, #1
    bhi	.L_skip_2
    ldr	r4, =0x00008040
    movs	r7, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #3
    bhi	.L_skip_4
    ldr	r4, =0x00008080
    movs	r7, #2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r1, #7
    bhi	.L_skip_5
    movs	r4, #128
    movs	r7, #4
    b	.L_skip_3
.L_skip_5:
    ldr	r4, =0x000040C0
    movs	r7, #8
.L_skip_3:
    lsl	r0, r5, #19
    movs	r3, #192
    lsl	r3, r3, #13
    add	r0, r0, r3
    lsr	r6, r0, #16
    mov	r0, sl
    add	r0, #4
    lsl	r0, r0, #16
    orr	r0, r6
    add	r2, r5, #0
    add	r2, #160
    movs	r3, #208
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r1, r4, #0
    bl	AddOamEntry
    cmp	r5, #0
    bne	.L_skip_6
    ldr	r1, =0x0000401F
    add	r0, r1, #0
    mov	r2, r8
    ldrh	r1, [r2, #0]
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #7
    cmp	r1, r0
    bne	.L_skip_6
    movs	r0, #24
    movs	r3, #184
    lsl	r3, r3, #15
    orr	r0, r3
    ldr	r1, =0x00008080
    ldr	r2, =0x000034BD
    bl	AddOamEntry
    movs	r0, #40
    movs	r1, #184
    lsl	r1, r1, #15
    orr	r0, r1
    ldr	r1, =0x00008040
    ldr	r2, =0x000034BF
    bl	AddOamEntry
    movs	r0, #16
    mov	r2, r9
    orr	r0, r2
    movs	r1, #128
    ldr	r2, =0x0000442C
    bl	AddOamEntry
    movs	r0, #48
    mov	r3, r9
    orr	r0, r3
    ldr	r1, =0x00008040
    ldr	r2, =0x00004430
    bl	AddOamEntry
.L_skip_6:
    mov	r1, sl
    lsl	r0, r1, #16
    orr	r0, r6
    add	r1, r4, #0
    ldr	r2, =0x00004421
    bl	AddOamEntry
    add	r5, r5, r7
    mov	r2, r8
    ldrh	r2, [r2, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #27
    lsl	r0, r1, #1
    add	r0, r0, r1
    cmp	r5, r0
    blt	.L_loop
.L_skip:
    mov	r3, sl
    lsl	r4, r3, #16
    movs	r0, #16
    orr	r0, r4
    ldr	r5, =0x00008040
    ldr	r2, =0x00004420
    add	r1, r5, #0
    bl	AddOamEntry
    ldr	r0, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r1, r1, #27
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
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
