.file "_F_0806AB9C.S"
.thumb
F_0806AB9C:
    push	{r4, r5, lr}
    sub	sp, #256
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005654
    add	r5, r0, r1
    ldrb	r1, [r5, #0]
    cmp	r1, #1
    beq	.L_skip
    cmp	r1, #1
    bgt	.L_skip_2
    cmp	r1, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r1, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r4, =str_you_will_see_the_details_of_the_card_5_s
    ldr	r1, =0x00005644
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	GetCardName
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_6
    .ltorg
.L_skip:
    bl	F_08009EA0
    b	.L_skip_7
.L_skip_5:
    bl	F_08003BDC
    lsl	r0, r0, #16
.L_skip_7:
    cmp	r0, #0
    beq	.L_skip_8
.L_skip_6:
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
.L_skip_8:
    movs	r0, #0
    b	.L_skip_9
.L_skip_4:
    bl	F_08009E90
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_9:
    add	sp, #256
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
