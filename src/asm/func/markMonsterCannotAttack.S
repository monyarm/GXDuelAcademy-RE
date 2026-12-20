.file "markMonsterCannotAttack.S"
.thumb
MarkMonsterCannotAttack:
    push	{r4, r5, r6, lr}
    ldr	r6, =UnkRam_020214E0
    ldrh	r0, [r6, #2]
    movs	r4, #128
    and	r4, r0
    lsl	r4, r4, #16
    lsr	r4, r4, #23
    movs	r5, #127
    and	r5, r0
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #12
    bl	SetCardFlag
    add	r0, r4, #0
    add	r1, r5, #0
    movs	r2, #10
    bl	ClearCardFlag
    movs	r0, #145
    lsl	r0, r0, #4
    add	r6, r6, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
    strb	r0, [r6, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
