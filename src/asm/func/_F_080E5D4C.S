.file "_F_080E5D4C.S"
.thumb
F_080E5D4C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	ip, r1
    cmp	r1, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =SaveData
    lsl	r2, r5, #3
    add	r1, r2, r5
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r3, =0x00004B08
    add	r1, r1, r3
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #25
    movs	r4, #0
    add	r3, r0, #0
    add	r6, r2, #0
    cmp	r1, #0
    beq	.L_skip_3
    movs	r0, #198
    add	r1, r5, #0
    mul	r1, r0
    mov	r9, r3
    ldr	r7, =0x00003858
    add	r0, r3, r7
    add	r0, r0, r1
    mov	r8, r0
    mov	sl, r4
.L_loop_2:
    ldr	r7, =0x00003858
    add	r0, r3, r7
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    cmp	r0, ip
    bne	.L_skip_4
    add	r0, r2, r5
    lsl	r5, r0, #2
    add	r3, r5, r3
    ldr	r6, =0x00004B08
    add	r3, r3, r6
    ldrb	r2, [r3, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #25
    sub	r0, #1
    movs	r1, #127
    and	r0, r1
    movs	r7, #128
    neg	r7, r7
    add	r1, r7, #0
    and	r2, r1
    orr	r2, r0
    strb	r2, [r3, #0]
    add	r3, r4, #0
    lsl	r2, r2, #25
    lsr	r2, r2, #25
    cmp	r3, r2
    bge	.L_skip_5
    mov	r1, r9
    add	r0, r5, r1
    add	r2, r0, r6
    mov	r1, sl
    add	r1, r8
.L_loop:
    ldrh	r0, [r1, #2]
    strh	r0, [r1, #0]
    add	r1, #2
    add	r3, #1
    ldrb	r4, [r2, #0]
    lsl	r0, r4, #25
    lsr	r0, r0, #25
    cmp	r3, r0
    blt	.L_loop
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r7, #2
    add	sl, r7
    add	r1, #2
    add	r4, #1
    add	r2, r6, #0
    add	r0, r6, r5
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r7, =0x00004B08
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r4, #0
    add	r2, r6, #0
    add	r0, r2, r5
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r1, =0x00004B08
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_2
    movs	r0, #198
    add	r1, r5, #0
    mul	r1, r0
    mov	r9, r3
    ldr	r7, =0x000044B8
    add	r0, r3, r7
    add	r0, r0, r1
    mov	r8, r0
    mov	sl, r4
.L_loop_4:
    ldr	r7, =0x000044B8
    add	r0, r3, r7
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    cmp	r0, ip
    bne	.L_skip_6
    add	r0, r2, r5
    lsl	r5, r0, #2
    add	r2, r5, r3
    ldr	r6, =0x00004B08
    add	r2, r2, r6
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #25
    sub	r1, #1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =0xFFFC07FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    add	r3, r4, #0
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r3, r0
    bge	.L_skip_5
    mov	r1, r9
    add	r0, r5, r1
    add	r2, r0, r6
    mov	r1, sl
    add	r1, r8
.L_loop_3:
    ldrh	r0, [r1, #2]
    strh	r0, [r1, #0]
    add	r1, #2
    add	r3, #1
    ldr	r0, [r2, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r3, r0
    blt	.L_loop_3
.L_skip_5:
    bl	UpdateHeadChecksum
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r7, #2
    add	sl, r7
    add	r1, #2
    add	r4, #1
    add	r2, r6, #0
    add	r0, r2, r5
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r7, =0x00004B08
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop_4
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
