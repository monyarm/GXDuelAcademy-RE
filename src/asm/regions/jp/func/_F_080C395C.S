.file "_F_080C395C.S"
.thumb
.balign 4
F_080C395C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r1, .L_data_1
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    mov	r8, r0
    ldr	r1, .L_data_2
    mov	sl, r1
    b	.L_loc_4
.L_data_1:
    .word TextState
.L_data_2:
    .word OBJ_VRAM
.L_loc_2:
    ldr	r4, .L_data_3
    movs	r0, #2
    ldrb	r2, [r4, #8]
    orr	r0, r2
    strb	r0, [r4, #8]
    movs	r0, #16
    movs	r1, #2
    bl	F_080DEE70
    ldr	r1, .L_data_4
    mov	r2, r8
    lsl	r0, r2, #2
    add	r7, r0, r1
    ldr	r0, [r7, #0]
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #3
    mov	r9, r1
    cmp	r0, #81
    bls	.L_loc_3
    movs	r2, #3
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    ldr	r0, [r7, #0]
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #4
    mov	r9, r2
.L_loc_3:
    movs	r6, #120
    sub	r6, r6, r0
    lsr	r0, r6, #31
    add	r6, r6, r0
    asr	r6, r6, #1
    ldr	r3, [r7, #0]
    add	r0, r6, #0
    mov	r1, r9
    ldr	r2, .L_data_5
    bl	F_080E03B8
    mov	r0, r8
    lsl	r4, r0, #1
    lsl	r5, r0, #17
    lsr	r5, r5, #11
    movs	r1, #136
    lsl	r1, r1, #1
    add	r0, r5, r1
    lsl	r0, r0, #5
    add	r0, sl
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    add	r4, #1
    lsl	r4, r4, #16
    lsr	r4, r4, #11
    movs	r2, #136
    lsl	r2, r2, #1
    add	r0, r4, r2
    lsl	r0, r0, #5
    add	r0, sl
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #16
    movs	r1, #2
    bl	F_080DEE70
    ldr	r3, [r7, #0]
    add	r0, r6, #0
    mov	r1, r9
    movs	r2, #8
    bl	F_080E03B8
    movs	r0, #128
    lsl	r0, r0, #1
    add	r5, r5, r0
    lsl	r5, r5, #5
    add	r5, sl
    add	r0, r5, #0
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    movs	r1, #128
    lsl	r1, r1, #1
    add	r4, r4, r1
    lsl	r4, r4, #5
    add	r4, sl
    add	r0, r4, #0
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r2, #1
    add	r8, r2
.L_loc_4:
    ldr	r0, .L_data_6
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_5
    mov	r0, r8
    cmp	r0, #4
    ble	.L_loc_2
    b	.L_loc_6
.L_data_3:
    .word TextState
.L_data_4:
    .word D_097F339C
.L_data_5:
    .word 0x00002007
.L_data_6:
    .word rom_game_code + 0x2
.L_loc_5:
    mov	r1, r8
    cmp	r1, #3
    ble	.L_loc_2
.L_loc_6:
    ldr	r2, .L_data_7
    mov	sl, r2
    movs	r0, #2
    ldrb	r1, [r2, #8]
    orr	r0, r1
    strb	r0, [r2, #8]
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    ldr	r7, .L_data_8
    add	r0, r7, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #3
    mov	r9, r2
    cmp	r0, #51
    bls	.L_loc_7
    movs	r0, #3
    neg	r0, r0
    mov	r1, sl
    ldrb	r1, [r1, #8]
    and	r0, r1
    mov	r2, sl
    strb	r0, [r2, #8]
    movs	r0, #4
    mov	r9, r0
.L_loc_7:
    ldr	r1, .L_data_9
    mov	r8, r1
    movs	r0, #1
    mov	r1, r9
    mov	r2, r8
    add	r3, r7, #0
    bl	F_080E03B8
    movs	r0, #1
    mov	r1, r9
    movs	r2, #8
    add	r3, r7, #0
    bl	F_080E03B8
    ldr	r0, .L_data_10
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    ldr	r0, .L_data_11
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    sub	r7, #8
    add	r0, r7, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r4, #63
    sub	r4, r4, r0
    add	r0, r4, #0
    mov	r1, r9
    mov	r2, r8
    add	r3, r7, #0
    bl	F_080E03B8
    add	r0, r4, #0
    mov	r1, r9
    movs	r2, #8
    add	r3, r7, #0
    bl	F_080E03B8
    ldr	r0, .L_data_12
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    ldr	r0, .L_data_13
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #2
    mov	r2, sl
    ldrb	r2, [r2, #8]
    orr	r0, r2
    mov	r1, sl
    strb	r0, [r1, #8]
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, .L_data_14
    add	r5, r7, r2
    add	r0, r5, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r6, #64
    sub	r4, r6, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r0, r4, #0
    movs	r1, #3
    mov	r2, r8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r0, .L_data_15
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    ldr	r0, .L_data_16
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    ldr	r0, .L_data_17
    add	r5, r7, r0
    add	r0, r5, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r4, r6, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r0, r4, #0
    movs	r1, #3
    mov	r2, r8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r0, .L_data_18
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    ldr	r0, .L_data_19
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #2
    mov	r1, sl
    ldrb	r1, [r1, #8]
    orr	r0, r1
    mov	r2, sl
    strb	r0, [r2, #8]
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    ldr	r0, .L_data_20
    add	r5, r7, r0
    add	r0, r5, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r4, r6, r0
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r0, r4, #0
    movs	r1, #3
    mov	r2, r8
    add	r3, r5, #0
    bl	F_080E03B8
    add	r0, r4, #0
    movs	r1, #3
    movs	r2, #8
    add	r3, r5, #0
    bl	F_080E03B8
    ldr	r0, .L_data_21
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    ldr	r0, .L_data_22
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    movs	r0, #8
    movs	r1, #2
    bl	F_080DEE70
    ldr	r1, .L_data_23
    add	r4, r7, r1
    add	r0, r4, #0
    bl	GetTextWidth
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r6, r6, r0
    lsr	r0, r6, #31
    add	r6, r6, r0
    asr	r6, r6, #1
    add	r0, r6, #0
    movs	r1, #3
    mov	r2, r8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r6, #0
    movs	r1, #3
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, .L_data_24
    movs	r1, #0
    movs	r2, #1
    bl	F_080B64E8
    ldr	r0, .L_data_25
    movs	r1, #1
    movs	r2, #1
    bl	F_080B64E8
    mov	r1, sl
    add	r1, #44
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r1, .L_data_26
    movs	r0, #0
    strh	r0, [r1, #0]
    add	r1, #32
    ldr	r2, .L_data_27
    add	r0, r2, #0
    strh	r0, [r1, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
.L_data_7:
    .word TextState
.L_data_8:
    .word str_manual
.L_data_9:
    .word 0x00002007
.L_data_10:
    .word 0x06014800
.L_data_11:
    .word 0x06014C00
.L_data_12:
    .word 0x06014A00
.L_data_13:
    .word 0x06014E00
.L_data_14:
    .word 0x00000AD6
.L_data_15:
    .word 0x06015000
.L_data_16:
    .word 0x06015400
.L_data_17:
    .word 0x00000ADC
.L_data_18:
    .word 0x06015200
.L_data_19:
    .word 0x06015600
.L_data_20:
    .word 0x00000AE2
.L_data_21:
    .word 0x06015800
.L_data_22:
    .word 0x06015C00
.L_data_23:
    .word 0x00000AE6
.L_data_24:
    .word 0x06015A00
.L_data_25:
    .word 0x06015E00
.L_data_26:
    .word 0x05000210
.L_data_27:
    .word DuelState_unk_8_0_MASK
