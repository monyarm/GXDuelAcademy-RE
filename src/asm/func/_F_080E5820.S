.file "_F_080E5820.S"
.thumb
F_080E5820:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r7, r0, #0
    movs	r6, #1
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bhi	.L_skip
    ldr	r0, =SaveData
    mov	r8, r0
    movs	r1, #8
    add	r1, r8
    mov	r9, r1
.L_loop:
    sub	r0, r6, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r4, r1, #2
    mov	r2, r8
    add	r5, r4, r2
    ldrh	r3, [r5, #4]
    lsr	r0, r3, #3
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_2
    add	r0, r6, #0
    bl	F_0800F898
    mov	r2, r9
    add	r1, r4, r2
    str	r0, [r1, #0]
.L_skip_2:
    ldrh	r2, [r5, #4]
    lsl	r1, r2, #21
    lsr	r0, r1, #24
    add	r0, r0, r7
    cmp	r0, #254
    bgt	.L_skip_3
    lsr	r0, r1, #24
    add	r0, r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #21
    ldr	r3, =0xFFFFF807
    add	r1, r3, #0
    and	r1, r2
    orr	r1, r0
    strh	r1, [r5, #4]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r1, #255
    lsl	r1, r1, #3
    add	r0, r1, #0
    orr	r0, r2
    strh	r0, [r5, #4]
.L_skip_4:
    add	r0, r6, #1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bls	.L_loop
.L_skip:
    bl	UpdateHeadChecksum
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
