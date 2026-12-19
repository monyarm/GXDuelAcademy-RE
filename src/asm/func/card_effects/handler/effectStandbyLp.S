.file "effectStandbyLp.S"
.thumb
EffectStandbyLp:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    ldr	r0, [r5, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    ldr	r3, =card_number_to_id
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrh	r1, [r5, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    movs	r6, #127
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_MARIE_THE_FALLEN_ONE
    cmp	r1, r0
    bne	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #8
    cmp	r1, r0
    beq	.L_skip_16
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_18
    b	.L_skip_12
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_CURE_MERMAID
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_20
.L_skip_19:
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_BOWGANIAN
    cmp	r1, r0
    bne	.L_skip_21
    b	.L_skip_22
.L_skip_21:
    cmp	r1, r0
    bgt	.L_skip_23
    sub	r0, #191
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_25
.L_skip_24:
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =CARD_WHITE_MAGICIAN_PIKERU
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_27
.L_skip_26:
    ldr	r0, =CARD_EBON_MAGICIAN_CURRAN
    cmp	r1, r0
    bne	.L_skip_28
    b	.L_skip_29
.L_skip_28:
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_30
    b	.L_skip_12
.L_skip_30:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_31
    b	.L_skip_12
.L_skip_31:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_32
    b	.L_skip_12
.L_skip_32:
    b	.L_skip_33
.L_skip_16:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_34
    b	.L_skip_12
.L_skip_34:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_35
    b	.L_skip_12
.L_skip_35:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    blt	.L_skip_33
    b	.L_skip_12
.L_skip_33:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_36
    b	.L_skip_12
.L_skip_36:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    bl	F_0801AD6C
    b	.L_skip_12
.L_skip_20:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_37
    b	.L_skip_12
.L_skip_37:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_38
    b	.L_skip_12
.L_skip_38:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_39
    b	.L_skip_12
.L_skip_39:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #200
    lsl	r1, r1, #2
    bl	F_0801AD6C
    b	.L_skip_12
.L_skip_14:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #8
    beq	.L_skip_40
    b	.L_skip_12
.L_skip_40:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #13
    beq	.L_skip_41
    b	.L_skip_12
.L_skip_41:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #200
    bl	F_0801AD6C
    b	.L_skip_12
.L_skip_25:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_42
    b	.L_skip_12
.L_skip_42:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_43
    b	.L_skip_12
.L_skip_43:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_44
    b	.L_skip_12
.L_skip_44:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    movs	r1, #250
    lsl	r1, r1, #2
    b	.L_skip_45
.L_skip_22:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_46
    b	.L_skip_12
.L_skip_46:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_47
    b	.L_skip_12
.L_skip_47:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_48
    b	.L_skip_12
.L_skip_48:
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #150
    lsl	r1, r1, #2
    b	.L_skip_45
.L_skip_27:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    beq	.L_skip_49
    b	.L_skip_12
.L_skip_49:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_50
    b	.L_skip_12
.L_skip_50:
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    movs	r3, #0
    movs	r2, #0
    ldrb	r1, [r5, #0]
    lsl	r4, r1, #31
    ldr	r6, =TargetSelect - PlayerDuelData
    add	r6, r8
    movs	r5, #11
.L_loop_4:
    lsr	r0, r4, #31
    mul	r0, r5
    add	r0, r2, r0
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_51
    add	r3, #1
.L_skip_51:
    add	r2, #1
    cmp	r2, #4
    ble	.L_loop_4
    cmp	r3, #0
    ble	.L_skip_12
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsl	r1, r3, #1
    add	r1, r1, r3
    lsl	r1, r1, #3
    add	r1, r1, r3
    lsl	r1, r1, #4
    bl	F_0801AD6C
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    movs	r0, #30
    ldrb	r1, [r5, #1]
    and	r0, r1
    cmp	r0, #6
    bne	.L_skip_12
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_12
    lsr	r1, r4, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    movs	r3, #0
    movs	r2, #0
    ldrb	r1, [r5, #0]
    lsl	r4, r1, #31
    ldr	r7, =TargetSelect - PlayerDuelData
    add	r7, r8
    movs	r6, #1
    movs	r5, #11
.L_loop_5:
    lsr	r0, r4, #31
    sub	r0, r6, r0
    mul	r0, r5
    add	r0, r2, r0
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    beq	.L_skip_52
    add	r3, #1
.L_skip_52:
    add	r2, #1
    cmp	r2, #4
    ble	.L_loop_5
    cmp	r3, #0
    ble	.L_skip_12
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsl	r2, r3, #2
    add	r2, r2, r3
    lsl	r1, r2, #4
    sub	r1, r1, r2
    lsl	r1, r1, #2
.L_skip_45:
    bl	F_0801ABF0
.L_skip_12:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
