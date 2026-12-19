.file "effectStandbyCounter.S"
.thumb
EffectStandbyCounter:
@ name: low confidence, shared by Balloon Lizard; Exodia Necross; Legendary Fiend
    push	{r4, r5, r6, r7, lr}
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #140
    lsl	r1, r1, #7
    cmp	r0, r1
    bne	.L_skip
    ldr	r5, =PlayerDuelData
    ldrh	r7, [r2, #0]
    lsl	r3, r7, #23
    lsr	r1, r3, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r5, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #30
    lsr	r0, r0, #23
    lsr	r1, r1, #31
    cmp	r0, r1
    bne	.L_skip
    lsr	r1, r3, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #255
    lsl	r0, r0, #1
    and	r0, r7
    movs	r2, #64
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008040
.L_skip_2:
    lsr	r1, r3, #24
    add	r0, r2, #0
    bl	F_08022084
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
