.file "_F_080F1D38.S"
.thumb
    push	{r4, lr}
    sub	sp, #12
    add	r4, r0, #0
    ldr	r1, =0x085EF640
    mov	r0, sp
    movs	r2, #10
    .hword 0xF000, 0xFCB2   @ bl	0x80f26ac
    ldr	r0, =0x03000B48
    ldr	r1, =0x0000038A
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
    b	BiosRamReset
    .hword 0x0000
    .hword 0xE3A0   @ b.n	0x80f24c6
    asr	r0, r6, #32
    .hword 0xE3A0   @ b.n	0x80f24ca
    str	r5, [r1, #0]
    b	.L_skip_3
    lsl	r4, r1, #0
    .hword 0xE586   @ b.n	0x80f189e
    lsl	r0, r1, #0
    .hword 0xE586   @ b.n	0x80f18a2
    lsl	r4, r0, #0
    .hword 0xE586   @ b.n	0x80f18a6
    lsl	r0, r2, #0
    .hword 0xE486   @ b.n	0x80f16aa
    asr	r4, r0, #32
    .hword 0xE251   @ b.n	0x80f2244
    .hword 0xFFF9, 0x1AFF   @ @	<UNDEFINED> instruction: 0xfff91aff
    lsl	r0, r4, #16
    .hword 0xE59F   @ b.n	0x80f18e8
    add	sp, #0
    .hword 0xE590   @ b.n	0x80f18ce
    strb	r4, [r3, #16]
    .hword 0xE59F   @ b.n	0x80f18f0
    add	r0, pc, #48
    .hword 0xE3A0   @ b.n	0x80f24f6
    asr	r6, r7, #2
    b	.L_skip_4
    asr	r1, r4, #16
    b	.L_skip_5
    lsl	r6, r0, #0
    sub	r2, #0
    add	r0, pc, #784
    .hword 0xE58D   @ b.n	0x80f18e0
    sub	sp, #288
    .hword 0xE58D   @ b.n	0x80f18e4
    lsl	r3, r0, #0
    b	.L_skip_6
    str	r0, [r0, #48]
    b	.L_skip_7
    lsl	r6, r3, #1
    .hword 0xEA00, 0xA0C4   @ @	<UNDEFINED> instruction: 0xea00a0c4
    .hword 0xE59D   @ b.n	0x80f1914
    sub	sp, #288
    .hword 0xE59D   @ b.n	0x80f1918
    .hword 0xB12B   @ cbz	r3, 0x80f1dea
    b	.L_skip_8
    strb	r0, [r3, #0]
    .hword 0xE247   @ b.n	0x80f2274
    add	r0, pc, #4
    .hword 0xE25A   @ b.n	0x80f229e
    .hword 0xFFF1, 0x1AFF   @ @	<UNDEFINED> instruction: 0xfff11aff
    movs	r0, #13
    b	.L_skip_9
    add	r3, #220
    b	F_080F1934
    and	r0, r2
    .hword 0xE3A0   @ b.n	0x80f253a
    .hword 0xB32B   @ cbz	r3, 0x80f1e46
    b	.L_skip_10
    lsl	r6, r0, #0
    sub	r0, r0, r0
    asr	r4, r0, #32
    .hword 0xE492   @ b.n	0x80f172a
    asr	r0, r4, #32
    b	F_080F1990
    add	r1, r4, r0
    b	.L_skip_11
    asr	r1, r0, #32
    .hword 0xE4C3   @ b.n	0x80f1798
    and	r1, r0
    .hword 0xE254   @ b.n	0x80f22be
    .hword 0xFFF9, 0x1AFF   @ @	<UNDEFINED> instruction: 0xfff91aff
    lsl	r5, r5, #0
    .hword 0xEA00, 0x63B4   @ and.w	r3, r0, r4, ror #26
    .hword 0xE59F   @ b.n	0x80f1960
    str	r0, [sp, #256]
    .hword 0xE28D   @ b.n	0x80f2340
    sub	sp, #172
    b	.L_skip_12
    lsl	r5, r0, #0
    cmp	r2, #0
    add	sp, #0
    .hword 0xE3A0   @ b.n	0x80f2572
    str	r0, [sp, #512]
    .hword 0xE28D   @ b.n	0x80f2350
    str	r4, [r2, #0]
    .hword 0xE286   @ b.n	0x80f2346
    movs	r0, #13
    b	.L_skip_13
    add	r3, #152
    .hword 0xE59F   @ b.n	0x80f1980
    and	r0, r2
    .hword 0xE3A0   @ b.n	0x80f2586
    str	r0, [r0, r0]
    .hword 0xE596   @ b.n	0x80f1976
    add	r0, pc, #44
    .hword 0xE5D6   @ b.n	0x80f19fa
    lsl	r2, r1, #0
    .hword 0xE5D6   @ b.n	0x80f19fe
    strb	r0, [r0, #10]
    b	.L_skip_14
    asr	r1, r0, #32
    .hword 0xE280   @ b.n	0x80f235a
    asr	r2, r1, #32
    .hword 0xE5C6   @ b.n	0x80f19ea
    asr	r0, r1, #32
    .hword 0xE5D6   @ b.n	0x80f1a0e
    lsl	r1, r0, #0
    b	.L_skip_15
    lsl	r7, r7, #3
    .hword 0xE200   @ b.n	0x80f226a
    strh	r0, [r0, #20]
    b	.L_skip_16
    stmia	r0!, {r2}
    .hword 0xE499   @ b.n	0x80f17a4
    lsl	r1, r2, #3
    .hword 0xE1D7   @ b.n	0x80f2224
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
    .hword 0xE5C8   @ b.n	0x80f1a1a
    str	r0, [r0, r0]
    .hword 0xE592   @ b.n	0x80f19b2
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
    .hword 0xE1B0   @ b.n	0x80f2206
    lsl	r1, r0, #0
    cmp	r0, r0
    ldmia	r0!, {r2, r3}
    b	.L_skip_23
    lsr	r4, r1, #1
    b	.L_skip_24
    lsl	r2, r0, #0
    .hword 0xE4C8   @ b.n	0x80f1846
    ldr	r5, [r0, r0]
    .hword 0xE1A0   @ b.n	0x80f21fa
    lsr	r5, r0, #1
    b	.L_skip_25
    lsl	r4, r6, #2
    b	.L_skip_26
    lsl	r7, r3, #0
    .hword 0xE5C3   @ b.n	0x80f1a4c
    and	r1, r0
    .hword 0xE254   @ b.n	0x80f2372
    .hword 0xFFE7, 0x1AFF   @ @	<UNDEFINED> instruction: 0xffe71aff
    sub	sp, #172
    .hword 0xE1B0   @ b.n	0x80f2232
    .hword 0xFFD7, 0x2AFF   @ @	<UNDEFINED> instruction: 0xffd72aff
    beq	.L_loop
    b	CallFunctionBxR9
    lsl	r0, r0, #12
    .hword 0xE59F   @ b.n	0x80f1a1c
    strb	r4, [r3, #0]
    .hword 0xE280   @ b.n	0x80f23e2
    asr	r4, r0, #32
    .hword 0xE280   @ b.n	0x80f23e6
    movs	r2, #248
    .hword 0xE59F   @ b.n	0x80f1a28
    add	r0, #32
    .hword 0xE282   @ b.n	0x80f23f2
.L_skip_7:
    cmn	r4, r6
    .hword 0xE59F   @ b.n	0x80f1a30
    ldrb	r1, [r2, r4]
    .hword 0xE3A0   @ b.n	0x80f2636
    str	r0, [r6, #44]
    .hword 0xE59F   @ b.n	0x80f1a38
    movs	r0, #0
    .hword 0xE587   @ b.n	0x80f1a0c
    str	r4, [r0, #0]
    .hword 0xE587   @ b.n	0x80f1a10
    and	r0, r1
    .hword 0xE587   @ b.n	0x80f1a14
    strh	r0, [r1, #0]
    .hword 0xE597   @ b.n	0x80f1a38
    str	r2, [r7, r2]
    .hword 0xE1C7   @ b.n	0x80f229c
    str	r4, [sp, #456]
    .hword 0xE384   @ b.n	0x80f261a
    add	r0, #12
    .hword 0xE587   @ b.n	0x80f1a24
    str	r0, [r2, #0]
    .hword 0xE587   @ b.n	0x80f1a28
    and	r4, r2
    .hword 0xE587   @ b.n	0x80f1a2c
    strh	r4, [r2, #0]
    .hword 0xE597   @ b.n	0x80f1a50
    str	r6, [r6, r6]
    .hword 0xE1C7   @ b.n	0x80f22b4
    add	r1, pc, #4
    .hword 0xE3C9   @ b.n	0x80f26bc
    movs	r0, #0
    .hword 0xE587   @ b.n	0x80f1a3c
    lsl	r4, r0, #0
    .hword 0xE587   @ b.n	0x80f1a40
    str	r0, [sp, #32]
    .hword 0xE587   @ b.n	0x80f1a44
    strh	r0, [r1, #0]
    .hword 0xE597   @ b.n	0x80f1a68
    add	r0, #12
    .hword 0xE587   @ b.n	0x80f1a4c
    asr	r0, r2, #32
    .hword 0xE587   @ b.n	0x80f1a50
    add	r0, pc, #80
    .hword 0xE587   @ b.n	0x80f1a54
    strh	r4, [r2, #0]
    .hword 0xE597   @ b.n	0x80f1a78
    ldrsh	r0, [r6, r7]
    .hword 0xE8BD, 0xFF1E   @ ldmia.w	sp!, {r1, r2, r3, r4, r8, r9, sl, fp, ip, sp, lr, pc}
    b	.L_skip_27
    strh	r0, [r6, #12]
    .hword 0xE1D7   @ b.n	0x80f2304
    str	r4, [sp, #160]
    .hword 0xE1A0   @ b.n	0x80f229a
    strh	r7, [r7, #6]
    .hword 0xE208   @ b.n	0x80f236e
    stmia	r0!, {r2}
    .hword 0xE597   @ b.n	0x80f1a90
.L_skip_14:
    str	r0, [r0, r0]
    .hword 0xE597   @ b.n	0x80f1a94
    and	r0, r2
.L_skip_15:
    .hword 0xE3A0   @ b.n	0x80f26aa
    add	r0, #186
    .hword 0xE1D7   @ b.n	0x80f231c
    movs	r0, #184
    .hword 0xE1D7   @ b.n	0x80f2320
    .hword 0x0000
    .hword 0xE3A0   @ b.n	0x80f26b6
    asr	r6, r1, #32
    .hword 0xE5D7   @ b.n	0x80f1b28
.L_skip_16:
    lsl	r6, r0, #0
    .hword 0xE311   @ b.n	0x80f25a0
    lsl	r3, r5, #0
    sub	r0, r0, r0
    lsl	r1, r1, #0
    .hword 0xE158   @ b.n	0x80f2236
    lsl	r4, r2, #1
.L_skip_19:
    lsr	r0, r0, #8
    add	r0, pc, #16
    .hword 0xE24F   @ b.n	0x80f242c
    asr	r0, r2, #3
    .hword 0xE1B5   @ b.n	0x80f22fc
    lsr	r1, r2, #6
.L_skip_20:
    b	.L_skip_28
    .hword 0xB3CB   @ cbz	r3, 0x80f200a
    .hword 0xE1A0   @ b.n	0x80f22da
    lsl	r0, r3, #6
    b	.L_skip_29
    asr	r1, r0, #15
    .hword 0xE1A0   @ b.n	0x80f22e2
.L_skip_29:
    and	r1, r0
    .hword 0xE254   @ b.n	0x80f244e
    lsl	r0, r2, #0
    ldr	r2, =0xE1D600F2
    .ltorg
.L_skip_28:
    lsl	r1, r0, #0
    b	.L_skip_30
    lsl	r2, r6, #2
.L_skip_24:
    .hword 0xE1C6   @ b.n	0x80f2342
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
    .hword 0xE1B0   @ b.n	0x80f232a
    .hword 0xFFF4, 0x0AFF   @ @	<UNDEFINED> instruction: 0xfff40aff
    add	r6, #0
    b	.L_skip_33
    .hword 0xC000   @ stmia	r0!, {}
    b	.L_skip_34
    .hword 0xF00A, 0xC1A0   @ blx	0x8cfc318
    lsl	r6, r1, #0
    .hword 0xE5D7   @ b.n	0x80f1b8c
    lsl	r0, r4, #14
    .hword 0xE1B0   @ b.n	0x80f2342
    lsl	r5, r0, #0
    cmp	r2, #0
    .hword 0x0000
    .hword 0xE3A0   @ b.n	0x80f272a
    lsl	r6, r7, #2
    .hword 0xE1C7   @ b.n	0x80f237c
    str	r0, [r0, r0]
    b	F_080F1B00
    stmia	r0!, {r2}
    .hword 0xE587   @ b.n	0x80f1b04
    add	r0, #186
    .hword 0xE1C7   @ b.n	0x80f2388
    .hword 0xFF75, 0xEAFF   @ vpmin.u<illegal	width 64>	q15, <illegal reg q10.5>, <illegal reg q15.5>
    lsl	r4, r7, #3
    .hword 0xE1D7   @ b.n	0x80f23b0
    lsr	r0, r0, #2
    .hword 0xE1B0   @ b.n	0x80f2366
    str	r4, [r4, r7]
    add	r5, #159
    str	r4, [r4, r7]
    movs	r5, #159
    ldrsb	r0, [r4, r6]
    b	.L_skip_35
    str	r0, [r0, r0]
    .hword 0xE595   @ b.n	0x80f1b40
    stmia	r0!, {r2}
    .hword 0xE595   @ b.n	0x80f1b44
.L_skip_33:
    lsl	r0, r1, #0
    .hword 0xE595   @ b.n	0x80f1b48
    .hword 0xC000   @ stmia	r0!, {}
    b	.L_skip_36
    str	r4, [r2, r0]
    .hword 0xE597   @ b.n	0x80f1b54
    str	r0, [r0, r0]
    b	.L_skip_37
    .hword 0x0000
    .hword 0xE3A0   @ b.n	0x80f276e
    .hword 0xF00A, 0xE1A0   @ blx	0x84fc370
    lsl	r2, r0, #0
    .hword 0xE311   @ b.n	0x80f2658
    lsl	r2, r2, #1
    sub	r0, r0, r0
    add	r0, pc, #16
    .hword 0xE24F   @ b.n	0x80f24dc
    asr	r2, r6, #6
    b	CallFunctionBxR8
    asr	r1, r4, #16
    .hword 0xE1B0   @ b.n	0x80f23a6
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
    .hword 0xE5C7   @ b.n	0x80f1be4
    asr	r2, r2, #7
    b	CallFunctionBxLr
    .hword 0xFFCC, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffcceaff
    asr	r0, r0, #32
    .hword 0xE3A0   @ b.n	0x80f27a2
    asr	r3, r2, #32
    .hword 0xE5C7   @ b.n	0x80f1bf4
    .hword 0x0000
    .hword 0xE1E0   @ b.n	0x80f242a
    asr	r1, r2, #3
    .hword 0xE0D5   @ b.n	0x80f2218
    asr	r0, r0, #1
    .hword 0xE291   @ b.n	0x80f2594
    lsl	r5, r2, #0
    ldrh	r0, [r0, r0]
    asr	r0, r4, #32
    .hword 0xE291   @ b.n	0x80f259c
    lsl	r0, r1, #0
    ldr	r2, =0xE5970014
    .ltorg
    lsl	r0, r0, #1
    .hword 0xE240   @ b.n	0x80f2506
    lsl	r1, r0, #2
    b	.L_skip_12
    asr	r0, r6, #3
    .hword 0xE1D0   @ b.n	0x80f242e
    asr	r2, r2, #32
.L_skip_34:
    .hword 0xE5C7   @ b.n	0x80f1c20
    asr	r1, r0, #17
    .hword 0xE1A0   @ b.n	0x80f23d6
    lsl	r2, r0, #0
    .hword 0xE3A0   @ b.n	0x80f27da
    lsl	r3, r2, #0
    .hword 0xE5C7   @ b.n	0x80f1c2c
    .hword 0xFFBB, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffbbeaff
    lsl	r0, r2, #0
    .hword 0xE291   @ b.n	0x80f25c8
    lsl	r2, r0, #0
    ldr	r2, =0xE3A01000
    .ltorg
    lsl	r1, r0, #0
    lsl	r5, r2, #19
    lsl	r2, r0, #0
.L_skip_30:
    .hword 0xEA00, 0x0010   @ and.w	r0, r0, r0, lsr #32
    .hword 0xE290   @ b.n	0x80f25da
    lsl	r1, r0, #0
.L_skip_36:
    lsl	r5, r2, #19
    asr	r1, r2, #3
.L_skip_31:
    .hword 0xE0D5   @ b.n	0x80f226c
    asr	r2, r2, #32
    .hword 0xE5C7   @ b.n	0x80f1c54
    lsl	r3, r2, #0
    .hword 0xE5C7   @ b.n	0x80f1c58
    .hword 0xFFB0, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffb0eaff
.L_skip_32:
    lsl	r1, r0, #0
.L_skip_3:
    .hword 0xE250   @ b.n	0x80f2572
    .hword 0xFFE4, 0x5AFF   @ @	<UNDEFINED> instruction: 0xffe45aff
    .hword 0x0000
    .hword 0xE3E0   @ b.n	0x80f289a
    .hword 0xFFAB, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffabeaff
    lsr	r2, r0, #12
    .hword 0xE352   @ b.n	0x80f2786
    lsl	r2, r2, #0
    lsr	r0, r0, #8
    asr	r0, r2, #3
    .hword 0xE1B5   @ b.n	0x80f2454
    lsl	r0, r3, #6
    b	.L_skip_38
    asr	r1, r0, #15
    .hword 0xE1A0   @ b.n	0x80f2432
.L_skip_38:
    and	r1, r0
    .hword 0xE254   @ b.n	0x80f259e
    .hword 0xFFBC, 0x4AFF   @ @	<UNDEFINED> instruction: 0xffbc4aff
    .hword 0x0000
    .hword 0xE596   @ b.n	0x80f1c2a
    ldr	r0, [sp, #256]
    b	BiosMod
    str	r0, [sp, #712]
    .hword 0xE1C6   @ b.n	0x80f2492
    lsr	r0, r0, #32
    .hword 0xE1A0   @ b.n	0x80f244a
    ldr	r0, [sp, #256]
    .hword 0xE081   @ b.n	0x80f2210
    str	r0, [sp, #720]
    .hword 0xE0C6   @ b.n	0x80f229e
    add	r0, #2
    b	BiosRamReset
    lsl	r3, r4, #24
    .hword 0xE1B0   @ b.n	0x80f247a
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
    .hword 0xE24F   @ b.n	0x80f25cc
    .hword 0xFFA9, 0xEAFF   @ @	<UNDEFINED> instruction: 0xffa9eaff
    and	r2, r0
.L_skip_9:
    .hword 0xE254   @ b.n	0x80f25de
.L_skip_37:
    .hword 0xFFAC, 0x4AFF   @ @	<UNDEFINED> instruction: 0xffac4aff
    asr	r1, r2, #3
    .hword 0xE0D5   @ b.n	0x80f22e8
    lsl	r0, r3, #6
    b	.L_skip_40
    asr	r1, r0, #15
    .hword 0xE1A0   @ b.n	0x80f2486
.L_skip_40:
    lsl	r4, r0, #0
    .hword 0xE596   @ b.n	0x80f1c76
    ldr	r0, [sp, #256]
    .hword 0xE081   @ b.n	0x80f2250
    str	r0, [sp, #728]
.L_skip_11:
    .hword 0xE1C6   @ b.n	0x80f24de
    lsr	r0, r0, #32
    .hword 0xE1A0   @ b.n	0x80f2496
    ldr	r0, [sp, #256]
    .hword 0xE081   @ b.n	0x80f225c
    str	r0, [sp, #720]
    .hword 0xE1C6   @ b.n	0x80f24ea
    .hword 0x0000
.L_skip_10:
    .hword 0xE596   @ b.n	0x80f1c8e
    ldr	r0, [sp, #256]
    .hword 0xE081   @ b.n	0x80f2268
    str	r0, [sp, #712]
    .hword 0xE1C6   @ b.n	0x80f24f6
.L_skip_4:
    lsr	r0, r0, #32
    .hword 0xE1A0   @ b.n	0x80f24ae
    ldr	r0, [sp, #256]
    .hword 0xE081   @ b.n	0x80f2274
    str	r0, [sp, #736]
    .hword 0xE0C6   @ b.n	0x80f2302
    stmia	r0!, {r0}
    .hword 0xE25C   @ b.n	0x80f2632
    .hword 0xFFEC, 0xCAFF   @ @	<UNDEFINED> instruction: 0xffeccaff
    add	r0, pc, #336
.L_skip_13:
    .hword 0xE24F   @ b.n	0x80f2620
    .hword 0xFF94, 0xEAFF   @ @	<UNDEFINED> instruction: 0xff94eaff
    asr	r0, r2, #3
    b	CallFunctionBxR9
    lsl	r0, r3, #6
.L_skip_12:
    b	.L_skip_41
    asr	r1, r0, #15
    .hword 0xE1A0   @ b.n	0x80f24d2
.L_skip_41:
    and	r1, r0
    .hword 0xE254   @ b.n	0x80f263e
    .hword 0xFF94, 0x4AFF   @ @	<UNDEFINED> instruction: 0xff944aff
    .hword 0x0000
    .hword 0xE596   @ b.n	0x80f1cca
    ldr	r0, [sp, #256]
    .hword 0xE081   @ b.n	0x80f22a4
    str	r0, [sp, #712]
    .hword 0xE1C6   @ b.n	0x80f2532
    lsr	r0, r0, #32
    .hword 0xE1A0   @ b.n	0x80f24ea
    ldr	r0, [sp, #256]
    .hword 0xE081   @ b.n	0x80f22b0
    str	r0, [sp, #720]
    .hword 0xE0C6   @ b.n	0x80f233e
.L_skip_27:
    add	r0, #2
    .hword 0xE083   @ b.n	0x80f22bc
    lsl	r3, r4, #24
    .hword 0xE1B0   @ b.n	0x80f251a
    .hword 0xFFF4, 0x0AFF   @ @	<UNDEFINED> instruction: 0xfff40aff
    add	r6, #0
    .hword 0xE023   @ b.n	0x80f2208
    .hword 0xC000   @ stmia	r0!, {}
    .hword 0xE05C   @ b.n	0x80f227e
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
    .hword 0xE230   @ b.n	0x80f2654
    lsr	r6, r3, #32
    cmp	r5, #80
    lsr	r7, r1, #32
