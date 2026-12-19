.file "_F_080D9C14.S"
.thumb
F_080D9C14:
    push	{r4, r5, lr}
    ldr	r4, =ShopState
    add	r1, r4, #0
    add	r1, #119
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =DuelPoints - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    bl	F_080D7354
.L_skip:
    add	r0, r4, #0
    add	r0, #222
    ldrb	r0, [r0, #0]
    sub	r0, #1
    cmp	r0, #11
    bls	.L_skip_2
    b	.L_case_2
.L_skip_2:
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
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_3
    .word .L_case_6
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
.L_case_3:
    ldr	r0, =ShopState
    ldr	r0, [r0, #112]
    lsl	r0, r0, #15
    lsr	r0, r0, #28
    bl	F_080D7284
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r5, =ShopState
    b	.L_skip_3
    .ltorg
.L_case_5:
    ldr	r4, =ShopState
    add	r0, r4, #0
    add	r0, #118
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    bl	F_080D7BE8
    bl	F_080D73A4
    bl	F_080D76A4
    add	r4, #112
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #25
    lsr	r0, r0, #26
    bl	F_080D7448
    b	.L_case_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    ldr	r5, =ShopState
    add	r0, r5, #0
    add	r0, #226
    ldrb	r0, [r0, #0]
    cmp	r0, #9
    bne	.L_case_2
.L_skip_3:
    add	r0, r5, #0
    add	r0, #115
    ldrb	r2, [r0, #0]
    movs	r0, #6
    and	r0, r2
    cmp	r0, #0
    beq	.L_case_2
    lsr	r2, r2, #3
    add	r1, r5, #0
    add	r1, #116
    movs	r0, #31
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #5
    orr	r0, r2
    add	r4, r0, #0
    add	r4, #48
    cmp	r4, #80
    bls	.L_skip_4
    movs	r4, #80
.L_skip_4:
    add	r0, r5, #0
    add	r0, #112
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #26
    bl	F_080D7620
    add	r0, r5, #0
    add	r0, #114
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #29
    lsr	r2, r2, #30
    movs	r0, #32
    add	r1, r4, #0
    movs	r3, #100
    bl	F_080D7978
    b	.L_case_2
    .ltorg
.L_case_6:
    ldr	r4, =ShopState
    add	r5, r4, #0
    add	r5, #112
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #26
    bl	F_080D7584
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #25
    lsr	r0, r0, #26
    bl	F_080D7620
    add	r4, #114
    ldrb	r4, [r4, #0]
    lsl	r2, r4, #29
    lsr	r2, r2, #30
    movs	r0, #32
    movs	r1, #48
    movs	r3, #100
    bl	F_080D7978
.L_case_2:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
