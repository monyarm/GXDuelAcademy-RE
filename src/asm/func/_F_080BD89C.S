.file "_F_080BD89C.S"
.thumb
F_080BD89C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    str	r1, [sp, #0]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r4, r0, #0
    lsl	r1, r4, #4
    ldr	r0, =shop_pack_dorothy_s_gift_dir + 0x28
    add	r1, r1, r0
    str	r1, [sp, #4]
    bl	F_080E5740
    ldr	r1, =0x00004650
    bl	F_080F24A4
    str	r0, [sp, #8]
    ldr	r0, [sp, #4]
    ldrh	r0, [r0, #4]
    mov	r9, r0
    movs	r1, #0
    mov	sl, r1
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r2, =0x00004C08
    add	r3, r0, r2
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #24
    lsr	r0, r1, #25
    cmp	r0, #0
    beq	.L_skip
    add	r1, r0, #0
    sub	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip:
    cmp	r4, #47
    bne	.L_skip_2
    ldr	r0, [sp, #0]
    bl	F_080BD72C
    b	.L_skip_3
    .ltorg
.L_loop:
    mov	r0, sl
    lsl	r2, r0, #1
    ldr	r1, [sp, #0]
    add	r2, r2, r1
    movs	r0, #7
    mov	r1, r8
    and	r1, r0
    lsl	r0, r1, #13
    ldr	r1, =0x00001FFF
    and	r4, r1
    orr	r0, r4
    strh	r0, [r2, #0]
    movs	r2, #1
    add	sl, r2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r7, #0
.L_loop_2:
    movs	r0, #4
    sub	r0, r0, r7
    mov	r8, r0
    ldr	r0, [sp, #4]
    ldr	r1, [r0, #0]
    mov	r2, r8
    lsl	r0, r2, #3
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    ldrh	r5, [r0, #4]
    ldr	r1, =thresholds_17F0DC4
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldr	r1, [sp, #8]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_skip_5
    cmp	r6, #0
    beq	.L_skip_5
    cmp	r5, #0
    beq	.L_skip_5
    bl	F_080E5740
    add	r1, r5, #0
    bl	F_080F24A4
    lsl	r0, r0, #1
    add	r0, r0, r6
    ldrh	r4, [r0, #0]
    add	r0, r4, #0
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #0
    beq	.L_skip_5
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcc	.L_loop
.L_skip_5:
    add	r7, #1
    cmp	r7, #3
    ble	.L_loop_2
.L_skip_4:
    ldr	r2, [sp, #4]
    ldr	r0, [r2, #0]
    ldr	r6, [r0, #0]
    ldrh	r5, [r0, #4]
    cmp	sl, r9
    bge	.L_skip_6
    mov	r1, sl
    lsl	r0, r1, #1
    ldr	r2, [sp, #0]
    add	r7, r0, r2
.L_loop_3:
    bl	F_080E5740
    add	r1, r5, #0
    bl	F_080F24A4
    lsl	r0, r0, #1
    add	r0, r0, r6
    ldrh	r4, [r0, #0]
    mov	r0, sl
    lsl	r2, r0, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    ldr	r1, [sp, #0]
    bl	F_080BD700
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_7
    add	r0, r4, #0
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #0
    beq	.L_skip_7
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_skip_7
    ldr	r1, =0x00001FFF
    add	r0, r1, #0
    and	r4, r0
    strh	r4, [r7, #0]
    add	r7, #2
    movs	r2, #1
    add	sl, r2
.L_skip_7:
    cmp	sl, r9
    blt	.L_loop_3
.L_skip_6:
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r6, =0x00001FFF
    ldr	r5, [sp, #0]
    movs	r1, #224
    lsl	r1, r1, #8
    mov	r8, r1
    mov	r7, r9
.L_loop_4:
    ldrh	r1, [r5, #0]
    mov	r4, r8
    and	r4, r1
    lsr	r4, r4, #13
    add	r0, r6, #0
    and	r0, r1
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r4, r4, #13
    and	r0, r6
    orr	r4, r0
    strh	r4, [r5, #0]
    add	r5, #2
    sub	r7, #1
    cmp	r7, #0
    bne	.L_loop_4
.L_skip_8:
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_3
    mov	r7, r9
.L_loop_5:
    bl	F_080E5740
    mov	r1, r9
    bl	F_080F24A4
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	F_080E5740
    mov	r1, r9
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    lsl	r0, r4, #1
    ldr	r2, [sp, #0]
    add	r5, r0, r2
    ldrh	r6, [r5, #0]
    cmp	r4, r1
    bne	.L_skip_9
    add	r0, r1, #1
    mov	r1, r9
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_9:
    lsl	r1, r1, #1
    ldr	r0, [sp, #0]
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    strh	r0, [r5, #0]
    strh	r6, [r1, #0]
    sub	r7, #1
    cmp	r7, #0
    bne	.L_loop_5
.L_skip_3:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
