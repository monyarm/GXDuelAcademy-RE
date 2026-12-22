.file "_F_0808B51C.S"
.thumb
.balign 4
F_0808B51C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    movs	r0, #12
    str	r0, [sp, #8]
    ldr	r0, .L_data_1
    ldr	r1, .L_data_2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bl	F_0807A098
    add	r7, r0, #0
    ldr	r2, .L_data_3
    ldr	r4, [r2, #4]
    sub	r3, r7, r4
    str	r3, [sp, #12]
    movs	r0, #1
    bl	F_08089794
    ldr	r5, .L_data_3
    ldr	r1, .L_data_4
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #4
    beq	.L_loc_3
    cmp	r0, #5
    bne	.L_loc_2
    b	.L_loc_6
.L_loc_2:
    b	.L_loc_8
    .hword 0x0000
.L_data_1:
    .word SysState
.L_data_2:
    .word SysState_unk_20A
.L_data_3:
    .word Duelist
.L_data_4:
    .word 0x0000562F
.L_loc_3:
    ldr	r2, .L_data_5
    mov	r8, r2
    mov	r0, r8
    bl	StringLength
    ldr	r2, .L_data_6
    ldr	r3, .L_data_7
    ldrb	r3, [r3, #8]
    lsl	r1, r3, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r2, #8
    mov	sl, r2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r5, #120
    mov	r9, r5
    sub	r5, r5, r0
    add	r0, r5, #0
    movs	r1, #24
    ldr	r2, .L_data_8
    mov	r3, r8
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #24
    movs	r2, #1
    mov	r3, r8
    bl	F_080E03B8
    lsl	r0, r4, #4
    sub	r0, r0, r4
    lsl	r6, r0, #3
    add	r0, r6, #0
    add	r1, r7, #0
    bl	__divsi3
    add	r6, r0, #0
    cmp	r6, #100
    ble	.L_loc_4
    movs	r6, #100
.L_loc_4:
    cmp	r6, #59
    bgt	.L_loc_5
    movs	r6, #60
.L_loc_5:
    mov	r4, r8
    add	r4, #14
    add	r0, r4, #0
    bl	StringLength
    add	r0, #6
    ldr	r2, .L_data_7
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    mov	r3, r9
    sub	r5, r3, r0
    movs	r0, #48
    str	r0, [sp, #8]
    add	r0, r5, #0
    movs	r1, #48
    ldr	r2, .L_data_8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #48
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, [sp, #12]
    mov	r1, sp
    bl	FormatTimeMMSS
    add	r0, r4, #0
    bl	StringLength
    add	r0, #1
    ldr	r2, .L_data_7
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    add	r5, r5, r0
    add	r0, r5, #0
    movs	r1, #48
    ldr	r2, .L_data_8
    mov	r3, sp
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #48
    movs	r2, #8
    mov	r3, sp
    bl	F_080E03B8
    ldr	r3, .L_data_9
    ldr	r5, .L_data_10
    add	r7, r3, r5
    mov	r0, r9
    ldrb	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_8
    add	r4, #182
    add	r0, r4, #0
    bl	StringLength
    add	r0, #4
    ldr	r2, .L_data_7
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    mov	r3, r9
    sub	r5, r3, r0
    movs	r0, #64
    str	r0, [sp, #8]
    add	r0, r5, #0
    movs	r1, #64
    ldr	r2, .L_data_8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #64
    movs	r2, #8
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r4, #0
    bl	StringLength
    add	r0, #1
    ldr	r2, .L_data_7
    ldrb	r2, [r2, #8]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r1, sl
    ldr	r1, [r1, #0]
    mul	r0, r1
    add	r5, r5, r0
    ldrb	r0, [r7, #0]
    lsl	r3, r0, #25
    lsr	r3, r3, #28
    add	r0, r5, #0
    movs	r1, #64
    ldr	r2, .L_data_8
    bl	F_080E089C
    ldrb	r1, [r7, #0]
    lsl	r3, r1, #25
    lsr	r3, r3, #28
    add	r0, r5, #0
    movs	r1, #64
    movs	r2, #1
    bl	F_080E089C
    ldrb	r7, [r7, #0]
    lsl	r1, r7, #25
    lsr	r1, r1, #28
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    sub	r6, r6, r0
    cmp	r6, #0
    bge	.L_loc_8
    b	.L_loc_7
    .hword 0x0000
.L_data_5:
    .word str_correct
.L_data_6:
    .word font_desc_width
.L_data_7:
    .word TextState
.L_data_8:
    .word 0x00002007
.L_data_9:
    .word Duelist
.L_data_10:
    .word 0x00005631
.L_loc_6:
    ldr	r4, .L_data_11
    add	r0, r4, #0
    bl	StringLength
    ldr	r2, .L_data_12
    ldr	r1, .L_data_13
    ldrb	r1, [r1, #8]
    lsl	r1, r1, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    add	r2, #8
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    mul	r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    movs	r1, #120
    sub	r5, r1, r0
    movs	r2, #36
    str	r2, [sp, #8]
    ldr	r2, .L_data_14
    add	r0, r5, #0
    movs	r1, #36
    add	r3, r4, #0
    bl	F_080E03B8
    add	r0, r5, #0
    movs	r1, #36
    movs	r2, #2
    add	r3, r4, #0
    bl	F_080E03B8
.L_loc_7:
    movs	r6, #0
.L_loc_8:
    ldr	r3, [sp, #8]
    add	r3, #14
    str	r3, [sp, #8]
    bl	F_080897FC
    bl	F_08089850
    ldr	r2, .L_data_15
    ldr	r4, .L_data_16
    movs	r0, #2
    movs	r1, #9
    add	r3, r4, #0
    bl	F_080E03B8
    movs	r0, #2
    movs	r1, #9
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r2, .L_data_14
    movs	r0, #192
    movs	r1, #21
    add	r3, r6, #0
    bl	F_080E089C
    movs	r0, #192
    movs	r1, #21
    movs	r2, #1
    add	r3, r6, #0
    bl	F_080E089C
    bl	F_080898CC
    ldr	r1, .L_data_17
    ldr	r5, .L_data_18
    add	r1, r1, r5
    movs	r0, #127
    and	r6, r0
    lsl	r2, r6, #4
    ldr	r0, .L_data_19
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [sp, #8]
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_data_11:
    .word str_incorrect
.L_data_12:
    .word font_desc_width
.L_data_13:
    .word TextState
.L_data_14:
    .word 0x00002007
.L_data_15:
    .word 0x00002001
.L_data_16:
    .word str_timed_duel_score
.L_data_17:
    .word SysState
.L_data_18:
    .word SysState_unk_20E_0
.L_data_19:
    .word MonsterRecord_unk_4_11_MASK + 0xf
