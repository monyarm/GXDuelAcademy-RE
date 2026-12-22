.file "_F_080C2E00.S"
.thumb
.balign 4
F_080C2E00:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, .L_data_1
    add	sp, r4
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    ldr	r1, .L_data_2
    ldr	r0, .L_data_3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #26
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    ldr	r1, .L_data_4
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #11
    movs	r1, #13
    movs	r2, #1
    movs	r3, #2
    bl	F_080DEF70
    add	r0, r4, #0
    bl	LoadDuelistFullName
    add	r3, r0, #0
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    bl	F_080C4898
    ldr	r0, .L_data_5
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_2
    ldr	r0, .L_data_6
    ldr	r1, .L_data_7
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    add	r0, r0, r5
    add	r0, #1
    add	r1, sp, #8
    movs	r2, #1
    bl	F_080DCA50
    b	.L_loc_3
    .hword 0x0000
.L_data_1:
    .word 0xFFFFFDF8
.L_data_2:
    .word table_17F322C
.L_data_3:
    .word UnkRam_0203B710
.L_data_4:
    .word TextState
.L_data_5:
    .word rom_game_code + 0x2
.L_data_6:
    .word SaveData
.L_data_7:
    .word SaveData_week_day
.L_loc_2:
    ldr	r0, .L_data_8
    ldr	r2, .L_data_9
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    add	r0, r0, r5
    add	r0, #1
    add	r1, sp, #8
    movs	r2, #1
    bl	PdaFormatTime
.L_loc_3:
    add	r0, sp, #8
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r5, #44
    sub	r0, r5, r0
    movs	r1, #28
    movs	r2, #7
    add	r3, sp, #8
    bl	F_080E03B8
    ldr	r6, .L_data_10
    add	r0, r7, #0
    movs	r1, #3
    bl	__umodsi3
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #14
    add	r4, r4, r6
    ldr	r0, [r4, #0]
    bl	GetTextWidth
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    sub	r5, r5, r0
    ldr	r3, [r4, #0]
    add	r0, r5, #0
    movs	r1, #44
    movs	r2, #7
    bl	F_080E03B8
    ldr	r3, .L_data_11
    movs	r0, #4
    movs	r1, #68
    movs	r2, #8
    bl	F_080E03B8
    ldr	r0, .L_data_12
    movs	r1, #0
    bl	F_080E0A84
    ldr	r1, .L_data_13
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	F_080C4BA4
    movs	r3, #130
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_data_8:
    .word SaveData
.L_data_9:
    .word SaveData_week_day
.L_data_10:
    .word D_097F337C
.L_data_11:
    .word str_request_duel_with
.L_data_12:
    .word 0x0600A940
.L_data_13:
    .word TextState
