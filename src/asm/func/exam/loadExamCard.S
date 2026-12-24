.file "loadExamCard.S"
.thumb
LoadExamCard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #20
    str	r0, [sp, #0]
    add	r4, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #4]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #8
    ldr	r0, =card_bitmaps
    add	r3, r1, r0
    add	r5, r3, #0
    add	r5, #64
    movs	r0, #160
    lsl	r0, r0, #2
    add	r6, r3, r0
    movs	r1, #176
    lsl	r1, r1, #2
    add	r1, r3, r1
    str	r1, [sp, #12]
    add	r1, r4, #0
    ldr	r2, [sp, #0]
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    movs	r2, #0
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #1
    b	.L_skip_4
.L_skip_2:
    movs	r0, #0
.L_skip_4:
    mov	r2, r9
    ldr	r3, [sp, #4]
    bl	LoadExamMark
    b	.L_skip_5
.L_skip_3:
    mov	r8, r1
    movs	r0, #0
    add	r2, #1
    str	r2, [sp, #8]
.L_loop_7:
    movs	r4, #0
    add	r0, #1
    mov	sl, r0
.L_loop_3:
    movs	r2, #0
.L_loop:
    ldrb	r7, [r3, #2]
    lsl	r0, r7, #8
    ldrb	r7, [r3, #0]
    orr	r0, r7
    strh	r0, [r1, #0]
    add	r3, #4
    add	r1, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop
    movs	r2, #0
    add	r3, #8
    mov	ip, r3
.L_loop_2:
    ldrb	r3, [r5, #2]
    lsl	r0, r3, #8
    ldrb	r7, [r5, #0]
    orr	r0, r7
    strh	r0, [r1, #0]
    add	r5, #4
    add	r1, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop_2
    mov	r3, ip
    add	r5, #8
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop_3
    movs	r4, #0
    add	r3, #64
    mov	ip, r3
    add	r5, #64
.L_loop_6:
    movs	r2, #0
    add	r4, #1
.L_loop_4:
    ldrb	r3, [r6, #2]
    lsl	r0, r3, #8
    ldrb	r7, [r6, #0]
    orr	r0, r7
    strh	r0, [r1, #0]
    add	r6, #4
    add	r1, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop_4
    movs	r2, #0
    add	r3, r6, #0
    add	r3, #8
.L_loop_5:
    ldr	r6, [sp, #12]
    ldrb	r6, [r6, #2]
    lsl	r0, r6, #8
    ldr	r7, [sp, #12]
    ldrb	r7, [r7, #0]
    orr	r0, r7
    strh	r0, [r1, #0]
    ldr	r0, [sp, #12]
    add	r0, #4
    str	r0, [sp, #12]
    add	r1, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop_5
    add	r6, r3, #0
    add	r0, #8
    str	r0, [sp, #12]
    cmp	r4, #3
    bls	.L_loop_6
    mov	r3, ip
    add	r6, #64
    add	r0, #64
    str	r0, [sp, #12]
    mov	r0, sl
    cmp	r0, #4
    bls	.L_loop_7
    mov	r2, r9
    cmp	r2, #0
    beq	.L_skip_6
    movs	r4, #0
    lsl	r0, r2, #24
    ldr	r7, =0x00003F3F
    mov	ip, r7
    lsr	r0, r0, #24
    lsl	r2, r0, #8
    orr	r2, r0
    str	r2, [sp, #16]
.L_loop_8:
    mov	sl, ip
    mov	r0, sl
    mov	r7, r8
    ldrh	r7, [r7, #0]
    and	r0, r7
    mov	sl, r0
    ldr	r0, [sp, #16]
    add	sl, r0
    mov	r7, sl
    mov	r2, r8
    strh	r7, [r2, #0]
    movs	r0, #2
    add	r8, r0
    add	r4, #1
    cmp	r4, #159
    bls	.L_loop_8
.L_skip_6:
    ldr	r2, [sp, #4]
    cmp	r2, #1
    bne	.L_skip_7
    movs	r7, #176
    lsl	r7, r7, #2
    add	r1, r1, r7
.L_skip_7:
    movs	r0, #160
    lsl	r0, r0, #2
    add	r3, r3, r0
    add	r5, r5, r0
    add	r6, r6, r0
    ldr	r2, [sp, #12]
    add	r2, r2, r0
    str	r2, [sp, #12]
    ldr	r2, [sp, #8]
    cmp	r2, #4
    bls	.L_skip_3
.L_skip_5:
    ldr	r0, [sp, #0]
    mov	r1, r9
    ldr	r2, [sp, #4]
    bl	LoadCardPictureColors
    add	sp, #20
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
