.file "selectTargetThrowstoneUnit.S"
.thumb
.balign 4
SelectTargetThrowstoneUnit:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #260
    add	r7, r0, #0
    ldr	r0, .L_data_1
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_loc_6
    cmp	r0, #1
    bgt	.L_loc_2
    cmp	r0, #0
    beq	.L_loc_4
    b	.L_loc_15
    .hword 0x0000   @ pad
.L_data_1:
    .word EffectContext
.L_loc_2:
    cmp	r0, #2
    bne	.L_loc_3
    b	.L_loc_14
.L_loc_3:
    b	.L_loc_15
.L_loc_4:
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #8]
    and	r0, r2
    strb	r0, [r7, #8]
    ldr	r1, .L_data_2
    ldr	r3, .L_data_3
    add	r2, r1, r3
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
.L_loc_5:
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
    b	.L_loc_20
.L_data_2:
    .word str_select_5_s_7_monster_to_offer
.L_data_3:
    .word 0x00003730
.L_data_4:
    .word 0xFFFC03FF
.L_loc_6:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    bne	.L_loc_7
    b	.L_loc_20
.L_loc_7:
    ldr	r4, .L_data_5
    ldr	r1, .L_data_6
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    mov	r9, r0
    cmp	r0, #255
    bne	.L_loc_8
    b	.L_loc_19
.L_loc_8:
    movs	r1, #127
    and	r1, r0
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    mov	r3, r9
    lsr	r2, r3, #7
    ldr	r1, .L_data_7
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #15
    beq	.L_loc_9
    b	.L_loc_19
.L_loc_9:
    ldrh	r0, [r7, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    mov	r0, r9
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_loc_10
    b	.L_loc_19
.L_loc_10:
    movs	r1, #0
    str	r1, [sp, #256]
.L_loc_11:
    movs	r2, #0
    mov	ip, r2
    movs	r0, #11
    ldr	r3, [sp, #256]
    mul	r0, r3
    ldr	r1, .L_data_8
    add	r5, r0, r1
.L_loc_12:
    ldrb	r2, [r5, #0]
    cmp	r2, #255
    beq	.L_loc_13
    cmp	r2, r9
    beq	.L_loc_13
    movs	r3, #127
    mov	r8, r3
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    lsr	r0, r2, #7
    ldr	r2, .L_data_7
    mov	sl, r2
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r4, r1, r0
    ldr	r0, .L_data_5
    add	r2, r4, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    mov	r1, r8
    and	r1, r0
    cmp	r1, #0
    bne	.L_loc_13
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_loc_13
    ldr	r3, .L_data_5
    add	r3, #44
    add	r3, r4, r3
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r1, r2, #24
    mov	r0, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    add	r0, r6, #0
    and	r0, r2
    lsr	r0, r0, #7
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    ldr	r4, .L_data_5
    add	r4, #40
    add	r1, r1, r4
    ldr	r2, [r3, #0]
    ldr	r0, [r1, #0]
    cmp	r2, r0
    bls	.L_loc_18
.L_loc_13:
    add	r5, #1
    movs	r3, #1
    add	ip, r3
    mov	r0, ip
    cmp	r0, #4
    ble	.L_loc_12
    ldr	r1, [sp, #256]
    add	r1, #1
    str	r1, [sp, #256]
    cmp	r1, #1
    ble	.L_loc_11
    b	.L_loc_19
    .hword 0x0000
.L_data_5:
    .word Duelist
.L_data_6:
    .word 0x00005668
.L_data_7:
    .word DUELIST_SIZE
.L_data_8:
    .word TargetSelect
.L_loc_14:
    ldr	r0, .L_data_9
    b	.L_loc_5
.L_data_9:
    .word str_select_monster_to_destroy
.L_loc_15:
    ldr	r0, .L_data_10
    bl	F_08009094
    cmp	r0, #0
    bne	.L_loc_16
    b	.L_loc_20
.L_loc_16:
    ldr	r5, .L_data_11
    ldr	r2, .L_data_12
    add	r0, r5, r2
    ldrb	r4, [r0, #0]
    ldrh	r0, [r7, #0]
    lsl	r3, r0, #23
    lsr	r1, r3, #24
    movs	r2, #127
    mov	r9, r2
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r0, #128
    mov	r8, r0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, .L_data_13
    mul	r0, r6
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #40
    add	r1, r1, r0
    ldr	r2, [r1, #0]
    lsr	r3, r3, #24
    ldrb	r1, [r7, #11]
    cmp	r1, r3
    bne	.L_loc_17
    ldrb	r3, [r7, #10]
    lsl	r2, r3, #8
    ldrb	r0, [r7, #9]
    orr	r2, r0
.L_loc_17:
    add	r0, r4, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    mov	r3, r8
    and	r0, r3
    asr	r0, r0, #7
    mul	r0, r6
    add	r1, r1, r0
    add	r0, r5, #0
    add	r0, #44
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    cmp	r0, r2
    bhi	.L_loc_19
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_loc_19
    movs	r0, #1
    b	.L_loc_21
    .hword 0x0000
.L_data_10:
    .word 0x00E000E0
.L_data_11:
    .word Duelist
.L_data_12:
    .word 0x00005668
.L_data_13:
    .word DUELIST_SIZE
.L_loc_18:
    mov	r0, r9
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    mov	r0, r9
    and	r0, r6
    asr	r0, r0, #7
    mov	r2, sl
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r1, [r1, #0]
    add	r0, r7, #0
    bl	F_080516C8
    add	r0, r7, #0
    mov	r1, r9
    bl	F_08051680
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r2, r3, #24
    mov	r1, r8
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    and	r6, r3
    lsr	r1, r6, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r2, r2, r1
    ldr	r1, .L_data_14
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    mov	r1, r9
    bl	F_080184EC
    ldr	r2, .L_data_15
    movs	r3, #248
    lsl	r3, r3, #3
    add	r2, r2, r3
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, .L_data_16
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_loc_20
.L_data_14:
    .word Duelist
.L_data_15:
    .word EffectContext
.L_data_16:
    .word 0xFFFC03FF
.L_loc_19:
    movs	r0, #3
    bl	PlaySfx
.L_loc_20:
    movs	r0, #0
.L_loc_21:
    add	sp, #260
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
