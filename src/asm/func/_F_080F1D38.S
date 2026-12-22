.file "_F_080F1D38.S"
.thumb
F_080F1D38:
    push	{r4, lr}
    sub	sp, #12
    add	r4, r0, #0
    ldr	r1, =sound_rate_tune
    mov	r0, sp
    movs	r2, #10
    .hword 0xF000, 0xFCB2   @ bl	0x80f26ac
    ldr	r0, =SoundDriver
    ldr	r1, =SoundDriver_unk_38A
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r0, #1
    add	r0, sp
    ldrh	r0, [r0, #0]
    mul	r0, r4
    asr	r0, r0, #12
    b	.L_skip_2
    .ltorg
.L_skip:
    add	r0, r4, #0
.L_skip_2:
    add	sp, #12
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldrsh	r0, [r6, r7]
    .hword 0xE92D, 0xD0D0   @ stmdb	sp!, {r4, r6, r7, ip, lr, pc}
    b	ResetAndRestart
    .hword 0x0000
    b	F_080F24C6
    asr	r0, r6, #32
    b	F_080F24CA
    str	r5, [r1, #0]
    b	.L_skip_3
    lsl	r4, r1, #0
    b	F_080F189E
    lsl	r0, r1, #0
    b	F_080F18A2
    lsl	r4, r0, #0
    b	F_080F18A6
    lsl	r0, r2, #0
    b	F_080F16AA
    asr	r4, r0, #32
    b	F_080F2244
    .hword 0xFFF9, 0x1AFF   @ @	<UNDEFINED> instruction: 0xfff91aff
    lsl	r0, r4, #16
    b	F_080F18E8
    add	sp, #0
    b	F_080F18CE
    strb	r4, [r3, #16]
    b	F_080F18F0
    add	r0, pc, #48
    b	F_080F24F6
    asr	r6, r7, #2
    b	.L_skip_4
    asr	r1, r4, #16
    b	.L_skip_5
    lsl	r6, r0, #0
    sub	r2, #0
    add	r0, pc, #784
    b	F_080F18E0
    sub	sp, #288
    .hword 0xE58D   @ b.n	0x80f18e4
    lsl	r3, r0, #0
    b	.L_skip_6
    str	r0, [r0, #48]
    b	.L_skip_7
    lsl	r6, r3, #1
    .hword 0xEA00, 0xA0C4   @ @	<UNDEFINED> instruction: 0xea00a0c4
    b	F_080F1914
    sub	sp, #288
    b	F_080F1918
    .hword 0xB12B   @ cbz	r3, 0x80f1dea
    b	.L_skip_8
    strb	r0, [r3, #0]
    b	F_080F2274
    add	r0, pc, #4
    b	F_080F229E
    .hword 0xFFF1, 0x1AFF   @ @	<UNDEFINED> instruction: 0xfff11aff
    movs	r0, #13
    b	.L_skip_9
    add	r3, #220
    b	F_080F1934
    and	r0, r2
    b	F_080F253A
    .hword 0xB32B   @ cbz	r3, 0x80f1e46
    b	.L_skip_10
    lsl	r6, r0, #0
    sub	r0, r0, r0
    asr	r4, r0, #32
    b	F_080F172A
    asr	r0, r4, #32
    b	F_080F1990
    add	r1, r4, r0
    b	.L_skip_11
    asr	r1, r0, #32
    b	F_080F1798
    and	r1, r0
    b	F_080F22BE
    .hword 0xFFF9, 0x1AFF   @ @	<UNDEFINED> instruction: 0xfff91aff
    lsl	r5, r5, #0
    .hword 0xEA00, 0x63B4   @ and.w	r3, r0, r4, ror #26
    b	F_080F1960
    str	r0, [sp, #256]
    b	F_080F2340
    sub	sp, #172
    b	.L_skip_12
    lsl	r5, r0, #0
    cmp	r2, #0
    add	sp, #0
    b	F_080F2572
    str	r0, [sp, #512]
    b	F_080F2350
    str	r4, [r2, #0]
    b	F_080F2346
    movs	r0, #13
    b	.L_skip_13
    add	r3, #152
    b	F_080F1980
    and	r0, r2
    b	F_080F2586
    str	r0, [r0, r0]
    b	F_080F1976
    add	r0, pc, #44
    b	F_080F19FA
    lsl	r2, r1, #0
    b	F_080F19FE
    strb	r0, [r0, #10]
    b	.L_skip_14
    asr	r1, r0, #32
    b	F_080F235A
    asr	r2, r1, #32
    b	F_080F19EA
    asr	r0, r1, #32
    b	F_080F1A0E
    lsl	r1, r0, #0
    b	.L_skip_15
    lsl	r7, r7, #3
    b	F_080F226A
    strh	r0, [r0, #20]
    b	.L_skip_16
    stmia	r0!, {r2}
    b	F_080F17A4
    lsl	r1, r2, #3
    b	F_080F2224
    lsl	r2, r3, #2
    b	.L_skip_17
.L_loop:
    lsl	r0, r0, #17
.L_skip_17:
    b	.L_skip_18
    lsl	r1, r0, #0
    cmp	r0, r0
    lsr	r4, r1, #1
    b	.L_skip_19
    lsl	r1, r0, #0
    b	F_080F1A1A
    str	r0, [r0, r0]
    b	F_080F19B2
    lsr	r5, r0, #1
    b	.L_skip_20
    lsl	r2, r6, #2
    .hword 0xE1C2   @ b.n	0x80f221a
    lsl	r1, r0, #0
    b	F_080F1820
    lsl	r2, r2, #3
    b	.L_skip_21
    lsl	r2, r3, #2
    b	.L_skip_22
    lsl	r0, r0, #17
.L_skip_22:
    b	F_080F2206
    lsl	r1, r0, #0
    cmp	r0, r0
    ldmia	r0!, {r2, r3}
    b	.L_skip_23
    lsr	r4, r1, #1
    b	.L_skip_24
    lsl	r2, r0, #0
    b	F_080F1846
    ldr	r5, [r0, r0]
    b	F_080F21FA
    lsr	r5, r0, #1
    b	.L_skip_25
    lsl	r4, r6, #2
    b	.L_skip_26
    lsl	r7, r3, #0
    b	F_080F1A4C
    and	r1, r0
    b	F_080F2372
    .hword 0xFFE7, 0x1AFF   @ @	<UNDEFINED> instruction: 0xffe71aff
    sub	sp, #172
    .hword 0xE1B0   @ b.n	0x80f2232
    .hword 0xFFD7, 0x2AFF   @ @	<UNDEFINED> instruction: 0xffd72aff
    beq	.L_loop
    b	CallFunctionBxR9
    lsl	r0, r0, #12
    b	F_080F1A1C
    strb	r4, [r3, #0]
    b	F_080F23E2
    asr	r4, r0, #32
    b	F_080F23E6
    movs	r2, #248
    b	F_080F1A28
    add	r0, #32
    b	F_080F23F2
.L_skip_7:
    cmn	r4, r6
    b	F_080F1A30
    ldrb	r1, [r2, r4]
    b	F_080F2636
    str	r0, [r6, #44]
    b	F_080F1A38
    movs	r0, #0
    b	F_080F1A0C
    str	r4, [r0, #0]
    b	F_080F1A10
    and	r0, r1
    b	F_080F1A14
    strh	r0, [r1, #0]
    b	F_080F1A38
    str	r2, [r7, r2]
    b	F_080F229C
    str	r4, [sp, #456]
    b	F_080F261A
    add	r0, #12
    b	F_080F1A24
    str	r0, [r2, #0]
    b	F_080F1A28
    and	r4, r2
    b	F_080F1A2C
    strh	r4, [r2, #0]
    b	F_080F1A50
    str	r6, [r6, r6]
    b	F_080F22B4
    add	r1, pc, #4
    .hword 0xE3C9   @ b.n	0x80f26bc
    movs	r0, #0
    b	F_080F1A3C
    lsl	r4, r0, #0
    b	F_080F1A40
    str	r0, [sp, #32]
    b	F_080F1A44
    strh	r0, [r1, #0]
    b	F_080F1A68
    add	r0, #12
    b	F_080F1A4C
    asr	r0, r2, #32
    b	F_080F1A50
    add	r0, pc, #80
    b	F_080F1A54
    strh	r4, [r2, #0]
    b	F_080F1A78
    ldrsh	r0, [r6, r7]
    .hword 0xE8BD, 0xFF1E   @ ldmia.w	sp!, {r1, r2, r3, r4, r8, r9, sl, fp, ip, sp, lr, pc}
    b	.L_skip_27
    strh	r0, [r6, #12]
    b	F_080F2304
    str	r4, [sp, #160]
    .hword 0xE1A0   @ b.n	0x80f229a
    strh	r7, [r7, #6]
    .hword 0xE208   @ b.n	0x80f236e
    stmia	r0!, {r2}
    b	F_080F1A90
.L_skip_14:
    str	r0, [r0, r0]
    b	F_080F1A94
    and	r0, r2
.L_skip_15:
    b	F_080F26AA
    add	r0, #186
    b	F_080F231C
    movs	r0, #184
    b	F_080F2320
    .hword 0x0000
    .hword 0xE3A0   @ b.n	0x80f26b6
    asr	r6, r1, #32
    b	F_080F1B28
.L_skip_16:
    lsl	r6, r0, #0
    b	F_080F25A0
    lsl	r3, r5, #0
    sub	r0, r0, r0
    lsl	r1, r1, #0
    .hword 0xE158   @ b.n	0x80f2236
    lsl	r4, r2, #1
.L_skip_19:
    lsr	r0, r0, #8
    add	r0, pc, #16
    b	F_080F242C
    asr	r0, r2, #3
    b	F_080F22FC
    lsr	r1, r2, #6
.L_skip_20:
    b	.L_skip_28
    .hword 0xB3CB   @ cbz	r3, 0x80f200a
    b	F_080F22DA
    lsl	r0, r3, #6
    b	.L_skip_29
    asr	r1, r0, #15
    b	F_080F22E2
.L_skip_29:
    and	r1, r0
    b	F_080F244E
    lsl	r0, r2, #0
    ldr	r2, =0xE1D600F2
    .ltorg
.L_skip_28:
    lsl	r1, r0, #0
    b	.L_skip_30
    lsl	r2, r6, #2
.L_skip_24:
    b	F_080F2342
    lsl	r0, r6, #3
    .hword 0xE1D6   @ b.n	0x80f2366
    lsl	r3, r1, #0
    b	.L_skip_31
    lsl	r4, r6, #2
.L_skip_25:
    b	.L_skip_11
    add	r0, #2
    b	.L_skip_32
    lsl	r3, r4, #24
    b	F_080F232A
    .hword 0xFFF4, 0x0AFF   @ @	<UNDEFINED> instruction: 0xfff40aff
    add	r6, #0
    b	.L_skip_33
    .hword 0xC000   @ stmia	r0!, {}
    b	.L_skip_34
    .hword 0xF00A, 0xC1A0   @ blx	0x8cfc318
    lsl	r6, r1, #0
    b	F_080F1B8C
    lsl	r0, r4, #14
    b	F_080F2342
    lsl	r5, r0, #0
    cmp	r2, #0
    .hword 0x0000
    .hword 0xE3A0   @ b.n	0x80f272a
    lsl	r6, r7, #2
    b	F_080F237C
    str	r0, [r0, r0]
    b	F_080F1B00
    stmia	r0!, {r2}
    b	F_080F1B04
    add	r0, #186
    b	F_080F2388
    .hword 0xFF75, 0xEAFF   @ vpmin.u<illegal	width 64>	q15, <illegal reg q10.5>, <illegal reg q15.5>
    lsl	r4, r7, #3
    b	F_080F23B0
    lsr	r0, r0, #2
    .hword 0xE1B0   @ b.n	0x80f2366
    str	r4, [r4, r7]
    add	r5, #159
    str	r4, [r4, r7]
    movs	r5, #159
    ldrsb	r0, [r4, r6]
    b	.L_skip_35
    str	r0, [r0, r0]
    b	F_080F1B40
    stmia	r0!, {r2}
    b	F_080F1B44
.L_skip_33:
    lsl	r0, r1, #0
    b	F_080F1B48
    .hword 0xC000   @ stmia	r0!, {}
    b	.L_skip_36
    str	r4, [r2, r0]
    b	F_080F1B54
    str	r0, [r0, r0]
    b	.L_skip_37
    .hword 0x0000
    .hword 0xE3A0   @ b.n	0x80f276e
    .hword 0xF00A, 0xE1A0   @ blx	0x84fc370
    lsl	r2, r0, #0
    b	F_080F2658
    lsl	r2, r2, #1
    sub	r0, r0, r0
    add	r0, pc, #16
    b	F_080F24DC
    asr	r2, r6, #6
    b	CallFunctionBxR8
    asr	r1, r4, #16
    b	F_080F23A6
    lsl	r7, r0, #0
.L_skip_26:
    lsr	r0, r0, #8
    .hword 0x0000
    b	.L_skip_38
.L_skip_21:
    lsl	r2, r0, #0
    bge	.L_skip_39
    lsl	r3, r2, #0
.L_skip_39:
    b	F_080F1BE4
    asr	r2, r2, #7
    b	CallFunctionBxLr
    .hword 0xFFCC, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffcceaff
    asr	r0, r0, #32
    .hword 0xE3A0   @ b.n	0x80f27a2
    asr	r3, r2, #32
    b	F_080F1BF4
    .hword 0x0000
    b	F_080F242A
    asr	r1, r2, #3
    b	F_080F2218
    asr	r0, r0, #1
    b	F_080F2594
    lsl	r5, r2, #0
    ldrh	r0, [r0, r0]
    asr	r0, r4, #32
    b	F_080F259C
    lsl	r0, r1, #0
    ldr	r2, =0xE5970014
    .ltorg
    lsl	r0, r0, #1
    b	F_080F2506
    lsl	r1, r0, #2
    b	.L_skip_12
    asr	r0, r6, #3
    b	F_080F242E
    asr	r2, r2, #32
.L_skip_34:
    b	F_080F1C20
    asr	r1, r0, #17
    b	F_080F23D6
    lsl	r2, r0, #0
    .hword 0xE3A0   @ b.n	0x80f27da
    lsl	r3, r2, #0
    b	F_080F1C2C
    .hword 0xFFBB, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffbbeaff
    lsl	r0, r2, #0
    b	F_080F25C8
    lsl	r2, r0, #0
    ldr	r2, =0xE3A01000
    .ltorg
    lsl	r1, r0, #0
    lsl	r5, r2, #19
    lsl	r2, r0, #0
.L_skip_30:
    .hword 0xEA00, 0x0010   @ and.w	r0, r0, r0, lsr #32
    b	F_080F25DA
    lsl	r1, r0, #0
.L_skip_36:
    lsl	r5, r2, #19
    asr	r1, r2, #3
.L_skip_31:
    b	F_080F226C
    asr	r2, r2, #32
    b	F_080F1C54
    lsl	r3, r2, #0
    b	F_080F1C58
    .hword 0xFFB0, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffb0eaff
.L_skip_32:
    lsl	r1, r0, #0
.L_skip_3:
    b	F_080F2572
    .hword 0xFFE4, 0x5AFF   @ @	<UNDEFINED> instruction: 0xffe45aff
    .hword 0x0000
    .hword 0xE3E0   @ b.n	0x80f289a
    .hword 0xFFAB, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffabeaff
    lsr	r2, r0, #12
    .hword 0xE352   @ b.n	0x80f2786
    lsl	r2, r2, #0
    lsr	r0, r0, #8
    asr	r0, r2, #3
    b	F_080F2454
    lsl	r0, r3, #6
    b	.L_skip_38
    asr	r1, r0, #15
    b	F_080F2432
.L_skip_38:
    and	r1, r0
    b	F_080F259E
    .hword 0xFFBC, 0x4AFF   @ @	<UNDEFINED> instruction: 0xffbc4aff
    .hword 0x0000
    b	F_080F1C2A
    ldr	r0, [sp, #256]
    b	Mod
    str	r0, [sp, #712]
    b	F_080F2492
    lsr	r0, r0, #32
    b	F_080F244A
    ldr	r0, [sp, #256]
    b	F_080F2210
    str	r0, [sp, #720]
    b	F_080F229E
    add	r0, #2
    b	ResetAndRestart
    lsl	r3, r4, #24
    b	F_080F247A
    .hword 0xFFF4, 0x0AFF   @ @	<UNDEFINED> instruction: 0xfff40aff
.L_skip_35:
    add	r6, #0
.L_skip_5:
    b	.L_skip_4
    .hword 0xC000   @ stmia	r0!, {}
.L_skip_8:
    b	.L_skip_18
    .hword 0xFFEE, 0xCAFF   @ @	<UNDEFINED> instruction: 0xffeecaff
    add	r0, pc, #304
    b	F_080F25CC
    .hword 0xFFA9, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffa9eaff
    and	r2, r0
.L_skip_9:
    b	F_080F25DE
.L_skip_37:
    .hword 0xFFAC, 0x4AFF   @ @	<UNDEFINED> instruction: 0xffac4aff
    asr	r1, r2, #3
    b	F_080F22E8
    lsl	r0, r3, #6
    b	.L_skip_40
    asr	r1, r0, #15
    b	F_080F2486
.L_skip_40:
    lsl	r4, r0, #0
    b	F_080F1C76
    ldr	r0, [sp, #256]
    b	F_080F2250
    str	r0, [sp, #728]
.L_skip_11:
    b	F_080F24DE
    lsr	r0, r0, #32
    b	F_080F2496
    ldr	r0, [sp, #256]
    b	F_080F225C
    str	r0, [sp, #720]
    b	F_080F24EA
    .hword 0x0000
.L_skip_10:
    .hword 0xE596   @ b.n	0x80f1c8e
    ldr	r0, [sp, #256]
    b	F_080F2268
    str	r0, [sp, #712]
    b	F_080F24F6
.L_skip_4:
    lsr	r0, r0, #32
    b	F_080F24AE
    ldr	r0, [sp, #256]
    b	F_080F2274
    str	r0, [sp, #736]
    .hword 0xE0C6   @ b.n	0x80f2302
    stmia	r0!, {r0}
    b	F_080F2632
    .hword 0xFFEC, 0xCAFF   @ @	<UNDEFINED> instruction: 0xffeccaff
    add	r0, pc, #336
.L_skip_13:
    b	F_080F2620
    .hword 0xFF94, 0xEAFF   @ @	<UNDEFINED> instruction: 0xff94eaff
    asr	r0, r2, #3
    b	CallFunctionBxR9
    lsl	r0, r3, #6
.L_skip_12:
    b	.L_skip_41
    asr	r1, r0, #15
    b	F_080F24D2
.L_skip_41:
    and	r1, r0
    b	F_080F263E
    .hword 0xFF94, 0x4AFF   @ @	<UNDEFINED> instruction: 0xff944aff
    .hword 0x0000
    b	F_080F1CCA
    ldr	r0, [sp, #256]
    b	F_080F22A4
    str	r0, [sp, #712]
    b	F_080F2532
    lsr	r0, r0, #32
    b	F_080F24EA
    ldr	r0, [sp, #256]
    b	F_080F22B0
    str	r0, [sp, #720]
    b	F_080F233E
.L_skip_27:
    add	r0, #2
    b	F_080F22BC
    lsl	r3, r4, #24
    b	F_080F251A
    .hword 0xFFF4, 0x0AFF   @ @	<UNDEFINED> instruction: 0xfff40aff
    add	r6, #0
    b	F_080F2208
    .hword 0xC000   @ stmia	r0!, {}
    b	F_080F227E
    .hword 0xFFEE, 0xCAFF   @ @	<UNDEFINED> instruction: 0xffeecaff
    .hword 0xFF85, 0xEAFF   @ @	<UNDEFINED> instruction: 0xff85eaff
    asr	r0, r2, #2
    lsl	r0, r0, #12
    lsr	r0, r6, #31
    lsl	r0, r0, #12
    asr	r4, r1, #32
    lsl	r0, r0, #12
    asr	r4, r2, #1
    lsl	r0, r0, #12
    asr	r4, r1, #32
.L_skip_18:
    lsl	r0, r0, #12
    lsl	r0, r4, #2
    lsl	r0, r0, #16
.L_skip_6:
    asr	r4, r1, #32
    lsl	r0, r0, #12
    lsl	r4, r0, #0
    strh	r0, [r0, #34]
    asr	r0, r1, #32
.L_skip_23:
    lsl	r0, r0, #12
    .ifdef REGION_JP
    .hword 0xDCB0
    .else
    b	F_080F2654
    .endif
    lsr	r6, r3, #32
    .ifdef REGION_JP
    .hword 0x27D0
    .else
    cmp	r5, #80
    .endif
    lsr	r7, r1, #32
