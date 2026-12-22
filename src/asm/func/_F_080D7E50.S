.file "_F_080D7E50.S"
.thumb
F_080D7E50:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =ShopState
    add	r0, r4, #0
    add	r0, #216
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    movs	r1, #0
    bl	F_080D9B1C
    bl	F_080D9C14
    add	r4, #222
    ldrb	r0, [r4, #0]
    cmp	r0, #14
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
.L_case:
    ldr	r3, =ShopState
    movs	r0, #115
    add	r0, r0, r3
    mov	ip, r0
    ldrb	r4, [r0, #0]
    lsr	r0, r4, #3
    add	r6, r3, #0
    add	r6, #116
    movs	r2, #31
    add	r1, r2, #0
    ldrb	r5, [r6, #0]
    and	r1, r5
    lsl	r1, r1, #5
    orr	r1, r0
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    lsl	r0, r0, #2
    add	r1, r1, r0
    add	r0, r1, #0
    and	r0, r2
    lsl	r0, r0, #3
    movs	r5, #7
    mov	r9, r5
    and	r5, r4
    orr	r5, r0
    mov	r0, ip
    strb	r5, [r0, #0]
    lsr	r1, r1, #5
    and	r1, r2
    movs	r0, #32
    neg	r0, r0
    mov	r8, r0
    mov	r4, r8
    ldrb	r0, [r6, #0]
    and	r4, r0
    orr	r4, r1
    strb	r4, [r6, #0]
    lsl	r0, r5, #24
    lsr	r0, r0, #27
    and	r2, r4
    lsl	r2, r2, #5
    orr	r2, r0
    add	r1, r2, #0
    add	r7, r3, #0
    cmp	r1, #255
    bls	.L_skip_3
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    mov	r1, r9
    and	r5, r1
    mov	r2, ip
    strb	r5, [r2, #0]
    mov	r3, r8
    and	r4, r3
    strb	r4, [r6, #0]
    add	r0, r7, #0
    add	r0, #224
    movs	r2, #0
    strb	r2, [r0, #0]
    add	r1, r7, #0
    add	r1, #222
    movs	r0, #1
    strb	r0, [r1, #0]
    add	r1, #4
    movs	r0, #2
    strb	r0, [r1, #0]
    ldr	r0, =REG_BG1HOFS
    strh	r2, [r0, #0]
    b	.L_skip_2
    .ltorg
.L_skip_3:
    movs	r0, #128
    lsl	r0, r0, #1
    cmp	r0, r1
    bcs	.L_skip_4
    movs	r0, #0
    b	.L_skip_5
.L_skip_4:
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #240
    bls	.L_skip_5
    movs	r0, #240
.L_skip_5:
    ldr	r1, =REG_WIN0H
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    strh	r0, [r1, #0]
    ldr	r3, =REG_BG1HOFS
    add	r0, r7, #0
    add	r0, #115
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #3
    add	r1, r7, #0
    add	r1, #116
    movs	r0, #31
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    strh	r0, [r3, #0]
    b	.L_skip_2
    .ltorg
.L_case_2:
    bl	F_080D94D0
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r4, =ShopState
    add	r5, r4, #0
    add	r5, #226
    ldrb	r0, [r5, #0]
    bl	F_080D92B4
    add	r2, r0, #0
    cmp	r2, #0
    beq	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    ldrb	r1, [r5, #0]
    add	r0, r4, #0
    add	r0, #222
    strb	r1, [r0, #0]
    strb	r2, [r5, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    bl	F_080D9794
    cmp	r0, #0
    bne	.L_skip_9
    b	.L_skip_2
.L_skip_9:
    b	.L_skip_10
.L_case_4:
    bl	F_080D9794
    cmp	r0, #0
    bne	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    ldr	r4, =ShopState
    ldr	r0, [r4, #112]
    ldr	r1, =~ShopState_unk_70_13_MASK
    and	r0, r1
    str	r0, [r4, #112]
    add	r5, r4, #0
    add	r5, #226
    ldrb	r0, [r5, #0]
    bl	F_080D9398
    ldrb	r1, [r5, #0]
    add	r4, #222
    movs	r0, #0
    strb	r1, [r4, #0]
    strb	r0, [r5, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0xF000
    .hword 0xFACE, 0xE0F4   @ @	<UNDEFINED> instruction: 0xfacee0f4
.L_case_6:
    bl	F_080D871C
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_skip_12
    cmp	r5, #1
    beq	.L_skip_10
    b	.L_skip_2
.L_skip_12:
    ldr	r4, =ShopState
    add	r1, r4, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r1, =text_517
    cmp	r0, #0
    beq	.L_skip_13
    add	r1, #20
.L_skip_13:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #1
    bl	ShopDialogueShow
    add	r0, r4, #0
    add	r0, #224
    strb	r5, [r0, #0]
    add	r1, r4, #0
    add	r1, #222
    b	.L_skip_14
    .ltorg
.L_case_7:
    bl	F_080D9648
    cmp	r0, #0
    bne	.L_skip_15
    b	.L_skip_2
.L_skip_15:
    bl	F_080D98C8
    bl	F_080D7B5C
    movs	r0, #0
    movs	r1, #0
    bl	F_080D9B1C
    ldr	r2, =ShopState
    add	r4, r2, #0
    add	r4, #118
    ldrb	r5, [r4, #0]
    lsl	r0, r5, #30
    lsr	r0, r0, #30
    cmp	r0, #2
    bgt	.L_skip_16
    cmp	r0, #1
    blt	.L_skip_16
    ldr	r0, =0xFFFFFC03
    ldrh	r1, [r4, #0]
    and	r0, r1
    movs	r3, #144
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r5, [r4, #0]
    and	r0, r5
    movs	r1, #2
    orr	r0, r1
    b	.L_skip_17
    .ltorg
.L_skip_16:
    ldr	r2, =ShopState
    add	r4, r2, #0
    add	r4, #118
    ldr	r0, =0xFFFFFC03
    ldrh	r1, [r4, #0]
    and	r0, r1
    movs	r1, #96
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
.L_skip_17:
    strb	r0, [r4, #0]
    add	r7, r2, #0
    add	r1, r7, #0
    add	r1, #222
    movs	r0, #7
    strb	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_case_8:
    bl	F_080D893C
    b	.L_skip_2
.L_case_9:
    bl	F_080D871C
    cmp	r0, #0
    beq	.L_skip_10
    cmp	r0, #1
    beq	.L_skip_18
    b	.L_skip_2
.L_skip_10:
    bl	ShopService
    ldr	r0, =ShopState
    add	r0, #222
    movs	r1, #3
    strb	r1, [r0, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r2, =ShopState
    ldr	r0, [r2, #112]
    ldr	r1, =~ShopState_unk_70_13_MASK
    and	r0, r1
    str	r0, [r2, #112]
    add	r1, r2, #0
    add	r1, #224
    movs	r0, #0
    strb	r0, [r1, #0]
    b	.L_skip_19
    .ltorg
.L_case_10:
    .hword 0xF001
    .ifdef REGION_JP
    .hword 0xFB2A, 0x2800
    .else
    .hword 0xFB2E, 0x2800   @ smlad	r8, lr, r0, r2
    .endif
    bne	.L_skip_20
    b	.L_skip_2
.L_skip_20:
    ldr	r2, =ShopState
    add	r3, r2, #0
    add	r3, #115
    movs	r0, #7
    neg	r0, r0
    ldrb	r5, [r3, #0]
    and	r0, r5
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_19:
    add	r2, #222
    movs	r0, #6
    strb	r0, [r2, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_11:
    bl	F_080D8F48
    b	.L_skip_21
.L_case_12:
    ldr	r4, =ShopState
    add	r1, r4, #0
    add	r1, #224
    movs	r0, #0
    strb	r0, [r1, #0]
    bl	F_080D871C
    add	r1, r0, #0
    cmp	r1, #0
    beq	.L_skip_22
    cmp	r1, #1
    beq	.L_skip_23
    b	.L_skip_2
    .ltorg
.L_skip_22:
    bl	ShopService
.L_skip_8:
    add	r1, r4, #0
    add	r1, #222
    movs	r0, #3
    strb	r0, [r1, #0]
    b	.L_skip_2
.L_skip_23:
    add	r0, r4, #0
    add	r0, #216
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =text_515
    cmp	r1, #0
    beq	.L_skip_24
    .ifdef REGION_JP
    add	r0, #16
    .else
    add	r0, #12
    .endif
.L_skip_24:
    movs	r1, #1
    movs	r2, #1
    bl	ShopDialogueShow
    add	r1, r4, #0
    add	r1, #222
    b	.L_skip_14
    .ltorg
.L_case_13:
    bl	F_080D87D8
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =ShopState
    add	r0, r4, #0
    add	r0, #225
    ldrb	r0, [r0, #0]
    cmp	r0, #8
    bne	.L_skip_25
    add	r2, r4, #0
    add	r2, #222
    movs	r0, #0
    movs	r1, #14
    strb	r1, [r2, #0]
    add	r1, r4, #0
    add	r1, #226
    strb	r0, [r1, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    add	r1, r4, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r1, =text_517
    cmp	r0, #0
    beq	.L_skip_26
    add	r1, #20
.L_skip_26:
    add	r0, r1, #0
    movs	r1, #1
    movs	r2, #1
    bl	ShopDialogueShow
    add	r1, r4, #0
    add	r1, #224
    movs	r0, #0
    strb	r0, [r1, #0]
    sub	r1, #2
.L_skip_14:
    movs	r0, #13
    strb	r0, [r1, #0]
    b	.L_skip_2
    .ltorg
.L_case_14:
    bl	F_080D9794
.L_skip_21:
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =ShopState
    add	r3, r0, #0
    add	r3, #222
    movs	r2, #0
    movs	r1, #14
    strb	r1, [r3, #0]
    add	r0, #226
    strb	r2, [r0, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_15:
    bl	F_080D9648
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =ShopState
    add	r3, r1, #0
    add	r3, #226
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_skip_27
    add	r1, #119
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FBFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_27:
    ldrb	r0, [r3, #0]
    add	r1, #222
    movs	r2, #0
    strb	r0, [r1, #0]
    strb	r2, [r3, #0]
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
