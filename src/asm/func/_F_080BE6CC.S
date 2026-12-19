.file "_F_080BE6CC.S"
.thumb
F_080BE6CC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    ldr	r0, =ScreenWork
    ldr	r5, [r0, #36]
    movs	r1, #0
    mov	r9, r1
.L_loop:
    mov	r0, r9
    movs	r1, #7
    bl	__modsi3
    add	r6, r0, #0
    str	r6, [sp, #0]
    mov	r0, r9
    movs	r1, #7
    bl	__divsi3
    add	r4, r0, #0
    mov	sl, r4
    add	r1, r5, #0
    ldr	r2, =0x0000FFFF
    and	r1, r2
    add	r0, r2, #0
    ldr	r3, =ScreenWork
    ldrh	r3, [r3, #32]
    and	r0, r3
    cmp	r1, r0
    bne	.L_skip
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080BE688
.L_skip:
    lsl	r7, r5, #16
    lsr	r0, r7, #26
    mov	ip, r0
    movs	r3, #0
    lsl	r1, r5, #22
    mov	r8, r1
    ldr	r2, =ScreenWork
    ldrh	r2, [r2, #32]
    lsl	r0, r2, #22
    lsr	r1, r1, #28
    lsr	r0, r0, #28
    cmp	r1, r0
    bne	.L_skip_2
    movs	r3, #1
.L_skip_2:
    add	r0, r6, #0
    add	r1, r4, #0
    mov	r2, ip
    bl	F_080BE55C
    ldr	r3, =ScreenWork
    ldr	r0, [r3, #28]
    add	r0, r9
    bl	F_080BE928
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080BE61C
.L_skip_3:
    add	r1, r5, #0
    ldr	r0, =0x0000FFFF
    and	r1, r0
    ldr	r2, =ScreenWork
    ldrh	r2, [r2, #4]
    and	r0, r2
    cmp	r1, r0
    bne	.L_skip_4
    ldr	r0, [sp, #0]
    mov	r1, sl
    bl	F_080BE644
.L_skip_4:
    lsr	r4, r7, #26
    lsl	r0, r5, #26
    lsr	r0, r0, #26
    mov	r3, r8
    lsr	r1, r3, #28
    bl	GetNumberOfDaysInMonth
    cmp	r4, r0
    bne	.L_skip_5
    ldr	r0, =~SpriteObject_unk_C_10_MASK
    and	r5, r0
    movs	r0, #128
    lsl	r0, r0, #3
    orr	r5, r0
    lsl	r0, r5, #22
    lsr	r0, r0, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, =~SpriteObject_unk_C_6_MASK
    and	r5, r1
    orr	r5, r0
    lsr	r0, r0, #6
    cmp	r0, #12
    bls	.L_skip_6
    and	r5, r1
    movs	r0, #64
    orr	r5, r0
    lsl	r0, r5, #26
    lsr	r0, r0, #10
    movs	r1, #128
    lsl	r1, r1, #9
    add	r0, r0, r1
    lsr	r0, r0, #16
    movs	r1, #63
    and	r0, r1
    sub	r1, #127
    b	.L_skip_7
    .ltorg
.L_skip_5:
    lsr	r0, r7, #26
    add	r0, #1
    movs	r1, #63
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, =0xFFFF03FF
.L_skip_7:
    and	r5, r1
    orr	r5, r0
.L_skip_6:
    movs	r2, #1
    add	r9, r2
    mov	r3, r9
    cmp	r3, #34
    bgt	.L_skip_8
    b	.L_loop
.L_skip_8:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
