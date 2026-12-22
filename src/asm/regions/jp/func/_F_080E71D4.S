.file "_F_080E71D4.S"
.thumb
.balign 4
F_080E71D4:
    push	{r4, r5, r6, lr}
    ldr	r3, .L_data_1
    movs	r0, #250
    lsl	r0, r0, #1
    add	r5, r3, r0
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #18
    lsr	r2, r0, #24
    cmp	r2, #2
    beq	.L_loc_5
    cmp	r2, #2
    bgt	.L_loc_2
    cmp	r2, #1
    beq	.L_loc_3
    b	.L_loc_8
    .hword 0x0000   @ pad
.L_data_1:
    .word SysState
.L_loc_2:
    cmp	r2, #3
    beq	.L_loc_7
    b	.L_loc_8
.L_loc_3:
    ldr	r0, .L_data_2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    bne	.L_loc_4
    b	.L_loc_21
.L_loc_4:
    ldr	r0, .L_data_3
    ldrh	r0, [r0, #0]
    ldr	r2, .L_data_4
    ldr	r3, .L_data_5
    movs	r1, #0
    bl	F_08003B5C
    b	.L_loc_6
    .hword 0x0000
.L_data_2:
    .word SaveData
.L_data_3:
    .word ScreenWork
.L_data_4:
    .word UnkRam_03001800
.L_data_5:
    .word 0x0202B0D0
.L_loc_5:
    bl	F_08003BDC
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_6
    b	.L_loc_21
.L_loc_6:
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, .L_data_6
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_loc_21
.L_data_6:
    .word CardListScreen_unk_181C_14_MASK + 0x3f
.L_loc_7:
    ldr	r0, .L_data_7
    and	r0, r1
    strh	r0, [r5, #0]
    ldr	r1, .L_data_8
    add	r1, r1, r3
    mov	ip, r1
    ldrb	r4, [r1, #0]
    lsr	r0, r4, #6
    movs	r3, #63
    add	r1, r3, #0
    ldrb	r6, [r5, #0]
    and	r1, r6
    lsl	r1, r1, #2
    orr	r1, r0
    sub	r1, #1
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r3, #0
    and	r0, r4
    orr	r0, r2
    mov	r2, ip
    strb	r0, [r2, #0]
    lsr	r1, r1, #2
    and	r1, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_loc_21
    .hword 0x0000
.L_data_7:
    .word CardListScreen_unk_181C_14_MASK + 0x3f
.L_data_8:
    .word 0x000001F3
.L_loc_8:
    ldr	r1, .L_data_9
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_9
    ldr	r1, .L_data_10
    ldrh	r0, [r1, #0]
    cmp	r0, #1
    bls	.L_loc_9
    sub	r0, #1
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	F_080E6F5C
.L_loc_9:
    ldr	r1, .L_data_9
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_10
    ldr	r2, .L_data_10
    ldr	r0, .L_data_11
    ldrh	r1, [r2, #0]
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bcs	.L_loc_10
    add	r0, r1, #1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    bl	F_080E6F5C
.L_loc_10:
    ldr	r1, .L_data_9
    movs	r6, #164
    lsl	r6, r6, #1
    add	r1, r1, r6
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_12
    ldr	r1, .L_data_10
    ldrh	r0, [r1, #0]
    cmp	r0, #10
    bls	.L_loc_11
    sub	r0, #10
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	F_080E6F5C
    b	.L_loc_12
    .hword 0x0000
.L_data_9:
    .word SysState
.L_data_10:
    .word ScreenWork
.L_data_11:
    .word card_total_number
.L_loc_11:
    movs	r0, #1
    strh	r0, [r1, #0]
    bl	F_080E6F5C
.L_loc_12:
    ldr	r1, .L_data_12
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_14
    ldr	r1, .L_data_13
    ldr	r0, .L_data_14
    ldrh	r2, [r1, #0]
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    bcs	.L_loc_13
    add	r0, r2, #0
    add	r0, #10
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	F_080E6F5C
    b	.L_loc_14
.L_data_12:
    .word SysState
.L_data_13:
    .word ScreenWork
.L_data_14:
    .word card_total_number
.L_loc_13:
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	F_080E6F5C
.L_loc_14:
    ldr	r1, .L_data_15
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_16
    ldr	r1, .L_data_16
    ldrh	r0, [r1, #0]
    cmp	r0, #100
    bls	.L_loc_15
    sub	r0, #100
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    bl	F_080E6F5C
    b	.L_loc_16
.L_data_15:
    .word SysState
.L_data_16:
    .word ScreenWork
.L_loc_15:
    movs	r0, #1
    strh	r0, [r1, #0]
    bl	F_080E6F5C
.L_loc_16:
    ldr	r1, .L_data_17
    movs	r6, #164
    lsl	r6, r6, #1
    add	r1, r1, r6
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_18
    ldr	r2, .L_data_18
    ldrh	r3, [r2, #0]
    ldr	r0, .L_data_19
    ldrh	r1, [r0, #0]
    add	r0, r1, #0
    sub	r0, #101
    cmp	r3, r0
    bge	.L_loc_17
    add	r0, r3, #0
    add	r0, #100
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    bl	F_080E6F5C
    b	.L_loc_18
    .hword 0x0000
.L_data_17:
    .word SysState
.L_data_18:
    .word ScreenWork
.L_data_19:
    .word card_total_number
.L_loc_17:
    strh	r1, [r2, #0]
    ldrh	r0, [r2, #0]
    bl	F_080E6F5C
.L_loc_18:
    ldr	r4, .L_data_20
    movs	r0, #164
    lsl	r0, r0, #1
    add	r5, r4, r0
    movs	r0, #4
    ldrh	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_19
    ldr	r0, .L_data_21
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #29
    add	r0, #1
    lsr	r1, r0, #1
    lsl	r1, r1, #1
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_080E14A4
    bl	F_080E7048
.L_loc_19:
    ldrh	r1, [r5, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_20
    movs	r0, #1
    b	.L_loc_22
.L_data_20:
    .word SysState
.L_data_21:
    .word SaveData
.L_loc_20:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_21
    movs	r2, #250
    lsl	r2, r2, #1
    add	r0, r4, r2
    ldr	r1, .L_data_22
    ldrh	r6, [r0, #0]
    and	r1, r6
    movs	r2, #64
    orr	r1, r2
    strh	r1, [r0, #0]
.L_loc_21:
    movs	r0, #0
.L_loc_22:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad
.L_data_22:
    .word CardListScreen_unk_181C_14_MASK + 0x3f
