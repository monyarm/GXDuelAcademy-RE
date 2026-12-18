.file "_F_080AAEEC.S"
.thumb
F_080AAEEC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    ldr	r0, =CARD_LIST_HALF_SIZE
    mov	r2, r9
    mul	r2, r0
    ldr	r1, =CardListData
    add	r0, r2, r1
    mov	r8, r0
    movs	r5, #0
    movs	r4, #1
    ldr	r0, =card_total_number
    mov	sl, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bgt	.L_skip
    add	r7, r2, #0
    ldr	r6, =BaseMemoryAddr
.L_loop:
    ldrh	r1, [r6, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    lsl	r0, r5, #2
    mov	r1, r8
    add	r3, r1, r0
    cmp	r2, #0
    ble	.L_skip_2
    lsl	r2, r2, #11
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #0]
    ldr	r2, =0x000007FF
    add	r0, r2, #0
    add	r1, r4, #0
    and	r1, r0
    ldr	r2, =0xFFFFF800
    add	r0, r2, #0
    ldrh	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r1, #25
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r2, [r3, #2]
    and	r0, r2
    strb	r0, [r3, #2]
    lsl	r1, r4, #16
    lsr	r1, r1, #16
    ldr	r2, =CardListData
    add	r0, r7, r2
    add	r2, r5, #0
    bl	F_080AA648
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
.L_skip_2:
    add	r6, #12
    add	r4, #1
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    ble	.L_loop
.L_skip:
    ldr	r0, =CARD_LIST_HALF_SIZE
    mov	r1, r9
    mul	r1, r0
    add	r1, sl
    ldr	r2, =0x000070BE
    add	r0, r1, r2
    strh	r5, [r0, #0]
    ldr	r0, =0x000070BC
    add	r1, r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
