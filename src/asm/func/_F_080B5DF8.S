.file "_F_080B5DF8.S"
.thumb
F_080B5DF8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #20
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    movs	r6, #0
    lsl	r3, r3, #21
    lsr	r3, r3, #21
    ldr	r1, =0xFFFFF800
    ldr	r0, [sp, #12]
    and	r0, r1
    orr	r0, r3
    ldr	r1, =0xFFF807FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [sp, #12]
    movs	r4, #0
    ldrb	r1, [r7, #2]
    lsr	r0, r1, #4
    cmp	r6, r0
    bge	.L_skip
    add	r5, sp, #12
.L_loop:
    lsl	r1, r4, #2
    add	r0, r7, #4
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	CardIdToNumber
    lsl	r0, r0, #21
    lsr	r0, r0, #21
    ldr	r2, =0xFFFFF800
    ldr	r1, [r5, #4]
    and	r1, r2
    orr	r1, r0
    ldr	r0, =0xFFF807FF
    and	r1, r0
    movs	r0, #128
    lsl	r0, r0, #4
    orr	r1, r0
    str	r1, [r5, #4]
    mov	r0, r8
    mov	r1, r9
    movs	r2, #2
    add	r3, r5, #0
    bl	F_080AB6EC
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r6, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r0, r0, #1
    add	r0, sp
    strh	r4, [r0, #0]
.L_skip_2:
    add	r4, #1
    ldrb	r2, [r7, #2]
    lsr	r0, r2, #4
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    cmp	r6, #0
    bne	.L_skip_3
    movs	r0, #0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r6, #1
    bne	.L_skip_5
    ldr	r2, =CardListScreen
    mov	r0, sp
    ldr	r3, =CardListScreen_related_index
    add	r2, r2, r3
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r4, #0
    ldr	r5, =CardListScreen
    lsl	r0, r6, #4
    mov	ip, r0
    ldr	r7, =CardListQueue
    cmp	r4, r6
    bge	.L_skip_7
    ldr	r1, =CardListScreen_unk_18F9
    add	r3, r5, r1
    mov	r2, sp
.L_loop_2:
    add	r1, r4, r3
    ldrh	r0, [r2, #0]
    strb	r0, [r1, #0]
    add	r2, #2
    add	r4, #1
    cmp	r4, r6
    blt	.L_loop_2
.L_skip_7:
    ldr	r2, =CardListScreen_related_index
    add	r1, r5, r2
    movs	r0, #15
    ldrb	r3, [r1, #0]
    and	r0, r3
    mov	r2, ip
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =CardListScreen_unk_1818_0
    add	r2, r5, r3
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =CardListScreen_unk_1901
    add	r1, r5, r2
    movs	r0, #0
    strb	r0, [r1, #0]
    movs	r0, #2
    ldrb	r3, [r7, #0]
    orr	r0, r3
    strb	r0, [r7, #0]
    ldr	r0, [r7, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    str	r0, [r7, #0]
    ldr	r0, =0xFFFFF807
    ldrh	r1, [r7, #0]
    and	r0, r1
    strh	r0, [r7, #0]
.L_skip_6:
    movs	r0, #1
.L_skip_4:
    add	sp, #20
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
