.file "_F_080BE89C.S"
.thumb
F_080BE89C:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r6, r2, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    bl	F_080E6670
    add	r5, r0, #0
    cmp	r5, #0
    beq	.L_skip
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r5, #3
    add	r1, r0, r1
    ldr	r2, =0x00004F0A
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    bne	.L_skip
    cmp	r6, #0
    beq	.L_skip_2
    sub	r2, #2
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #3
    bne	.L_skip_3
    ldr	r4, =str_5_s_7_and_5_s_7
    sub	r2, #2
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #27
    bl	LoadDuelistShortName
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate
    add	r0, r5, #0
    bl	F_080BB7B8
    add	r2, r0, #0
    add	r0, r6, #0
    mov	r1, sp
    bl	ReplaceStringInTemplate
    b	.L_skip_2
    .ltorg
.L_skip_3:
    add	r0, r5, #0
    bl	F_080BB7B8
    add	r1, r0, #0
    add	r0, r6, #0
    bl	F_080E1E08
.L_skip_2:
    movs	r0, #1
    b	.L_skip_4
.L_skip:
    movs	r0, #0
.L_skip_4:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
