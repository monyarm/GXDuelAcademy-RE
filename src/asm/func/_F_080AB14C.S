.file "_F_080AB14C.S"
.thumb
F_080AB14C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	r7, sp
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [r7, #0]
    mov	r1, sp
    add	r0, r1, #0
    str	r0, [r7, #4]
    ldr	r0, =CARD_LIST_HALF_SIZE
    ldr	r3, [r7, #0]
    add	r2, r3, #0
    mul	r2, r0
    mov	r9, r2
    ldr	r0, =CardListData
    mov	r8, r0
    add	r2, r8
    mov	sl, r2
    ldr	r4, =card_total_number
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #1
    add	r0, #5
    lsr	r0, r0, #2
    lsl	r0, r0, #2
    mov	r2, sp
    sub	r2, r2, r0
    mov	sp, r2
    movs	r6, #0
    mov	r0, sp
    bl	F_080AAFC8
    movs	r5, #1
    ldrh	r4, [r4, #0]
    cmp	r5, r4
    bgt	.L_skip
    mov	r4, sp
    add	r4, #2
    ldr	r3, =BaseMemoryAddr
    str	r3, [r7, #8]
.L_loop:
    ldr	r1, [r7, #8]
    ldrh	r1, [r1, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldrh	r3, [r4, #0]
    sub	r2, r0, r3
    lsl	r0, r6, #2
    mov	r1, sl
    add	r3, r1, r0
    cmp	r2, #0
    ble	.L_skip_2
    movs	r0, #255
    and	r2, r0
    lsl	r2, r2, #11
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    orr	r0, r2
    str	r0, [r3, #0]
    ldr	r2, =0x000007FF
    add	r0, r2, #0
    add	r1, r5, #0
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
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    mov	r0, r9
    add	r0, r8
    add	r2, r6, #0
    bl	F_080AA648
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_2:
    add	r4, #2
    ldr	r3, [r7, #8]
    add	r3, #12
    str	r3, [r7, #8]
    add	r5, #1
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    ble	.L_loop
.L_skip:
    ldr	r2, =CardListData
    ldr	r0, =CARD_LIST_HALF_SIZE
    ldr	r3, [r7, #0]
    add	r1, r3, #0
    mul	r1, r0
    add	r1, r1, r2
    ldr	r2, =0x000070BE
    add	r0, r1, r2
    strh	r6, [r0, #0]
    ldr	r3, =0x000070BC
    add	r1, r1, r3
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, [r7, #4]
    mov	sp, r3
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
