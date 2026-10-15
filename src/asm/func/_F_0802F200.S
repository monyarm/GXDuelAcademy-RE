.file "_F_0802F200.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    add	r7, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #22
    lsr	r3, r0, #24
    cmp	r3, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r3, #1
    bgt	.L_skip_3
    cmp	r3, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r3, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    movs	r0, #255
    mov	ip, r0
    movs	r5, #0
    ldr	r1, =PlayerDuelData
    mov	r9, r1
    ldrb	r4, [r7, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mov	r8, r1
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	r7, r9
    add	r6, r4, #0
    cmp	r3, r0
    bge	.L_skip_8
    mov	r3, r8
    ldr	r1, =card_number_to_id
    mov	sl, r1
.L_loop:
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    mul	r0, r3
    add	r0, r5, r0
    ldr	r1, =UnkRam_02024A74
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r3
    add	r0, r0, r1
    ldr	r1, =PlayerDuelData
    add	r0, r0, r1
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldr	r1, =0x00001906
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    mov	r0, ip
    cmp	r0, #255
    bne	.L_skip_9
    mov	ip, r2
.L_skip_9:
    add	r5, #1
    add	r4, r6, #0
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    mov	r1, r8
    mul	r1, r0
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop
.L_skip_8:
    movs	r5, #0
    lsl	r1, r6, #31
    lsr	r0, r1, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r0, r0, r7
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    bge	.L_skip_10
    add	r3, r1, #0
    add	r4, r2, #0
    ldr	r1, =0x000028A4
    add	r1, r1, r7
    mov	r9, r1
    ldr	r0, =card_number_to_id
    mov	r8, r0
.L_loop_2:
    lsr	r0, r3, #31
    mul	r0, r4
    add	r0, r5, r0
    add	r0, r9
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r4
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x00001906
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_11
    mov	ip, r2
.L_skip_11:
    add	r5, #1
    lsr	r0, r3, #31
    mul	r0, r4
    add	r0, r0, r7
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_10:
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    mov	r1, ip
    str	r1, [sp, #0]
    movs	r1, #2
    movs	r2, #0
    movs	r3, #0
    bl	F_08026A70
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r0, [r7, #0]
    and	r3, r0
    add	r6, r0, #0
    cmp	r3, #0
    beq	.L_skip_12
    movs	r4, #0
    ldr	r5, =PlayerDuelData
    ldr	r1, =0x0000561B
    add	r1, r1, r5
    mov	r8, r1
    ldr	r0, =card_number_to_id
    mov	ip, r0
.L_loop_3:
    mov	r1, r8
    add	r0, r4, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_13
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_13
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, ip
    ldr	r1, =0x000018AA
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_14
.L_skip_13:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop_3
    movs	r0, #1
    b	.L_skip_15
    .ltorg
.L_skip_12:
    ldr	r4, =str_select_5_s_7_to_send_to_the_graveyard
    ldr	r0, =0x000018AA
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, sp, #4
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, sp, #4
    bl	AskQuestion
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_5
    .ltorg
.L_skip_7:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r3, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r3, r1
    ldrb	r5, [r0, #0]
    ldr	r4, =card_number_to_id
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r5, #7
    ldr	r1, =0x00002B08
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =0x000018AA
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_16
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    b	.L_skip_17
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_5
.L_skip_14:
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r2, r7, #23
    lsr	r2, r2, #24
    add	r1, r3, #0
.L_skip_17:
    bl	F_08018518
    movs	r0, #1
    b	.L_skip_15
.L_skip_5:
    movs	r0, #0
.L_skip_15:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_18
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001928
    cmp	r1, r0
    beq	.L_skip_19
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_21
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =0x00001929
    cmp	r1, r0
    beq	.L_skip_23
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_24
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_21:
    ldr	r1, =str_select_5_s_7_monster_to_offer
    ldr	r0, =0x000035E8
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    ldr	r1, =str_select_5_s_7_monster_to_offer
    ldr	r0, =0x000035DC
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r1, =str_select_5_s_7_monster_to_offer
    ldr	r0, =0x000035E2
.L_skip_25:
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_24:
    ldr	r1, =str_select_5_s_7_monster_to_offer
    ldr	r0, =0x000035EE
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
.L_skip_22:
    mov	r0, sp
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_26
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    bne	.L_skip_27
    b	.L_skip_26
.L_skip_27:
    ldr	r4, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r4, r1
    ldrb	r6, [r0, #0]
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r6, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r3, =card_number_to_id
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001928
    cmp	r1, r0
    beq	.L_skip_28
    cmp	r1, r0
    bgt	.L_skip_29
    sub	r0, #1
    cmp	r1, r0
    beq	.L_skip_30
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_29:
    ldr	r0, =0x00001929
    cmp	r1, r0
    beq	.L_skip_32
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_33
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_30:
    add	r0, r6, #0
    movs	r1, #5
    b	.L_skip_34
.L_skip_28:
    add	r0, r6, #0
    movs	r1, #3
    b	.L_skip_34
.L_skip_32:
    add	r0, r6, #0
    movs	r1, #4
.L_skip_34:
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_31
    b	.L_skip_35
.L_skip_33:
    add	r0, r6, #0
    movs	r1, #6
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_31
    movs	r7, #0
.L_skip_31:
    cmp	r7, #0
    beq	.L_skip_35
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001927
    cmp	r1, r0
    beq	.L_skip_36
    add	r0, #2
    cmp	r1, r0
    beq	.L_skip_37
    b	.L_skip_38
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    add	r0, r5, #0
    add	r1, r6, #0
    bl	F_08051650
    b	.L_skip_38
.L_skip_37:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    add	r0, r6, #0
    bl	F_080122EC
    add	r1, r0, #0
    add	r0, r5, #0
    bl	F_080516C8
.L_skip_38:
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r1, =0x00008001
.L_skip_39:
    add	r4, r6, #0
    add	r0, r1, #0
    add	r1, r4, #0
    bl	F_08022084
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184EC
    movs	r0, #1
    b	.L_skip_40
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_35:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_26:
    movs	r0, #0
.L_skip_40:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
