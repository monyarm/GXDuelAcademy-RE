.file "runPdaDuelists.S"
.thumb
RunPdaDuelists:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r0, #0
    mov	r8, r0
    ldr	r6, =PdaDuelistsScreen
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    mov	r9, r0
    bl	PulsePdaCursor
    bl	DrawPdaDuelists
    ldr	r0, =PdaScreen
    ldrh	r0, [r0, #18]
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    ldr	r2, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    cmp	r0, #0
    beq	.L_skip_8
    ldrb	r2, [r6, #0]
    movs	r0, #112
    and	r0, r2
    cmp	r0, #16
    bne	.L_skip_9
    ldrh	r2, [r6, #0]
    movs	r0, #192
    lsl	r0, r0, #1
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_8
    lsl	r1, r2, #23
    lsr	r1, r1, #30
    sub	r1, #1
    movs	r0, #3
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFFE7F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    ldr	r2, =pda_duelist_cells
    lsl	r0, r0, #23
    lsr	r0, r0, #30
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r2, #2
    add	r1, r1, r2
    movs	r2, #15
    ldrb	r1, [r1, #0]
    and	r2, r1
    movs	r0, #16
    neg	r0, r0
    ldrb	r7, [r6, #0]
    and	r0, r7
    orr	r0, r2
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldrb	r1, [r6, #1]
    movs	r0, #6
    and	r0, r1
    cmp	r0, #4
    bne	.L_skip_8
    movs	r0, #7
    neg	r0, r0
    and	r0, r1
    strb	r0, [r6, #1]
    ldr	r1, =pda_duelist_cells
    lsl	r0, r2, #25
    lsr	r0, r0, #29
    lsl	r0, r0, #1
    add	r0, r0, r1
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
.L_skip_10:
    strb	r0, [r6, #0]
.L_skip_8:
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    ldr	r6, =PdaDuelistsScreen
    cmp	r0, #0
    beq	.L_skip_11
    ldrb	r2, [r6, #0]
    movs	r0, #112
    and	r0, r2
    cmp	r0, #16
    bne	.L_skip_12
    ldrh	r2, [r6, #0]
    lsl	r1, r2, #23
    lsr	r0, r1, #30
    cmp	r0, #1
    bhi	.L_skip_11
    add	r1, r0, #0
    add	r1, #1
    movs	r0, #3
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFFE7F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #0]
    ldr	r2, =pda_duelist_cells
    lsl	r0, r0, #23
    lsr	r0, r0, #30
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r2, #2
    add	r1, r1, r2
    movs	r2, #15
    ldrb	r1, [r1, #0]
    and	r2, r1
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #0]
    and	r0, r1
    orr	r0, r2
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldrb	r1, [r6, #1]
    movs	r0, #6
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    movs	r0, #7
    neg	r0, r0
    and	r0, r1
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r6, #1]
    ldr	r1, =pda_duelist_cells
    lsl	r0, r2, #25
    lsr	r0, r0, #29
    lsl	r0, r0, #1
    add	r1, #12
    add	r0, r0, r1
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
.L_skip_13:
    strb	r0, [r6, #0]
.L_skip_11:
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r5, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r2, [r6, #0]
    movs	r3, #112
    add	r0, r3, #0
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_14
    lsl	r0, r2, #25
    lsr	r0, r0, #29
    sub	r0, #1
    movs	r1, #7
    and	r0, r1
    lsl	r0, r0, #4
    movs	r1, #113
    neg	r1, r1
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #0]
    and	r1, r3
    cmp	r1, #16
    bne	.L_skip_15
    ldrh	r2, [r6, #0]
    movs	r0, #192
    lsl	r0, r0, #1
    and	r0, r2
    cmp	r0, #128
    beq	.L_skip_16
    lsl	r1, r2, #23
    ldrb	r3, [r6, #1]
    lsl	r0, r3, #29
    lsr	r1, r1, #30
    lsr	r0, r0, #30
    cmp	r1, r0
    beq	.L_skip_16
    ldr	r0, =0xFFFFFE7F
    and	r0, r2
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r6, #0]
.L_skip_16:
    ldr	r2, =pda_duelist_cells
    ldrh	r7, [r6, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #30
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r2, #2
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r6, #0]
    and	r0, r2
    b	.L_skip_17
    .ltorg
.L_skip_15:
    ldrh	r1, [r6, #0]
    movs	r0, #192
    lsl	r0, r0, #1
    and	r0, r1
    cmp	r0, #128
    beq	.L_skip_18
    lsl	r1, r1, #23
    lsr	r1, r1, #30
    lsl	r1, r1, #1
    movs	r0, #7
    neg	r0, r0
    ldrb	r3, [r6, #1]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #1]
.L_skip_18:
    ldr	r4, =pda_duelist_cells
    ldrb	r3, [r6, #0]
    lsl	r2, r3, #25
    lsr	r2, r2, #29
    ldrb	r7, [r6, #1]
    lsl	r1, r7, #29
    lsr	r1, r1, #30
    lsl	r0, r1, #1
    add	r0, r0, r1
    add	r0, r0, r2
    lsl	r0, r0, #1
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r3
.L_skip_17:
    orr	r0, r1
    strb	r0, [r6, #0]
.L_skip_14:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_19
    ldrb	r2, [r6, #0]
    lsl	r1, r2, #25
    lsr	r0, r1, #29
    cmp	r0, #1
    bhi	.L_skip_19
    add	r1, r0, #0
    add	r1, #1
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #4
    movs	r0, #113
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
    movs	r1, #112
    and	r0, r1
    cmp	r0, #16
    bne	.L_skip_20
    ldrh	r2, [r6, #0]
    movs	r0, #192
    lsl	r0, r0, #1
    and	r0, r2
    cmp	r0, #128
    beq	.L_skip_21
    lsl	r1, r2, #23
    ldrb	r3, [r6, #1]
    lsl	r0, r3, #29
    lsr	r1, r1, #30
    lsr	r0, r0, #30
    cmp	r1, r0
    beq	.L_skip_21
    ldr	r0, =0xFFFFFE7F
    and	r0, r2
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r6, #0]
.L_skip_21:
    ldr	r2, =pda_duelist_cells
    ldrh	r7, [r6, #0]
    lsl	r1, r7, #23
    lsr	r1, r1, #30
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r2, #2
    add	r0, r0, r2
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r6, #0]
    and	r0, r2
    b	.L_skip_22
    .ltorg
.L_skip_20:
    ldrh	r1, [r6, #0]
    movs	r0, #192
    lsl	r0, r0, #1
    and	r0, r1
    cmp	r0, #128
    beq	.L_skip_23
    lsl	r1, r1, #23
    lsr	r1, r1, #30
    lsl	r1, r1, #1
    movs	r0, #7
    neg	r0, r0
    ldrb	r3, [r6, #1]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r6, #1]
.L_skip_23:
    ldr	r4, =pda_duelist_cells
    ldrb	r3, [r6, #0]
    lsl	r2, r3, #25
    lsr	r2, r2, #29
    ldrb	r7, [r6, #1]
    lsl	r1, r7, #29
    lsr	r1, r1, #30
    lsl	r0, r1, #1
    add	r0, r0, r1
    add	r0, r0, r2
    lsl	r0, r0, #1
    add	r0, r0, r4
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #16
    neg	r0, r0
    and	r0, r3
.L_skip_22:
    orr	r0, r1
    strb	r0, [r6, #0]
.L_skip_19:
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #28
    lsr	r0, r1, #28
    cmp	r0, r9
    beq	.L_skip_24
    bl	DrawDuelistBio
    movs	r0, #0
    bl	PlaySfx
.L_skip_24:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r2, #1
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_25
    ldrb	r3, [r6, #3]
    lsr	r0, r3, #3
    movs	r1, #7
    ldrb	r7, [r6, #4]
    and	r1, r7
    lsl	r1, r1, #5
    orr	r1, r0
    ldrb	r3, [r6, #0]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    asr	r1, r0
    and	r1, r2
    cmp	r1, #0
    beq	.L_skip_26
    movs	r0, #0
    movs	r1, #0
    bl	DrawDuelAppointment
    movs	r0, #0
    bl	F_080C2F38
    ldr	r0, [r6, #0]
    ldr	r1, =0xFFF807FF
    and	r0, r1
    str	r0, [r6, #0]
    ldr	r1, =PdaScreen
    ldrh	r0, [r1, #18]
    add	r0, #1
    strh	r0, [r1, #18]
    movs	r0, #1
    bl	PlaySfx
    b	.L_skip_5
    .ltorg
.L_skip_26:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_5
.L_skip_25:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_27
    b	.L_skip_5
.L_skip_27:
    movs	r0, #2
    bl	PlaySfx
    movs	r7, #1
    mov	r8, r7
    b	.L_skip_5
.L_skip_2:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_28
    ldr	r2, [r6, #0]
    movs	r3, #255
    lsl	r3, r3, #11
    add	r0, r2, #0
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_28
    lsl	r0, r2, #13
    lsr	r0, r0, #24
    sub	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #11
    ldr	r1, =0xFFF807FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r6, #0]
    and	r1, r3
    cmp	r1, #0
    bne	.L_skip_29
    movs	r0, #0
    bl	F_080C2F38
    b	.L_skip_30
    .ltorg
.L_skip_29:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_30:
    ldr	r0, =PdaDuelistsScreen
    ldr	r4, [r0, #0]
    lsl	r4, r4, #13
    lsr	r0, r4, #24
    movs	r1, #3
    bl	__udivsi3
    add	r5, r0, #0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    lsr	r4, r4, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	__umodsi3
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r5, #0
    bl	DrawDuelAppointment
    movs	r0, #0
    bl	PlaySfx
.L_skip_28:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_31
    ldr	r3, =PdaDuelistsScreen
    ldr	r2, [r3, #0]
    lsl	r1, r2, #13
    lsr	r0, r1, #24
    cmp	r0, #19
    bhi	.L_skip_31
    add	r1, r0, #0
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r0, =0xFFF807FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r1, #255
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #160
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_32
    movs	r0, #1
    bl	F_080C2F38
    b	.L_skip_33
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_32:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_33:
    ldr	r0, =PdaDuelistsScreen
    ldr	r4, [r0, #0]
    lsl	r4, r4, #13
    lsr	r0, r4, #24
    movs	r1, #3
    bl	__udivsi3
    add	r5, r0, #0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    lsr	r4, r4, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	__umodsi3
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r5, #0
    bl	DrawDuelAppointment
    movs	r0, #0
    bl	PlaySfx
.L_skip_31:
    ldr	r0, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_34
    movs	r4, #128
    lsl	r4, r4, #19
    ldrh	r1, [r4, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #1
    bl	PlaySfx
    ldr	r1, =PdaScreen
    ldrh	r0, [r1, #18]
    add	r0, #1
    strh	r0, [r1, #18]
    ldrh	r1, [r4, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r4, #0]
    b	.L_skip_35
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_35
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =PdaDuelistsScreen
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    bl	DrawDuelistBio
    ldr	r1, =PdaScreen
    ldrh	r0, [r1, #18]
    sub	r0, #1
    strh	r0, [r1, #18]
    movs	r0, #2
    bl	PlaySfx
.L_skip_35:
    bl	F_080C2F80
    b	.L_skip_5
    .ltorg
.L_skip_7:
    ldr	r4, [r6, #0]
    lsl	r4, r4, #13
    lsr	r0, r4, #24
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r0, #1
    mov	r8, r0
    lsr	r4, r4, #24
    add	r0, r4, #0
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, =table_17F322C
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #28
    lsr	r0, r0, #26
    add	r0, r0, r1
    ldr	r6, [r0, #0]
    movs	r0, #0
    mov	r9, r0
    mov	r0, r8
    add	r1, r5, #0
    add	r2, r6, #0
    bl	RefusesAppointment
    cmp	r0, #0
    bne	.L_skip_36
    mov	r0, r8
    add	r1, r5, #0
    add	r2, r6, #0
    bl	ChooseAppointmentRoom
    add	r7, r0, #0
    mov	r0, r8
    add	r1, r5, #0
    add	r2, r6, #0
    add	r3, r7, #0
    bl	PlanAppointment
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r1, r0
    orr	r1, r0
    lsr	r1, r1, #31
    mov	r9, r1
.L_skip_36:
    ldr	r5, =SysState
    lsl	r2, r7, #16
    lsr	r1, r2, #16
    movs	r0, #1
    and	r1, r0
    ldr	r7, =0x00000223
    add	r3, r5, r7
    lsl	r1, r1, #7
    movs	r4, #127
    add	r0, r4, #0
    ldrb	r7, [r3, #0]
    and	r0, r7
    orr	r0, r1
    strb	r0, [r3, #0]
    lsr	r2, r2, #17
    movs	r0, #137
    lsl	r0, r0, #2
    add	r1, r5, r0
    and	r2, r4
    movs	r0, #128
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    sub	r0, r6, #1
    cmp	r0, #6
    bhi	.L_skip_37
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
.L_case:
    movs	r7, #22
    b	.L_skip_38
.L_case_2:
    movs	r7, #17
    b	.L_skip_38
.L_case_3:
    movs	r7, #14
    b	.L_skip_38
.L_case_4:
    movs	r7, #11
    b	.L_skip_38
.L_skip_37:
    movs	r7, #1
.L_skip_38:
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_39
    ldr	r1, =SysState_date_shown
    add	r2, r5, r1
    movs	r0, #64
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    b	.L_skip_40
    .ltorg
.L_skip_39:
    ldr	r0, .L_pool_1
    add	r3, r5, r0
    movs	r0, #64
    ldrb	r1, [r3, #0]
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r1, =0xFFFF807F
    add	r0, r1, #0
    ldrh	r2, [r3, #0]
    and	r0, r2
    movs	r2, #128
    orr	r0, r2
    strh	r0, [r3, #0]
.L_skip_40:
    movs	r0, #137
    lsl	r0, r0, #2
    add	r3, r5, r0
    movs	r0, #255
    and	r6, r0
    lsl	r0, r6, #7
    ldrh	r2, [r3, #0]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r3, #0]
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #15
    ldr	r1, [r3, #0]
    ldr	r2, =0xFF807FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    movs	r3, #1
    mov	r8, r3
.L_skip_5:
    mov	r0, r8
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
.L_pool_1:
    .word 0x00000222
    .ltorg
