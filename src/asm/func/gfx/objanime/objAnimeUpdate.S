.file "objAnimeUpdate.S"
.thumb
ObjAnimeUpdate:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    ldr	r0, [r4, #8]
    ldrb	r5, [r0, #0]
    add	r7, r5, #0
    movs	r0, #32
    mov	r8, r0
    movs	r0, #32
    ldrb	r1, [r4, #18]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldrb	r0, [r4, #12]
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r0, =str_system_s_opdobj_c
    ldr	r2, =str_pwork_canmwait_0
    movs	r1, #243
    movs	r3, #1
    bl	AgbAssert
.L_skip_2:
    ldrb	r0, [r4, #12]
    sub	r0, #1
    strb	r0, [r4, #12]
    movs	r6, #255
    lsl	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
    ldrb	r0, [r4, #13]
    cmp	r0, r5
    bcc	.L_skip_4
    ldr	r0, =str_system_s_opdobj_c
    ldr	r2, =str_pwork_canmcrntfrm_frmnum
    movs	r1, #247
    movs	r3, #1
    bl	AgbAssert
.L_skip_4:
    ldrb	r1, [r4, #19]
    movs	r0, #8
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    add	r3, r1, #0
    cmp	r2, #0
    beq	.L_skip_5
    ldrb	r0, [r4, #13]
    sub	r0, #1
    strb	r0, [r4, #13]
    and	r0, r6
    lsl	r0, r0, #24
    cmp	r0, #0
    bge	.L_skip_6
    ldrb	r1, [r4, #18]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    sub	r0, r5, #1
    strb	r0, [r4, #13]
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldrb	r0, [r4, #13]
    add	r0, #1
    strb	r0, [r4, #13]
    and	r0, r6
    cmp	r0, r7
    bne	.L_skip_6
    ldrb	r1, [r4, #18]
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_7:
    mov	r0, r8
    orr	r0, r1
    strb	r0, [r4, #18]
    movs	r0, #0
    b	.L_return
.L_skip_8:
    strb	r2, [r4, #13]
.L_skip_6:
    ldrb	r1, [r4, #13]
    lsl	r0, r1, #2
    add	r0, #4
    ldr	r1, [r4, #8]
    add	r5, r1, r0
    movs	r0, #16
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r4, #14]
    b	.L_skip_10
.L_skip_9:
    ldrb	r0, [r4, #14]
    cmp	r0, #0
    beq	.L_skip_11
    ldrb	r0, [r5, #2]
    ldrb	r1, [r4, #14]
    bl	__udivsi3
    b	.L_skip_10
.L_skip_11:
    movs	r0, #1
.L_skip_10:
    strb	r0, [r4, #12]
    ldrb	r0, [r4, #12]
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #1
    strb	r0, [r4, #12]
.L_skip_12:
    ldrh	r1, [r5, #0]
    add	r0, r4, #0
    bl	ObjAnimeGetPattern
.L_skip_3:
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
