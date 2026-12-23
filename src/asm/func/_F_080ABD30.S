.file "_F_080ABD30.S"
.thumb
F_080ABD30:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    add	r7, sp, #4
    ldr	r5, [r7, #48]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [r7, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    str	r5, [r7, #12]
    mov	r4, sp
    add	r0, r4, #0
    str	r0, [r7, #4]
    ldr	r5, =card_total_number
    mov	r9, r5
    ldrh	r4, [r5, #0]
    lsl	r0, r4, #1
    add	r0, #5
    lsr	r0, r0, #2
    lsl	r0, r0, #2
    mov	r5, sp
    sub	r5, r5, r0
    mov	sp, r5
    add	r0, sp, #4
    ldr	r4, =CARD_LIST_HALF_SIZE
    ldr	r5, [r7, #0]
    add	r6, r5, #0
    mul	r6, r4
    ldr	r4, =CardListData
    mov	r8, r4
    add	r5, r6, #0
    add	r5, r8
    mov	sl, r5
    movs	r4, #0
    str	r4, [r7, #8]
    ldr	r5, [r7, #12]
    str	r5, [sp, #0]
    bl	F_080ABBF8
    movs	r4, #1
    mov	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bgt	.L_skip
    mov	r5, sp
    add	r5, #6
.L_loop:
    ldrh	r2, [r5, #0]
    ldr	r1, [r7, #8]
    lsl	r0, r1, #2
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
    mov	r3, r8
    add	r0, r6, r3
    ldr	r2, [r7, #8]
    bl	AddToCardGroups
    ldr	r0, [r7, #8]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [r7, #8]
.L_skip_2:
    add	r5, #2
    add	r4, #1
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    ble	.L_loop
.L_skip:
    ldr	r2, =CardListData
    ldr	r0, =CARD_LIST_HALF_SIZE
    ldr	r4, [r7, #0]
    add	r1, r4, #0
    mul	r1, r0
    add	r1, r1, r2
    ldr	r5, =0x000070BE
    add	r0, r1, r5
    ldr	r2, [r7, #8]
    strh	r2, [r0, #0]
    ldr	r3, =0x000070BC
    add	r1, r1, r3
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r5, [r7, #4]
    mov	sp, r5
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
