.file "_F_0807CB74.S"
.thumb
F_0807CB74:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #16
    lsl	r2, r2, #24
    mov	sl, r2
    ldr	r3, =field_b_map
    lsr	r1, r1, #15
    movs	r2, #110
    mul	r2, r0
    add	r1, r1, r2
    add	r1, r1, r3
    ldrh	r4, [r1, #0]
    ldr	r1, =0x0000FBFF
    and	r1, r4
    lsr	r5, r1, #12
    ldr	r2, =field_b_piece_ptrs
    lsl	r3, r0, #2
    add	r3, r3, r2
.L_loop:
    ldr	r2, =0x00000FFF
    and	r1, r2
    lsl	r1, r1, #1
    ldr	r2, [r3, #0]
    add	r6, r2, r1
    movs	r7, #128
    lsl	r7, r7, #3
    add	r1, r7, #0
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    ldrb	r3, [r6, #0]
    ldr	r2, =field_b_areas
    lsl	r1, r0, #4
    sub	r1, r1, r0
    add	r1, r1, r5
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #1
    ldr	r2, =VRAM + 0x800
    add	r2, r2, r0
    mov	r9, r2
    add	r6, #2
    cmp	r3, #0
    beq	.L_skip
    mov	r7, sl
    lsr	r0, r7, #28
    lsl	r0, r0, #12
    mov	ip, r0
    str	r3, [sp, #0]
    mov	sl, r1
.L_loop_2:
    ldrb	r0, [r6, #0]
    add	r2, r0, #0
    ldrh	r1, [r6, #0]
    lsr	r0, r1, #8
    add	r6, #2
    lsl	r5, r0, #5
    add	r1, r2, #0
    orr	r1, r5
    ldrh	r3, [r6, #0]
    movs	r0, #0
    cmp	r3, #0
    beq	.L_skip_2
    movs	r0, #208
.L_skip_2:
    add	r4, r0, #0
    add	r0, r3, #0
    movs	r7, #128
    lsl	r7, r7, #5
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_3
    movs	r3, #0
    movs	r4, #208
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #3
    cmp	r8, r0
    bne	.L_skip_4
    mov	r7, sl
    ldrb	r1, [r7, #2]
    sub	r1, #1
    sub	r1, r1, r2
    orr	r1, r5
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    add	r1, r9
    mov	r0, r8
    eor	r3, r0
    add	r0, r4, r3
    mov	r2, ip
    orr	r0, r2
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    lsl	r1, r1, #1
    add	r1, r9
    add	r0, r3, r4
    mov	r7, ip
    orr	r0, r7
.L_skip_5:
    strh	r0, [r1, #0]
    add	r6, #2
    ldr	r0, [sp, #0]
    sub	r0, #1
    str	r0, [sp, #0]
    cmp	r0, #0
    bne	.L_loop_2
.L_skip:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
