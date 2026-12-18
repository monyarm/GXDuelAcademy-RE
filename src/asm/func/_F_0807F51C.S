.file "_F_0807F51C.S"
.thumb
F_0807F51C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r3, r1, #0
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    mov	r9, r2
    ldr	r0, =VRAM + 0x800
    mov	sl, r0
    ldr	r2, =field_c_map
    lsl	r0, r3, #1
    movs	r1, #110
    mul	r1, r4
    add	r0, r0, r1
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    ldr	r0, =0x0000F3FF
    and	r0, r2
    lsr	r5, r0, #12
    ldr	r1, =0x000003FF
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =field_c_pieces
    add	r6, r0, r1
    movs	r7, #192
    lsl	r7, r7, #4
    and	r7, r2
    movs	r2, #16
    cmp	r3, #19
    bhi	.L_skip
    movs	r2, #12
.L_skip:
    cmp	r3, #49
    bls	.L_skip_2
    movs	r1, #0
    mov	r9, r1
.L_skip_2:
    ldr	r0, =field_c_areas
    lsl	r1, r4, #4
    sub	r1, r1, r4
    add	r1, r1, r5
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldrh	r3, [r1, #0]
    lsl	r0, r3, #1
    add	sl, r0
    cmp	r2, #0
    beq	.L_return
    mov	r8, r1
    mov	r1, r9
    lsr	r0, r1, #4
    lsl	r0, r0, #12
    mov	ip, r0
    mov	r9, r2
.L_loop_2:
    ldrb	r2, [r6, #0]
    ldrh	r3, [r6, #0]
    lsr	r5, r3, #8
    add	r6, #2
    lsl	r4, r5, #5
    add	r1, r2, #0
    orr	r1, r4
    ldrh	r3, [r6, #0]
    movs	r0, #128
    lsl	r0, r0, #3
    cmp	r7, r0
    beq	.L_skip_3
    cmp	r7, r0
    bgt	.L_skip_4
.L_loop:
    cmp	r7, #0
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #128
    lsl	r0, r0, #4
    cmp	r7, r0
    beq	.L_skip_7
    movs	r0, #192
    lsl	r0, r0, #4
    cmp	r7, r0
    beq	.L_skip_8
    b	.L_skip_6
.L_skip_3:
    mov	r0, r8
    ldrb	r1, [r0, #2]
    sub	r1, #1
    sub	r1, r1, r2
    orr	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    add	r1, sl
    eor	r3, r7
    add	r0, r3, #0
    add	r0, #208
    mov	r2, ip
    orr	r0, r2
    b	.L_skip_9
.L_skip_7:
    mov	r1, r8
    ldrb	r0, [r1, #3]
    sub	r0, #1
    sub	r0, r0, r5
    lsl	r0, r0, #5
    orr	r2, r0
    lsl	r1, r2, #16
    lsr	r1, r1, #15
    add	r1, sl
    eor	r3, r7
    add	r0, r3, #0
    add	r0, #208
    mov	r2, ip
    orr	r0, r2
    b	.L_skip_9
.L_skip_8:
    mov	r1, r8
    ldrb	r0, [r1, #2]
    sub	r0, #1
    sub	r0, r0, r2
    ldrb	r1, [r1, #3]
    sub	r1, #1
    sub	r1, r1, r5
    lsl	r1, r1, #5
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #15
    add	r0, sl
    eor	r3, r7
    add	r1, r3, #0
    add	r1, #208
    mov	r2, ip
    orr	r1, r2
    strh	r1, [r0, #0]
    b	.L_skip_6
.L_skip_5:
    lsl	r1, r1, #1
    add	r1, sl
    add	r0, r3, #0
    add	r0, #208
    mov	r3, ip
    orr	r0, r3
.L_skip_9:
    strh	r0, [r1, #0]
.L_skip_6:
    add	r6, #2
    movs	r0, #1
    neg	r0, r0
    add	r9, r0
    mov	r1, r9
    cmp	r1, #0
    bne	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
