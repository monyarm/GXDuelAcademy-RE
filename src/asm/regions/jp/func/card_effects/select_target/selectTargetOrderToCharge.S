.file "selectTargetOrderToCharge.S"
.thumb
.balign 4
SelectTargetOrderToCharge:
    push	{r4, r5, lr}
    sub	sp, #256
    add	r5, r0, #0
    ldr	r0, .L_data_1
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_loc_2
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r1, .L_data_2
    ldr	r0, .L_data_3
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_4
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_loc_5
.L_data_1:
    .word EffectContext
.L_data_2:
    .word str_select_5_s_7_monster_to_offer
.L_data_3:
    .word 0x0000368E
.L_data_4:
    .word 0xFFFC03FF
.L_loc_2:
    ldr	r1, .L_data_5
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_3
    ldr	r0, .L_data_6
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_loc_5
    .hword 0x0000
.L_data_5:
    .word SysState
.L_data_6:
    .word 0xFFFC03FF
.L_loc_3:
    movs	r0, #224
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loc_5
    ldr	r0, .L_data_7
    ldr	r1, .L_data_8
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_loc_4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_loc_4
    movs	r0, #1
    b	.L_loc_6
    .hword 0x0000
.L_data_7:
    .word Duelist
.L_data_8:
    .word 0x00005668
.L_loc_4:
    movs	r0, #3
    bl	PlaySfx
.L_loc_5:
    movs	r0, #0
.L_loc_6:
    add	sp, #256
    pop	{r4, r5}
    pop	{r1}
    bx	r1
