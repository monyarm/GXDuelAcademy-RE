.file "_F_080C4BDC.S"
.thumb
.balign 4
F_080C4BDC:
    push	{r4, lr}
    sub	sp, #8
    ldr	r1, .L_data_1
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
    ldr	r0, .L_data_2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #7
    bls	.L_loc_2
    b	.L_loc_12
.L_loc_2:
    lsl	r0, r0, #2
    ldr	r1, .L_data_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
.L_data_1:
    .word TextState
.L_data_2:
    .word PdaScreen
.L_data_3:
    .word .L_data_4
.L_data_4:
    .word .L_loc_3
    .word .L_loc_4
    .word .L_loc_5
    .word .L_loc_6
    .word .L_loc_7
    .word .L_loc_8
    .word .L_loc_9
    .word .L_loc_11
.L_loc_3:
    ldr	r4, .L_data_5
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_6
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #92
    b	.L_loc_10
    .hword 0x0000
.L_data_5:
    .word str_status_2
.L_data_6:
    .word TextState
.L_loc_4:
    ldr	r4, .L_data_7
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_8
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #116
    b	.L_loc_10
    .hword 0x0000
.L_data_7:
    .word str_limitation
.L_data_8:
    .word TextState
.L_loc_5:
    ldr	r4, .L_data_9
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_10
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #148
    b	.L_loc_10
    .hword 0x0000
.L_data_9:
    .word str_calendar
.L_data_10:
    .word TextState
.L_loc_6:
    ldr	r4, .L_data_11
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_12
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #164
    b	.L_loc_10
    .hword 0x0000
.L_data_11:
    .word str_edit_deck
.L_data_12:
    .word TextState
.L_loc_7:
    ldr	r4, .L_data_13
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_14
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #190
    b	.L_loc_10
    .hword 0x0000
.L_data_13:
    .word str_save
.L_data_14:
    .word TextState
.L_loc_8:
    ldr	r4, .L_data_15
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_16
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    add	r4, #222
    b	.L_loc_10
    .hword 0x0000
.L_data_15:
    .word str_send_mail
.L_data_16:
    .word TextState
.L_loc_9:
    ldr	r4, .L_data_17
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_18
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #132
    lsl	r0, r0, #1
    add	r4, r4, r0
.L_loc_10:
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    b	.L_loc_12
    .hword 0x0000
.L_data_17:
    .word str_option
.L_data_18:
    .word TextState
.L_loc_11:
    ldr	r4, .L_data_19
    movs	r0, #8
    str	r0, [sp, #0]
    movs	r0, #7
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #44
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080C4898
    ldr	r1, .L_data_20
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #8]
    and	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #172
    lsl	r0, r0, #1
    add	r4, r4, r0
    movs	r0, #4
    movs	r1, #20
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
.L_loc_12:
    ldr	r0, .L_data_21
    movs	r1, #0
    bl	F_080E0A84
    ldr	r1, .L_data_20
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	F_080C4BA4
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_19:
    .word str_transmit
.L_data_20:
    .word TextState
.L_data_21:
    .word 0x0600A940
