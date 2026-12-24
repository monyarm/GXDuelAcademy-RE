.file "resetCardStats.S"
.thumb
ResetCardStats:
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    mov	r9, r0
    ldr	r6, =Duelist
    movs	r0, #127
    mov	r1, r9
    and	r1, r0
    mov	r8, r1
    lsl	r2, r1, #2
    add	r2, r8
    lsl	r2, r2, #4
    movs	r5, #128
    mov	r3, r9
    and	r5, r3
    asr	r5, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r5
    add	r2, r2, r0
    add	r0, r2, r6
    mov	sl, r0
    ldrh	r1, [r0, #36]
    lsl	r3, r1, #17
    add	r4, r6, #0
    add	r4, #40
    add	r4, r2, r4
    ldr	r0, =card_stats
    lsr	r3, r3, #15
    add	r3, r3, r0
    ldr	r1, [r3, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r4, #0]
    add	r6, #44
    add	r2, r2, r6
    ldr	r1, [r3, #0]
    ldr	r0, =CardStats_def_MASK
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    str	r0, [r2, #0]
    ldr	r1, [r3, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    mov	r4, sl
    add	r4, #48
    lsr	r1, r1, #20
    movs	r0, #32
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r1, #224
    ldrb	r2, [r3, #3]
    and	r1, r2
    movs	r2, #31
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r1, [r3, #0]
    movs	r0, #240
    lsl	r0, r0, #21
    and	r1, r0
    movs	r3, #49
    add	sl, r3
    lsr	r1, r1, #25
    movs	r0, #16
    neg	r0, r0
    mov	r2, sl
    ldrb	r2, [r2, #0]
    and	r0, r2
    orr	r0, r1
    mov	r3, sl
    strb	r0, [r3, #0]
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #2
    bl	ClearCardFlag
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #3
    bl	ClearCardFlag
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #15
    bl	ClearCardFlag
    add	r0, r5, #0
    mov	r1, r8
    movs	r2, #16
    bl	ClearCardFlag
    mov	r0, r9
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    bl	BreakCardLinks
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
