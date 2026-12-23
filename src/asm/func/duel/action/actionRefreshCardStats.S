.file "actionRefreshCardStats.S"
.thumb
ActionRefreshCardStats:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    ldr	r3, =UnkRam_020214E0
    ldrb	r5, [r3, #2]
    ldr	r4, =Duelist
    movs	r0, #127
    mov	r8, r0
    add	r0, r5, #0
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r4
    ldr	r0, [r4, #48]
    lsr	r0, r0, #12
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    ldrh	r2, [r4, #50]
    lsr	r0, r2, #4
    lsl	r0, r0, #24
    lsr	r6, r0, #24
    ldr	r1, =UnkRam_02021DED - UnkRam_020214E0
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    add	r2, r3, #0
    cmp	r0, #0
    bne	.L_skip
    add	r0, r5, #0
    str	r2, [sp, #0]
    bl	RefreshCardStats
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    ldr	r2, [sp, #0]
    cmp	r1, #5
    beq	.L_skip_2
    cmp	r1, #5
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_2
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #10
    beq	.L_skip_2
    cmp	r1, #15
    bne	.L_skip
.L_skip_2:
    lsl	r1, r6, #8
    orr	r1, r7
    lsl	r1, r1, #16
    ldr	r4, =UnkRam_020214E0
    ldrh	r2, [r4, #0]
    lsr	r0, r2, #15
    orr	r1, r0
    movs	r0, #1
    bl	SetDuelScreenState
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r4, r0
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_4
    .ltorg
.L_skip:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r2, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
