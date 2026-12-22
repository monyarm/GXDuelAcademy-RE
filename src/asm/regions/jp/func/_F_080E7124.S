.file "_F_080E7124.S"
.thumb
.balign 4
F_080E7124:
    push	{r4, r5, lr}
    ldr	r2, .L_data_1
    movs	r0, #250
    lsl	r0, r0, #1
    add	r4, r2, r0
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #18
    lsr	r1, r0, #24
    cmp	r1, #0
    beq	.L_loc_2
    cmp	r1, #1
    beq	.L_loc_3
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, .L_data_2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_loc_5
.L_data_1:
    .word SysState
.L_data_2:
    .word SaveData
.L_loc_2:
    movs	r5, #186
    lsl	r5, r5, #1
    add	r0, r2, r5
    strh	r1, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r1, [r0, #0]
    movs	r1, #64
    ldr	r0, .L_data_3
    and	r0, r3
    b	.L_loc_4
    .hword 0x0000   @ pad
.L_data_3:
    .word CardListScreen_unk_181C_14_MASK + 0x3f
.L_loc_3:
    bl	F_080DC4A4
    bl	F_080E27CC
    bl	BgResetOffsets
    bl	ClearScreenFade
    ldr	r0, .L_data_4
    bl	F_080E137C
    bl	F_080E7048
    ldr	r0, .L_data_5
    ldrh	r0, [r0, #0]
    bl	F_080E6F5C
    bl	F_080E70B8
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, .L_data_6
    and	r0, r2
.L_loc_4:
    orr	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #0
.L_loc_5:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
.L_data_4:
    .word 0x0202B0D0
.L_data_5:
    .word ScreenWork
.L_data_6:
    .word CardListScreen_unk_181C_14_MASK + 0x3f
