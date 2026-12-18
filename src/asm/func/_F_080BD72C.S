.file "_F_080BD72C.S"
.thumb
F_080BD72C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    mov	r9, r0
    ldr	r0, =shop_pack_dorothy_s_gift_dir + 0x28
    movs	r1, #189
    lsl	r1, r1, #2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mov	r8, r0
    movs	r6, #0
    movs	r0, #0
    bl	GetCardCollectionCount
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    movs	r7, #0
    mov	r0, r8
    movs	r1, #3
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    cmp	r7, sl
    bge	.L_skip
    cmp	r7, r0
    bge	.L_skip
.L_loop_2:
    bl	F_080E5740
    mov	r1, sl
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    movs	r2, #0
    movs	r4, #1
    ldr	r0, =card_total_number
    add	r1, r7, #1
    str	r1, [sp, #4]
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bgt	.L_skip_2
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r6, #1
    mov	r7, r9
    add	r5, r0, r7
.L_loop:
    ldrh	r7, [r1, #4]
    lsr	r0, r7, #3
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
    cmp	r2, r3
    bne	.L_skip_4
    lsl	r0, r4, #16
    lsr	r0, r0, #16
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    mov	r1, r9
    bl	F_080BD700
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r1, =0x00001FFF
    add	r0, r1, #0
    and	r4, r0
    strh	r4, [r5, #0]
    add	r6, #1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r2, r0, #16
.L_skip_3:
    add	r1, #12
    add	r4, #1
    ldr	r0, =card_total_number
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    ble	.L_loop
.L_skip_2:
    ldr	r7, [sp, #4]
    cmp	r7, sl
    bge	.L_skip
    ldr	r2, [sp, #0]
    cmp	r7, r2
    blt	.L_loop_2
.L_skip:
    cmp	r6, r8
    bge	.L_skip_5
    lsl	r0, r6, #1
    mov	r7, r9
    add	r5, r0, r7
.L_loop_3:
    bl	F_080E5740
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    bl	F_080F24A4
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r2, r6, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    mov	r1, r9
    bl	F_080BD700
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, =0x00001FFF
    add	r1, r0, #0
    add	r0, r4, #0
    and	r0, r1
    strh	r0, [r5, #0]
    add	r5, #2
    add	r6, #1
.L_skip_6:
    cmp	r6, r8
    blt	.L_loop_3
.L_skip_5:
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_7
    mov	r7, r8
.L_loop_4:
    bl	F_080E5740
    mov	r1, r8
    bl	F_080F24A4
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	F_080E5740
    mov	r1, r8
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    lsl	r0, r4, #1
    mov	r2, r9
    add	r5, r0, r2
    ldrh	r6, [r5, #0]
    cmp	r4, r1
    bne	.L_skip_8
    add	r0, r1, #1
    mov	r1, r8
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r1, r0, #16
.L_skip_8:
    lsl	r1, r1, #1
    add	r1, r9
    ldrh	r0, [r1, #0]
    strh	r0, [r5, #0]
    strh	r6, [r1, #0]
    sub	r7, #1
    cmp	r7, #0
    bne	.L_loop_4
.L_skip_7:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
