.file "_F_080772A4.S"
.thumb
F_080772A4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    movs	r0, #0
    mov	sl, r0
    movs	r1, #128
    mov	r8, r1
    mov	r9, r0
.L_loop_2:
    movs	r4, #1
    ldr	r0, =ai_group_trap_priority
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TORRENTIAL_TRIBUTE
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #109
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_SHADOW_OF_EYES
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_4
    .ltorg
.L_skip_3:
    movs	r4, #0
    movs	r3, #0
    ldr	r5, =Duelist
    ldr	r0, =TargetSelect - Duelist
    add	r7, r5, r0
.L_loop:
    add	r0, r3, r7
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_6
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r1, r8
    and	r2, r1
    asr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
    movs	r4, #1
.L_skip_6:
    add	r3, #1
    cmp	r3, #4
    ble	.L_loop
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r4, #0
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #8
    bgt	.L_skip_4
    cmp	r0, #6
    blt	.L_skip_4
    ldrh	r1, [r6, #4]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r0, =Duelist
    add	r2, r2, r0
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_7
    movs	r4, #1
.L_skip_7:
    bl	GetNearlyBeatenDuelist
    cmp	r0, #1
    bne	.L_skip_4
    b	.L_skip_8
    .ltorg
.L_skip_5:
    movs	r4, #0
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #9
    bne	.L_skip_4
    ldrh	r1, [r6, #4]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    mov	r0, r8
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    ldr	r1, =Duelist
    add	r2, r2, r1
    ldr	r1, [r2, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    mov	r0, r8
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r4, #1
.L_skip_4:
    cmp	r4, #0
    beq	.L_skip_9
.L_skip_8:
    ldr	r0, =ai_group_trap_priority
    add	r0, r9
    ldrh	r1, [r0, #0]
    add	r0, r6, #0
    ldr	r2, [sp, #0]
    bl	F_08076CD0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #1
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #2
    add	r9, r0
    movs	r1, #1
    add	sl, r1
    mov	r0, sl
    .ifdef REGION_JP
    cmp	r0, #54
    .else
    cmp	r0, #53
    .endif
    bhi	.L_skip_11
    b	.L_loop_2
.L_skip_11:
    movs	r0, #0
.L_skip_10:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
