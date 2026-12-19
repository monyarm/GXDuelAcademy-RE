.file "_F_080ADFD8.S"
.thumb
F_080ADFD8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r1, #0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r1, #76
    mul	r0, r1
    add	r1, r4, #0
    bl	__divsi3
    lsl	r0, r0, #16
    movs	r1, #232
    lsl	r1, r1, #13
    add	r0, r0, r1
    lsr	r7, r0, #16
    lsl	r4, r4, #1
    movs	r0, #76
    add	r1, r4, #0
    bl	__divsi3
    add	r0, r7, r0
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r0, r1
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #230
    mov	r8, r0
    cmp	r1, #2
    bne	.L_skip
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #110
    mov	r8, r0
.L_skip:
    mov	r4, r8
    sub	r4, #38
    lsl	r6, r7, #16
    add	r0, r4, #0
    orr	r0, r6
    ldr	r5, =0x00004040
    movs	r2, #148
    lsl	r2, r2, #3
    add	r1, r5, #0
    bl	AddOamEntry
    add	r0, r7, #0
    add	r0, #8
    lsl	r0, r0, #16
    orr	r4, r0
    ldr	r2, =0x000004A4
    add	r0, r4, #0
    add	r1, r5, #0
    bl	AddOamEntry
    mov	r0, r8
    sub	r0, #2
    add	r1, r7, #4
    lsl	r1, r1, #16
    orr	r0, r1
    ldr	r2, =0x00004451
    movs	r1, #0
    bl	AddOamEntry
    mov	r0, r8
    sub	r0, #40
    orr	r0, r6
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0x000046D8
    bl	AddOamEntry
    mov	r0, r8
    sub	r0, #8
    orr	r0, r6
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r2, =0x000046DC
    bl	AddOamEntry
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
