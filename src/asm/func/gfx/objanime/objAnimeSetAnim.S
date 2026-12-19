.file "objAnimeSetAnim.S"
.thumb
ObjAnimeSetAnim:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r6, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    ldr	r1, [r4, #0]
    ldr	r0, [r1, #4]
    add	r5, r1, r0
    add	r7, r5, #4
    movs	r0, #1
    mov	r8, r0
    ldrh	r2, [r5, #0]
    cmp	r6, r2
    bcc	.L_skip
    ldr	r0, =str_system_s_opdobj_c
    ldr	r2, =str_anmno_aob_anmsect_header_p_anmsect_anmnu
    movs	r1, #209
    movs	r3, #1
    bl	AgbAssert
.L_skip:
    lsl	r0, r6, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    add	r2, r5, r0
    str	r2, [r4, #8]
    ldrb	r1, [r4, #19]
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    cmp	r3, #0
    beq	.L_skip_2
    ldrb	r5, [r2, #0]
    mov	r8, r5
.L_skip_2:
    mov	r5, r8
    lsl	r0, r5, #2
    add	r5, r2, r0
    cmp	r3, #0
    beq	.L_skip_3
    ldrb	r0, [r2, #0]
    sub	r0, #1
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_skip_4:
    strb	r0, [r4, #13]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldrb	r0, [r4, #14]
    b	.L_skip_6
.L_skip_5:
    ldrb	r0, [r4, #14]
    cmp	r0, #0
    beq	.L_skip_7
    ldrb	r0, [r5, #2]
    ldrb	r1, [r4, #14]
    bl	__udivsi3
    b	.L_skip_6
.L_skip_7:
    movs	r0, #1
.L_skip_6:
    strb	r0, [r4, #12]
    ldrb	r0, [r4, #12]
    cmp	r0, #0
    bne	.L_skip_8
    movs	r0, #1
    strb	r0, [r4, #12]
.L_skip_8:
    movs	r0, #1
    mov	r1, r9
    and	r1, r0
    lsl	r1, r1, #4
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r4, #18]
    and	r0, r2
    orr	r0, r1
    movs	r1, #33
    neg	r1, r1
    and	r0, r1
    strb	r0, [r4, #18]
    ldrh	r1, [r5, #0]
    add	r0, r4, #0
    bl	ObjAnimeGetPattern
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
