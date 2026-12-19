.file "conditionForgivingMaiden.S"
.thumb
ConditionForgivingMaiden:
@ name: low confidence, shared by #5193; #5196; The Forgiving Maiden
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_6
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =0x000013F5
    movs	r2, #0
    bl	CountEffectCandidates
    cmp	r0, #0
    bgt	.L_skip_7
.L_skip_6:
    movs	r0, #0
    b	.L_return_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #1
.L_return_4:
    pop	{r4}
    pop	{r1}
    bx	r1
