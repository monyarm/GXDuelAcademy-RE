.file "_F_080AAAE0.S"
.thumb
F_080AAAE0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    ldr	r0, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    ldr	r0, =CardListData
    add	r1, r1, r0
    mov	sl, r1
    movs	r6, #0
    ldr	r1, =0x000070BC
    add	r1, sl
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x000070BE
    add	r0, sl
    ldr	r1, [sp, #0]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_skip
    ldr	r2, [sp, #0]
    lsl	r1, r2, #2
    mov	r5, sl
    add	r3, r5, r1
    ldr	r2, [r3, #0]
    lsl	r0, r2, #13
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #1
    ble	.L_skip_2
    sub	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #11
    ldr	r1, =0xFFF807FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    movs	r6, #1
    cmp	r4, #0
    bne	.L_skip_3
    lsl	r0, r1, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    ble	.L_skip_3
    sub	r0, #1
    movs	r1, #3
    and	r0, r1
    lsl	r0, r0, #3
    movs	r1, #25
    neg	r1, r1
    ldrb	r2, [r3, #2]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r3, #2]
.L_skip_3:
    ldr	r0, [r3, #0]
    lsl	r1, r0, #11
    lsr	r1, r1, #30
    lsl	r0, r0, #13
    lsr	r2, r0, #24
    cmp	r1, r2
    ble	.L_skip_4
    movs	r0, #3
    and	r2, r0
    lsl	r1, r2, #3
    movs	r0, #25
    neg	r0, r0
    ldrb	r4, [r3, #2]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r3, #2]
.L_skip_4:
    ldr	r1, =0x000070BC
    add	r1, sl
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldr	r0, =CardListScreen
    ldr	r1, =CardListScreen_unk_180C_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #2
    beq	.L_skip_6
.L_skip:
    movs	r0, #0
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldr	r0, [r3, #0]
    lsl	r1, r0, #13
    lsr	r1, r1, #24
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    sub	r1, r1, r0
    cmp	r1, #0
    ble	.L_skip_2
    b	.L_skip
.L_skip_6:
    ldr	r0, [r3, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    bne	.L_skip
.L_skip_2:
    cmp	r6, #0
    bne	.L_skip_8
    mov	r2, sl
    add	r0, r2, r5
    add	r1, r5, #4
    add	r1, sl
    ldr	r4, =0x000070BE
    add	r4, sl
    ldrh	r3, [r4, #0]
    ldr	r5, [sp, #0]
    sub	r2, r3, r5
    sub	r2, #1
    lsl	r2, r2, #2
    bl	LoadDataInWordChuncks
    ldrh	r0, [r4, #0]
    sub	r0, #1
    strh	r0, [r4, #0]
.L_skip_8:
    movs	r1, #0
    movs	r0, #150
    lsl	r0, r0, #5
    add	r0, sl
    str	r0, [sp, #4]
.L_loop_2:
    movs	r2, #0
    mov	r9, r2
    lsl	r2, r1, #1
    movs	r3, #150
    lsl	r3, r3, #5
    ldr	r4, [sp, #4]
    add	r0, r4, r2
    str	r2, [sp, #12]
    add	r5, r1, #1
    str	r5, [sp, #8]
    ldrh	r0, [r0, #0]
    cmp	r9, r0
    bge	.L_skip_9
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #4
    sub	r1, r1, r0
    lsl	r1, r1, #5
    ldr	r4, =0x000012EA
    add	r0, r1, r4
    add	r0, sl
    mov	r8, r0
    ldr	r5, =0x000012E8
    add	r0, r1, r5
    mov	r4, sl
    add	r7, r4, r0
    add	r6, r1, #0
.L_loop:
    ldr	r0, =0x000012E8
    add	r0, sl
    add	r5, r0, r6
    ldrh	r0, [r5, #0]
    ldr	r1, [sp, #0]
    cmp	r0, r1
    bne	.L_skip_10
    mov	r0, sl
    add	r4, r0, r3
    add	r4, r4, r2
    ldrh	r1, [r4, #0]
    mov	r3, r9
    sub	r2, r1, r3
    sub	r2, #1
    lsl	r2, r2, #1
    add	r0, r7, #0
    mov	r1, r8
    bl	LoadDataInWordChuncks
    ldrh	r0, [r4, #0]
    sub	r0, #1
    strh	r0, [r4, #0]
.L_skip_10:
    ldrh	r0, [r5, #0]
    ldr	r4, [sp, #0]
    cmp	r0, r4
    bls	.L_skip_11
    sub	r0, #1
    strh	r0, [r5, #0]
.L_skip_11:
    movs	r5, #2
    add	r8, r5
    add	r7, #2
    add	r6, #2
    movs	r0, #1
    add	r9, r0
    ldr	r2, [sp, #12]
    movs	r3, #150
    lsl	r3, r3, #5
    mov	r1, sl
    add	r0, r1, r3
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r9, r0
    blt	.L_loop
.L_skip_9:
    ldr	r1, [sp, #8]
    cmp	r1, #9
    ble	.L_loop_2
    movs	r0, #1
.L_skip_7:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
