.file "_F_08023D6C.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #308
    ldr	r6, =0x0201FD00
    ldr	r0, =0x000007CC
    add	r4, r6, r0
    ldrb	r3, [r4, #0]
    lsl	r2, r3, #24
    lsr	r1, r2, #25
    add	r7, r6, #0
    cmp	r1, #5
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, #5
    bgt	.L_skip_3
    cmp	r1, #2
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    cmp	r1, #2
    bgt	.L_skip_6
    cmp	r1, #1
    beq	.L_skip_7
    bl	F_08024F4C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r1, #3
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r1, #4
    bne	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    bl	F_08024F4C
.L_skip_3:
    cmp	r1, #7
    bne	.L_skip_12
    bl	F_08024628
.L_skip_12:
    cmp	r1, #7
    bge	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    cmp	r1, #10
    bne	.L_skip_15
    bl	F_080246B0
.L_skip_15:
    cmp	r1, #100
    bne	.L_skip_16
    bl	F_08024F14
.L_skip_16:
    bl	F_08024F4C
.L_skip_7:
    ldr	r5, =0x00000545
    add	r0, r6, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #1
    bhi	.L_skip_17
    lsr	r0, r2, #25
    add	r0, #4
    lsl	r0, r0, #1
    and	r1, r3
    orr	r1, r0
    strb	r1, [r4, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r1, =0x03000040
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =0x0000F061
    ldr	r1, =0x00000544
    add	r4, r6, r1
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    bl	F_08026E60
    movs	r7, #0
    ldrb	r4, [r4, #0]
    lsr	r0, r4, #1
    cmp	r7, r0
    bge	.L_skip_20
    ldr	r3, =0x00000544
    add	r5, r6, r3
    movs	r0, #193
    lsl	r0, r0, #2
    add	r4, r6, r0
.L_loop:
    mov	r0, sp
    strh	r7, [r0, #0]
    add	r0, #2
    add	r1, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000F062
    mov	r1, sp
    movs	r2, #26
    bl	F_08026F30
    add	r4, #24
    add	r7, #1
    ldrb	r1, [r5, #0]
    lsr	r0, r1, #1
    cmp	r7, r0
    blt	.L_loop
.L_skip_20:
    ldr	r0, =0x0000F064
    ldr	r1, =0x0201FD00
    ldr	r2, =0x00000544
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsr	r1, r1, #1
    bl	F_08026E60
    ldr	r1, =0x02020630
    ldr	r3, =0x00000352
    add	r1, r1, r3
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
.L_skip_19:
    ldr	r2, =0x0201FD00
    ldr	r5, =0x000007CC
    add	r2, r2, r5
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r3
    b	.L_skip_21
    .ltorg
.L_skip_5:
    movs	r1, #193
    lsl	r1, r1, #2
    add	r0, r6, r1
    movs	r1, #1
    bl	F_080083F8
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    bl	F_08024F40
.L_skip_9:
    bl	F_080084A4
    cmp	r0, #0
    bne	F_08023F06
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	F_08023F06
.L_skip_11:
    ldr	r1, =0x03000040
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r0, =0x02020630
    ldr	r3, =0x00000352
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_skip_22
.L_skip_18:
    bl	F_0802F9C4
F_08023F06:
    movs	r0, #1
    bl	F_08025022
    .ltorg
.L_skip_22:
    ldr	r4, =0x000007CC
    add	r3, r7, r4
    ldrb	r2, [r3, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    b	F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip_23
    movs	r5, #241
    lsl	r5, r5, #3
    add	r2, r6, r5
    bl	F_08024716
.L_skip_23:
    ldr	r2, =0x00000544
    add	r2, r2, r6
    mov	r8, r2
    ldrb	r5, [r2, #0]
    lsl	r3, r5, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r5, #193
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #25
    sub	r3, #1
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mov	r9, r1
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	F_0806162C
    movs	r2, #250
    lsl	r2, r2, #3
    add	r1, r6, r2
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_24
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    movs	r1, #200
    bl	F_08024F40
    .ltorg
.L_skip_24:
    ldr	r0, =0x000007D4
    add	r3, r6, r0
    ldr	r2, =D_097D9BEC
    movs	r0, #0
    ldrsh	r1, [r1, r0]
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r2, #4
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_skip_25
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #200
    bl	F_08024F40
    .ltorg
.L_skip_25:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r3, r2, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    movs	r2, #0
    mov	sl, r2
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, =0x00000305
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #4
    beq	.L_skip_28
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r1, r0
    orr	r1, r0
    lsr	r1, r1, #31
    mov	sl, r1
.L_skip_28:
    mov	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    ldr	r2, =card_number_to_id
    mov	r8, r2
    cmp	r0, #4
    bne	.L_skip_29
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_29
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r5, =PlayerDuelData
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x0000146F
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_30
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #6
    beq	.L_skip_29
    movs	r0, #1
    mov	sl, r0
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    movs	r1, #1
    mov	sl, r1
.L_skip_29:
    ldr	r4, =PlayerDuelData
    ldr	r6, =0x0201FD00
    ldr	r2, =0x00000544
    add	r7, r6, r2
    ldrb	r3, [r7, #0]
    lsl	r5, r3, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x0000147E
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_31
    movs	r4, #0
    mov	sl, r4
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r5, =0x00000306
    add	r1, r1, r5
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_31:
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_32
    ldrb	r7, [r7, #0]
    lsr	r0, r7, #1
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, =0x00000306
    add	r1, r1, r4
    movs	r0, #8
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    b	.L_skip_32
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r0, =0x00000306
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_32
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #200
    bl	F_08024F40
    .ltorg
.L_skip_32:
    ldr	r2, =0x0201FD00
    ldr	r3, =0x00000544
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r3, r0, #24
    movs	r1, #251
    lsl	r1, r1, #3
    add	r0, r2, r1
    movs	r1, #0
    strb	r3, [r0, #0]
    ldr	r4, =0x000007CE
    add	r0, r2, r4
    strb	r1, [r0, #0]
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r1, =0x00000306
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    add	r7, r2, #0
    cmp	r0, #0
    bge	.L_skip_33
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r7
    ldr	r2, =0x00000306
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_33
    ldr	r4, =PlayerDuelData
    add	r2, r3, #0
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip_34
    cmp	r3, #5
    bgt	.L_skip_35
    cmp	r3, #0
    beq	.L_skip_34
    b	.L_skip_36
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    cmp	r3, #10
    bne	.L_skip_36
.L_skip_34:
    ldr	r2, =0x0201FD00
    ldr	r3, =0x00000544
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r5, #251
    lsl	r5, r5, #3
    add	r2, r2, r5
    ldrb	r1, [r2, #0]
    movs	r2, #255
    bl	F_080184C0
.L_skip_36:
    ldr	r0, =0x0201FD00
    ldr	r1, =0x000007CC
    add	r0, r0, r1
    movs	r1, #1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #200
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	F_08025020
    .ltorg
.L_skip_33:
    ldr	r3, =0x000007C6
    add	r0, r7, r3
    movs	r1, #0
    movs	r3, #128
    strb	r3, [r0, #0]
    ldr	r4, =0x000007C7
    add	r0, r7, r4
    strb	r1, [r0, #0]
    ldr	r5, =0x000007CC
    add	r4, r7, r5
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r6, =PlayerDuelData
    ldr	r1, =0x00000544
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #24
    lsr	r1, r2, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #25
    sub	r2, #1
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    ldr	r0, =0x00002B08
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r5, r0
    cmp	r5, #5
    beq	.L_skip_37
    cmp	r5, #5
    bgt	.L_skip_38
    cmp	r5, #0
    beq	.L_skip_37
    b	F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_38:
    cmp	r5, #10
    beq	.L_skip_37
    b	F_08023F06
.L_skip_37:
    ldr	r2, =0x00000544
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #1
    bl	F_08022084
    b	F_08023F06
    .ltorg
.L_skip_14:
    bl	HandleWinCondition
    mov	r9, r0
    cmp	r0, #0
    beq	.L_skip_39
    movs	r5, #241
    lsl	r5, r5, #3
    add	r2, r6, r5
    b	F_08024716
.L_skip_39:
    ldr	r2, =0x00000544
    add	r7, r6, r2
    ldrb	r3, [r7, #0]
    lsr	r1, r3, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r4, #187
    lsl	r4, r4, #2
    add	r4, r4, r6
    mov	r8, r4
    add	r0, r8
    bl	F_080233A4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_40
    add	r3, sp, #256
    ldrb	r0, [r7, #0]
    lsl	r2, r0, #24
    lsr	r1, r2, #25
    strh	r1, [r3, #0]
    add	r5, r0, #0
    cmp	r1, #1
    bls	.L_skip_41
    add	r0, sp, #260
    add	r4, sp, #284
    movs	r1, #1
    strh	r1, [r3, #2]
    lsl	r2, r5, #24
    lsr	r2, r2, #25
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r8
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldrb	r7, [r7, #0]
    lsr	r0, r7, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    movs	r5, #181
    lsl	r5, r5, #2
    add	r0, r6, r5
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    b	.L_skip_42
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_41:
    add	r0, sp, #260
    mov	r1, r9
    strh	r1, [r3, #2]
    lsr	r2, r2, #25
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r8
    movs	r2, #24
    bl	LoadDataInWordChuncks
.L_skip_42:
    ldr	r0, =0x0000F071
    add	r1, sp, #256
    movs	r2, #52
    bl	F_08026F30
    ldr	r1, =0x02020630
    ldr	r2, =0x00000351
    add	r1, r1, r2
    movs	r0, #65
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r2, =0x0201FD00
    ldr	r4, =0x000007CC
    add	r2, r2, r4
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r3
    b	.L_skip_21
    .ltorg
.L_skip_40:
    ldrb	r7, [r7, #0]
    lsl	r4, r7, #24
    lsr	r0, r4, #25
    cmp	r0, #1
    bls	.L_skip_43
    ldr	r5, =0x000007D4
    add	r3, r6, r5
    add	r1, r0, #0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r8
    add	r2, r1, #0
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    movs	r4, #181
    lsl	r4, r4, #2
    add	r2, r6, r4
    add	r1, r1, r2
    ldr	r2, [r3, #0]
    bl	CallFunctionBxR2
    sub	r5, #14
    add	r1, r6, r5
    b	.L_skip_44
    .ltorg
.L_skip_43:
    ldr	r0, =0x000007D4
    add	r2, r6, r0
    lsr	r1, r4, #25
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r8
    ldr	r2, [r2, #0]
    movs	r1, #0
    bl	CallFunctionBxR2
    ldr	r2, =0x000007C6
    add	r1, r6, r2
.L_skip_44:
    strb	r0, [r1, #0]
    ldr	r2, =0x0201FD00
    ldr	r3, =0x000007C6
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_45
    b	F_08023F06
.L_skip_45:
    ldr	r1, =0x02020630
    ldr	r4, =0x00000351
    add	r1, r1, r4
    movs	r0, #64
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, =0x000007CC
    add	r2, r2, r0
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #20
.L_skip_21:
    orr	r0, r1
    strb	r0, [r2, #0]
    b	F_08023F06
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
