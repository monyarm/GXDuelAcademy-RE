.file "_F_08072250.S"
.thumb
F_08072250:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    str	r2, [sp, #8]
    ldr	r0, =0x000003E7
    cmp	r1, r0
    bgt	.L_skip
    movs	r1, #250
    lsl	r1, r1, #2
    str	r1, [sp, #4]
.L_skip:
    ldr	r2, [sp, #8]
    cmp	r2, r0
    bgt	.L_skip_2
    movs	r0, #250
    lsl	r0, r0, #2
    str	r0, [sp, #4]
.L_skip_2:
    ldr	r1, [sp, #4]
    lsl	r1, r1, #2
    str	r1, [sp, #16]
    ldr	r2, [sp, #8]
    lsl	r2, r2, #2
    str	r2, [sp, #24]
    ldr	r0, [sp, #4]
    lsl	r0, r0, #1
    str	r0, [sp, #12]
    ldr	r1, [sp, #8]
    lsl	r1, r1, #1
    str	r1, [sp, #20]
.L_loop:
    bl	F_080E5740
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    bl	F_080F24A4
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    ldr	r1, =card_stats
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_loop
    movs	r0, #192
    lsl	r0, r0, #12
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
    movs	r0, #240
    lsl	r0, r0, #21
    and	r0, r1
    lsr	r0, r0, #25
    ldr	r2, [sp, #0]
    cmp	r0, r2
    bgt	.L_loop
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r4, r0, #1
    mov	r8, r4
    ldr	r1, [sp, #16]
    ldr	r2, [sp, #4]
    add	r0, r1, r2
    lsl	r0, r0, #1
    movs	r1, #9
    bl	F_080F240C
    mov	r9, r0
    ldr	r1, [sp, #24]
    ldr	r2, [sp, #8]
    add	r0, r1, r2
    lsl	r0, r0, #1
    movs	r1, #9
    bl	F_080F240C
    add	r7, r0, #0
    ldr	r1, [sp, #12]
    ldr	r2, [sp, #4]
    add	r0, r1, r2
    movs	r1, #5
    bl	F_080F240C
    add	r6, r0, #0
    ldr	r1, [sp, #20]
    ldr	r2, [sp, #8]
    add	r0, r1, r2
    movs	r1, #5
    bl	F_080F240C
    add	r5, r0, #0
    cmp	r6, r4
    bgt	.L_skip_3
    cmp	r4, r9
    bgt	.L_skip_3
    cmp	r5, r4
    bgt	.L_skip_3
    cmp	r4, r7
    ble	.L_skip_4
.L_skip_3:
    bl	F_080E5740
    movs	r1, #1
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_5
    cmp	r5, r4
    bgt	.L_skip_6
    cmp	r4, r7
    ble	.L_skip_4
.L_skip_6:
    cmp	r6, r8
    bgt	.L_loop
    cmp	r8, r9
    bgt	.L_loop
    b	.L_skip_4
    .ltorg
.L_skip_5:
    cmp	r6, r8
    bgt	.L_skip_7
    cmp	r8, r9
    ble	.L_skip_4
.L_skip_7:
    cmp	r5, r4
    bgt	.L_loop
    cmp	r4, r7
    bgt	.L_loop
.L_skip_4:
    mov	r0, sl
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
