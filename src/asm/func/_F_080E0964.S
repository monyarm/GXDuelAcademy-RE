.file "_F_080E0964.S"
.thumb
F_080E0964:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r7, r1, #0
    add	r4, r3, #0
    lsl	r2, r2, #16
    lsr	r6, r2, #16
.L_loop:
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F24A4
    add	r0, #48
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r1, r5, #0
    add	r2, r7, #0
    add	r3, r6, #0
    bl	F_080DFD34
    sub	r5, #8
    add	r0, r4, #0
    movs	r1, #10
    bl	F_080F240C
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_loop
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    ldrb	r4, [r0, #0]
    movs	r5, #1
    add	r3, r5, #0
    and	r3, r4
    movs	r2, #2
    mov	sl, r2
    and	r2, r4
    lsl	r2, r2, #24
    lsr	r2, r2, #25
    orr	r3, r2
    movs	r2, #4
    mov	r9, r2
    and	r2, r4
    lsl	r2, r2, #24
    lsr	r2, r2, #26
    orr	r3, r2
    movs	r2, #8
    mov	r8, r2
    and	r2, r4
    lsl	r2, r2, #24
    lsr	r2, r2, #27
    orr	r3, r2
    lsl	r2, r3, #4
    sub	r2, r2, r3
    ldrh	r4, [r1, #0]
    bic	r4, r2
    orr	r4, r3
    add	r0, #1
    ldrb	r6, [r0, #0]
    add	r3, r5, #0
    and	r3, r6
    mov	r2, sl
    and	r2, r6
    lsl	r2, r2, #24
    lsr	r2, r2, #25
    orr	r3, r2
    mov	r2, r9
    and	r2, r6
    lsl	r2, r2, #24
    lsr	r2, r2, #26
    orr	r3, r2
    mov	r2, r8
    and	r2, r6
    lsl	r2, r2, #24
    lsr	r2, r2, #27
    orr	r3, r2
    lsl	r2, r3, #4
    sub	r3, r2, r3
    lsl	r3, r3, #4
    bic	r4, r3
    orr	r4, r2
    add	r0, #1
    ldrb	r6, [r0, #0]
    add	r3, r5, #0
    and	r3, r6
    mov	r2, sl
    and	r2, r6
    lsl	r2, r2, #24
    lsr	r2, r2, #25
    orr	r3, r2
    mov	r2, r9
    and	r2, r6
    lsl	r2, r2, #24
    lsr	r2, r2, #26
    orr	r3, r2
    mov	r2, r8
    and	r2, r6
    lsl	r2, r2, #24
    lsr	r2, r2, #27
    orr	r3, r2
    lsl	r2, r3, #4
    sub	r2, r2, r3
    lsl	r2, r2, #8
    bic	r4, r2
    lsl	r3, r3, #8
    orr	r4, r3
    ldrb	r0, [r0, #1]
    and	r5, r0
    mov	r2, sl
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #25
    orr	r5, r2
    mov	r2, r9
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #26
    orr	r5, r2
    mov	r2, r8
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #27
    orr	r5, r2
    lsl	r0, r5, #4
    sub	r0, r0, r5
    lsl	r0, r0, #12
    bic	r4, r0
    lsl	r5, r5, #12
    orr	r4, r5
    strh	r4, [r1, #0]
    ldrh	r0, [r1, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
