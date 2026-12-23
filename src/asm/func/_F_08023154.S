.file "_F_08023154.S"
.thumb
F_08023154:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    movs	r0, #0
    mov	r8, r0
    ldr	r1, =EffectContext
    movs	r2, #241
    lsl	r2, r2, #3
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    add	r6, r1, #0
    cmp	r8, r0
    bge	.L_skip
.L_loop_3:
    movs	r4, #1
    mov	r3, r8
    add	r3, #1
    ldr	r5, =EffectContext
    movs	r0, #241
    lsl	r0, r0, #3
    add	r2, r5, r0
    ldrb	r1, [r2, #0]
    lsr	r0, r1, #1
    str	r3, [sp, #4]
    cmp	r3, r0
    bge	.L_skip_2
    mov	r9, r2
.L_loop_2:
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r2, r0, #3
    ldr	r5, =EffectContext
    add	r0, r2, r5
    movs	r1, #169
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    mov	r5, r8
    lsl	r0, r5, #1
    add	r0, r8
    lsl	r0, r0, #3
    ldr	r5, =EffectContext
    add	r0, r0, r5
    movs	r5, #169
    lsl	r5, r5, #3
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r1, r1, #24
    lsr	r0, r0, #24
    add	r5, r3, #1
    mov	sl, r5
    cmp	r1, r0
    bne	.L_skip_3
    add	r5, r3, #0
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsr	r0, r1, #1
    cmp	r5, r0
    bge	.L_skip_4
    ldr	r7, =EffectContext + EffectContext_chain + CardChain_unk_242 + 0x2
    movs	r0, #144
    lsl	r0, r0, #2
    add	r3, r7, r0
    add	r6, r2, r7
    add	r4, r2, #0
.L_loop:
    add	r1, r7, #0
    add	r1, #24
    add	r1, r4, r1
    add	r0, r6, #0
    movs	r2, #24
    str	r3, [sp, #8]
    bl	LoadDataInWordChuncks
    add	r6, #24
    add	r4, #24
    add	r5, #1
    ldr	r3, [sp, #8]
    ldrb	r1, [r3, #0]
    lsr	r0, r1, #1
    cmp	r5, r0
    blt	.L_loop
.L_skip_4:
    mov	r3, r9
    ldrb	r2, [r3, #0]
    lsr	r1, r2, #1
    sub	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r5, =EffectContext + EffectContext_chain + CardChain_unk_241
    ldrb	r0, [r5, #0]
    sub	r0, #1
    strb	r0, [r5, #0]
    movs	r4, #0
    ldr	r6, =EffectContext
.L_skip_3:
    mov	r3, sl
    mov	r1, r9
    ldrb	r1, [r1, #0]
    lsr	r0, r1, #1
    cmp	r3, r0
    blt	.L_loop_2
.L_skip_2:
    cmp	r4, #0
    beq	.L_skip_5
    ldr	r2, [sp, #4]
    mov	r8, r2
.L_skip_5:
    ldr	r3, =EffectContext
    movs	r5, #241
    lsl	r5, r5, #3
    add	r0, r3, r5
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #1
    cmp	r8, r0
    blt	.L_loop_3
.L_skip:
    ldr	r0, =EffectContext_unk_916
    add	r2, r6, r0
    movs	r1, #0
    strh	r1, [r2, #0]
    ldr	r3, =EffectContext_unk_918
    add	r0, r6, r3
    strh	r1, [r0, #0]
    movs	r5, #241
    lsl	r5, r5, #3
    add	r0, r6, r5
    ldrb	r1, [r0, #0]
    lsr	r0, r1, #1
    sub	r3, #4
    add	r1, r6, r3
    strb	r0, [r1, #0]
    movs	r5, #0
    mov	r8, r5
    cmp	r8, r0
    bge	.L_skip_6
    ldr	r0, =EffectContext_unk_894
    add	r0, r0, r6
    mov	ip, r0
    ldr	r3, =Duelist
    mov	sl, r3
    movs	r5, #128
    add	r7, r2, #0
    mov	r9, r1
    add	r4, r6, #0
.L_loop_4:
    mov	r1, r8
    add	r1, ip
    movs	r2, #169
    lsl	r2, r2, #3
    add	r0, r4, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    add	r3, r0, #0
    strb	r0, [r1, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r5, #0
    and	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, sl
    ldr	r2, [r2, #48]
    lsl	r2, r2, #12
    lsr	r0, r2, #24
    add	r1, r5, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    lsl	r1, r1, #1
    add	r1, r1, r7
    add	r2, r0, #0
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #1
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    add	r4, #24
    movs	r3, #1
    add	r8, r3
    mov	r0, r9
    ldrb	r0, [r0, #0]
    cmp	r8, r0
    blt	.L_loop_4
.L_skip_6:
    ldr	r1, =EffectContext + EffectContext_unk_914
    ldrb	r2, [r1, #0]
    sub	r2, #1
    str	r2, [sp, #0]
.L_loop_6:
    movs	r6, #0
    mov	r8, r6
    ldr	r3, [sp, #0]
    cmp	r6, r3
    bge	.L_skip_7
    ldr	r5, =Duelist
    mov	r9, r5
    ldr	r0, =EffectContext
    mov	ip, r0
    movs	r1, #127
    mov	sl, r1
    movs	r5, #128
    ldr	r7, =DUELIST_SIZE
    ldr	r3, =EffectContext_unk_894
    add	r3, ip
.L_loop_5:
    ldrb	r2, [r3, #0]
    mov	r0, sl
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r2, r5, #0
    and	r2, r0
    ldrb	r4, [r3, #1]
    mov	r0, sl
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r5, #0
    and	r1, r0
    cmp	r2, r1
    bls	.L_skip_8
    ldrb	r0, [r3, #0]
    strb	r4, [r3, #0]
    strb	r0, [r3, #1]
    movs	r6, #1
    ldr	r3, =EffectContext_unk_894
    add	r3, ip
    movs	r2, #0
    mov	r8, r2
.L_skip_8:
    add	r3, #1
    movs	r0, #1
    add	r8, r0
    ldr	r1, =EffectContext + EffectContext_unk_914
    ldrb	r0, [r1, #0]
    sub	r0, #1
    cmp	r8, r0
    blt	.L_loop_5
.L_skip_7:
    cmp	r6, #0
    bne	.L_loop_6
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
