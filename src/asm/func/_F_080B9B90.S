.file "_F_080B9B90.S"
.thumb
F_080B9B90:
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    ldr	r6, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r6
    mov	r9, r0
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    ldr	r2, =CARD_LIST_HALF_SIZE
    mov	r8, r2
    mov	r3, r8
    mul	r3, r0
    add	r3, r3, r6
    ldr	r4, =CardListScreen
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r4
    ldr	r0, =0x00001806
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    add	r2, r2, r0
    lsl	r2, r2, #1
    ldr	r1, =0x000070C0
    mov	sl, r1
    add	r5, r3, r1
    ldr	r0, [r5, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r0, =0x000012E8
    add	r3, r3, r0
    add	r3, r3, r2
    ldr	r1, =0x00000FFF
    ldrh	r3, [r3, #0]
    and	r1, r3
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    mov	r1, r9
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r1, r0, #28
    mov	r4, r8
    mul	r4, r1
    add	r0, r1, #0
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r6
    add	r0, sl
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #18
    add	r0, r0, r6
    add	r4, r4, r0
    add	r0, r4, #0
    bl	F_080AF904
    mov	r1, r9
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #20
    lsr	r1, r1, #20
    bl	F_080AFE70
    add	r0, r4, #0
    bl	CardDisplayRenderer
    bl	F_080B986C
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
