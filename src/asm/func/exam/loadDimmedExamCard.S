.file "loadDimmedExamCard.S"
.thumb
LoadDimmedExamCard:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #152
    mov	sl, r0
    add	r6, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #128]
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    str	r3, [sp, #132]
    lsl	r4, r0, #16
    lsr	r4, r4, #16
    add	r0, r4, #0
    bl	CardIdToNumber
    add	r5, r0, #0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    add	r0, r4, #0
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r0
    lsl	r1, r1, #8
    ldr	r0, =card_bitmaps
    add	r4, r1, r0
    add	r7, r4, #0
    add	r7, #64
    movs	r0, #160
    lsl	r0, r0, #2
    add	r0, r0, r4
    mov	r8, r0
    movs	r1, #176
    lsl	r1, r1, #2
    add	r1, r1, r4
    mov	r9, r1
    lsl	r5, r5, #7
    ldr	r0, =card_palettes
    add	r1, r5, r0
    mov	r2, sl
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    mov	r0, sp
    movs	r2, #64
    movs	r3, #12
    bl	MakeGrayLevels
    movs	r1, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #1
    b	.L_skip_4
.L_skip_2:
    movs	r0, #0
.L_skip_4:
    add	r1, r6, #0
    ldr	r2, [sp, #128]
    ldr	r3, [sp, #132]
    bl	LoadDimmedExamMark
    b	.L_skip_5
.L_skip_3:
    mov	ip, r6
    movs	r0, #0
    add	r1, #1
    str	r1, [sp, #140]
.L_loop_7:
    movs	r3, #0
    add	r0, #1
    str	r0, [sp, #136]
.L_loop_3:
    movs	r2, #0
.L_loop:
    movs	r0, #255
    ldrh	r5, [r4, #0]
    and	r0, r5
    lsl	r0, r0, #1
    mov	r5, sp
    add	r1, r5, r0
    movs	r0, #255
    ldrh	r5, [r4, #2]
    and	r0, r5
    lsl	r0, r0, #1
    add	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    strh	r0, [r6, #0]
    add	r4, #4
    add	r6, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop
    movs	r2, #0
    add	r4, #8
    mov	sl, r4
    movs	r5, #255
.L_loop_2:
    add	r0, r5, #0
    ldrh	r1, [r7, #0]
    and	r0, r1
    lsl	r0, r0, #1
    mov	r4, sp
    add	r1, r4, r0
    add	r0, r5, #0
    ldrh	r4, [r7, #2]
    and	r0, r4
    lsl	r0, r0, #1
    add	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    strh	r0, [r6, #0]
    add	r7, #4
    add	r6, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop_2
    mov	r4, sl
    add	r7, #8
    add	r3, #1
    cmp	r3, #3
    bls	.L_loop_3
    movs	r3, #0
    add	r4, #64
    mov	sl, r4
    add	r7, #64
    str	r7, [sp, #144]
.L_loop_6:
    movs	r2, #0
    add	r3, #1
    str	r3, [sp, #148]
.L_loop_4:
    movs	r0, #255
    mov	r5, r8
    ldrh	r5, [r5, #0]
    and	r0, r5
    lsl	r0, r0, #1
    mov	r7, sp
    add	r1, r7, r0
    movs	r0, #255
    mov	r3, r8
    ldrh	r3, [r3, #2]
    and	r0, r3
    lsl	r0, r0, #1
    add	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    strh	r0, [r6, #0]
    movs	r4, #4
    add	r8, r4
    add	r6, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop_4
    movs	r2, #0
    mov	r3, r8
    add	r3, #8
    movs	r4, #255
.L_loop_5:
    add	r0, r4, #0
    mov	r5, r9
    ldrh	r5, [r5, #0]
    and	r0, r5
    lsl	r0, r0, #1
    mov	r7, sp
    add	r1, r7, r0
    add	r0, r4, #0
    mov	r5, r9
    ldrh	r5, [r5, #2]
    and	r0, r5
    lsl	r0, r0, #1
    add	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    ldrb	r1, [r1, #0]
    orr	r0, r1
    strh	r0, [r6, #0]
    movs	r7, #4
    add	r9, r7
    add	r6, #2
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop_5
    mov	r8, r3
    movs	r0, #8
    add	r9, r0
    ldr	r3, [sp, #148]
    cmp	r3, #3
    bls	.L_loop_6
    mov	r4, sl
    ldr	r7, [sp, #144]
    movs	r1, #64
    add	r8, r1
    add	r9, r1
    ldr	r0, [sp, #136]
    cmp	r0, #4
    bhi	.L_skip_6
    b	.L_loop_7
.L_skip_6:
    ldr	r2, [sp, #128]
    cmp	r2, #0
    beq	.L_skip_7
    movs	r3, #0
    lsl	r0, r2, #24
    ldr	r5, =0x00003F3F
    mov	sl, r5
    lsr	r0, r0, #24
    lsl	r1, r0, #8
    orr	r1, r0
.L_loop_8:
    mov	r0, sl
    mov	r2, ip
    ldrh	r2, [r2, #0]
    and	r0, r2
    add	r0, r0, r1
    mov	r5, ip
    strh	r0, [r5, #0]
    movs	r0, #2
    add	ip, r0
    add	r3, #1
    cmp	r3, #159
    bls	.L_loop_8
.L_skip_7:
    ldr	r1, [sp, #132]
    cmp	r1, #1
    bne	.L_skip_8
    movs	r2, #176
    lsl	r2, r2, #2
    add	r6, r6, r2
.L_skip_8:
    movs	r0, #160
    lsl	r0, r0, #2
    add	r4, r4, r0
    add	r7, r7, r0
    add	r8, r0
    add	r9, r0
    ldr	r1, [sp, #140]
    cmp	r1, #4
    bhi	.L_skip_5
    b	.L_skip_3
.L_skip_5:
    add	sp, #152
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
