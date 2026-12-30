.file "loadPackedCardPicture.S"
.thumb
LoadPackedCardPicture:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #32
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #4]
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r2, r2, #3
    add	r2, r2, r0
    lsl	r2, r2, #8
    ldr	r3, =card_bitmaps
    add	r6, r2, r3
    add	r5, r1, #0
    movs	r1, #240
    lsl	r1, r1, #1
    add	r6, r6, r1
    movs	r1, #0
    ldr	r2, [sp, #0]
    lsl	r2, r2, #1
    str	r2, [sp, #16]
    lsl	r0, r0, #7
    str	r0, [sp, #20]
    movs	r3, #63
    mov	r9, r3
    movs	r4, #252
    lsl	r4, r4, #4
    mov	sl, r4
    movs	r7, #1
    str	r7, [sp, #8]
    ldr	r2, [sp, #0]
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    str	r0, [sp, #12]
.L_loop_4:
    str	r5, [sp, #28]
    ldr	r3, [sp, #8]
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #4
    add	r6, r6, r0
    movs	r0, #0
    add	r1, #1
    str	r1, [sp, #24]
.L_loop_2:
    movs	r4, #0
    mov	ip, r4
    add	r0, #1
    mov	r8, r0
.L_loop:
    ldrh	r2, [r6, #0]
    ldrh	r3, [r6, #2]
    ldrh	r4, [r6, #4]
    add	r1, r2, #0
    mov	r7, r9
    and	r1, r7
    add	r0, r2, #0
    mov	r7, sl
    and	r0, r7
    lsl	r0, r0, #2
    orr	r1, r0
    strh	r1, [r5, #0]
    lsr	r2, r2, #12
    movs	r1, #3
    add	r0, r3, #0
    and	r0, r1
    lsl	r0, r0, #4
    orr	r2, r0
    movs	r0, #252
    and	r0, r3
    lsl	r0, r0, #6
    orr	r2, r0
    strh	r2, [r5, #2]
    lsr	r3, r3, #8
    add	r2, r3, #0
    mov	r0, r9
    and	r2, r0
    lsr	r3, r3, #6
    movs	r1, #15
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #2
    orr	r3, r0
    lsl	r3, r3, #8
    orr	r2, r3
    strh	r2, [r5, #4]
    lsr	r4, r4, #4
    add	r0, r4, #0
    mov	r1, r9
    and	r0, r1
    and	r4, r7
    lsl	r4, r4, #2
    orr	r0, r4
    strh	r0, [r5, #6]
    add	r6, #6
    add	r5, #8
    movs	r2, #1
    add	ip, r2
    mov	r3, ip
    cmp	r3, #7
    bls	.L_loop
    mov	r0, r8
    cmp	r0, #7
    bls	.L_loop_2
    movs	r1, #80
    movs	r4, #6
    neg	r4, r4
    asr	r1, r4
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r6, r6, r0
    ldr	r7, [sp, #0]
    cmp	r7, #0
    beq	.L_skip
    movs	r2, #0
    ldr	r3, =0x00003F3F
    ldr	r0, [sp, #12]
    lsl	r1, r0, #8
    orr	r1, r0
.L_loop_3:
    add	r0, r3, #0
    ldr	r4, [sp, #28]
    ldrh	r4, [r4, #0]
    and	r0, r4
    add	r0, r0, r1
    ldr	r7, [sp, #28]
    strh	r0, [r7, #0]
    add	r0, r7, #0
    add	r0, #2
    str	r0, [sp, #28]
    add	r2, #1
    cmp	r2, #255
    bls	.L_loop_3
.L_skip:
    ldr	r1, [sp, #4]
    cmp	r1, #1
    bne	.L_skip_2
    movs	r2, #128
    lsl	r2, r2, #2
    add	r5, r5, r2
.L_skip_2:
    ldr	r1, [sp, #24]
    cmp	r1, #7
    bls	.L_loop_4
    ldr	r3, [sp, #4]
    cmp	r3, #1
    bne	.L_skip_3
    ldr	r4, [sp, #16]
    ldr	r7, =OBJ_PLTT
    add	r0, r4, r7
    ldr	r2, [sp, #20]
    ldr	r3, =card_palettes
    add	r1, r2, r3
    movs	r2, #128
    bl	CopyData
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #160
    lsl	r0, r0, #19
    ldr	r4, [sp, #16]
    add	r0, r4, r0
    ldr	r7, [sp, #20]
    ldr	r2, =card_palettes
    add	r1, r7, r2
    movs	r2, #128
    bl	CopyData
.L_skip_4:
    add	sp, #32
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
