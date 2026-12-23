.file "_F_0800BF64.S"
.thumb
F_0800BF64:
    push	{lr}
    bl	F_0809B9AC
    ldr	r0, =DuelSettings
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =DuelState
    ldr	r1, =0x00000437
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    sub	r0, #1
    cmp	r0, #11
    bhi	.L_case_4
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_4
    .word .L_case_4
    .word .L_case_6
    .word .L_case_2
    .word .L_case_3
    .word .L_case_7
    .word .L_case
.L_case:
    ldr	r0, =str_transmitting
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    b	.L_case_4
    .ltorg
.L_case_5:
    ldr	r0, =SysState + SysState_unk_230
    ldr	r2, =0x0000042C
    add	r0, r0, r2
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =str_opponent_is_processing
    cmp	r1, #0
    bne	.L_skip_3
.ifdef REGION_JP
    movs	r3, #219
    lsl	r3, r3, #4
.else
    ldr	r3, =0x00000C28
.endif
    add	r0, r0, r3
.L_skip_3:
    ldr	r1, =str_single
    add	r2, r1, #0
.ifdef REGION_JP
    add	r2, #10
.else
    add	r2, #8
.endif
    bl	F_0809BBD4
    b	.L_case_4
    .ltorg
.L_case_6:
    ldr	r0, =str_opponent_is_processing
.ifdef REGION_JP
    ldr	r2, =0xFFFFE9DC
    add	r1, r0, r2
    ldr	r3, =0xFFFFE9E4
.else
    ldr	r2, =0xFFFFE9A8
    add	r1, r0, r2
    ldr	r3, =0xFFFFE9AE
.endif
    b	.L_skip_4
    .ltorg
.L_case_2:
    ldr	r0, =str_select_heads_or_tails
.ifdef REGION_JP
    ldr	r2, =0x00002A22
    add	r1, r0, r2
    ldr	r3, =0x00002A2A
.else
    ldr	r2, =0x0000289C
    add	r1, r0, r2
    ldr	r3, =0x000028A2
.endif
.L_skip_4:
    add	r2, r0, r3
    bl	F_0809BBD4
    b	.L_case_4
    .ltorg
.L_case_3:
    ldr	r0, =str_select_to_go_first_or_second
    add	r1, r0, #0
.ifdef REGION_JP
    add	r1, #28
    add	r2, r0, #0
    add	r2, #34
.else
    add	r1, #30
    add	r2, r0, #0
    add	r2, #40
.endif
    bl	F_0809BBD4
    b	.L_case_4
    .ltorg
.L_case_7:
    ldr	r0, =str_opponent_is_processing
    add	r1, r0, #0
.ifdef REGION_JP
    sub	r1, #36
.else
    sub	r1, #40
.endif
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
.L_case_4:
    ldr	r1, =DuelSettings
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    bl	F_0809BDDC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r1}
    bx	r1
