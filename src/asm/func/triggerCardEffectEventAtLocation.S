.file "triggerCardEffectEventAtLocation.S"
.thumb
TriggerCardEffectEventAtLocation:
    push	{r4, r5, r6, lr}
    sub	sp, #32
    add	r4, r0, #0
    add	r5, r1, #0
    mov	r2, sp
    lsr	r1, r4, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #255
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r2, #252
    lsl	r2, r2, #23
    and	r2, r4
    movs	r6, #63
    lsr	r2, r2, #12
    ldr	r0, [sp, #0]
    ldr	r1, =0xFFF81FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [sp, #0]
    mov	r3, sp
    movs	r1, #240
    lsl	r1, r1, #17
    and	r1, r4
    lsr	r1, r1, #20
    ldrb	r2, [r3, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #1]
    mov	r2, sp
    ldrb	r0, [r2, #2]
    movs	r1, #9
    neg	r1, r1
    and	r1, r0
    strb	r1, [r2, #2]
    movs	r0, #17
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #2]
    mov	r0, sp
    strh	r5, [r0, #4]
    mov	r1, sp
    lsr	r0, r5, #16
    strh	r0, [r1, #6]
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r2
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    mov	r0, sp
    bl	F_080277AC
    mov	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #31
    ldr	r0, [sp, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    and	r6, r0
    lsl	r0, r6, #25
    orr	r4, r0
    mov	r0, sp
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    lsl	r0, r0, #21
    orr	r4, r0
    mov	r0, sp
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    orr	r4, r0
    mov	r1, sp
    mov	r0, sp
    ldrh	r0, [r0, #6]
    lsl	r5, r0, #16
    ldrh	r1, [r1, #4]
    orr	r5, r1
    add	r1, sp, #24
    strh	r4, [r1, #0]
    lsr	r0, r4, #16
    strh	r0, [r1, #2]
    strh	r5, [r1, #4]
    lsr	r0, r5, #16
    strh	r0, [r1, #6]
    ldr	r0, =0x0000F053
    movs	r2, #8
    bl	QueueDuelCommand
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    mov	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    mov	r1, sp
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    bl	F_0801AA84
    movs	r1, #1
    ldr	r5, =EffectContext
    ldr	r3, =0x000007CA
    add	r0, r5, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x000007BF
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #2
    sub	r3, #10
    add	r1, r5, r3
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #6
    orr	r0, r2
    neg	r1, r0
    orr	r1, r0
    lsr	r1, r1, #31
.L_skip_3:
    cmp	r1, #0
    beq	.L_skip_4
    movs	r0, #241
    lsl	r0, r0, #3
    add	r4, r5, r0
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r3, #169
    lsl	r3, r3, #3
    add	r1, r5, r3
    add	r0, r0, r1
    mov	r1, sp
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_skip_4:
    ldr	r1, =EffectContext_unk_7BC_0
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    cmp	r0, #5
    bhi	.L_skip_5
    ldr	r2, =EffectContext_unk_789 + 0x3
    add	r0, r5, r2
    mov	r1, sp
    movs	r2, #24
    bl	LoadDataInWordChuncks
.L_skip_5:
    ldr	r3, =0x000007BF
    add	r2, r5, r3
    movs	r0, #3
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #248
    lsl	r2, r2, #3
    add	r1, r5, r2
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
.L_skip_2:
    add	sp, #32
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
