.file "_F_080BFB2C.S"
.thumb
F_080BFB2C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #0
    mov	sl, r0
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r5, r1, r2
    movs	r4, #2
    add	r0, r4, #0
    ldrh	r3, [r5, #0]
    and	r0, r3
    mov	r9, r1
    ldr	r6, =CardListScreen
    cmp	r0, #0
    beq	.L_skip
    ldr	r7, =0x0000180D
    add	r3, r6, r7
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r2, =0x0000180E
    add	r1, r6, r2
    ldr	r0, =0xFFFFFE03
    ldrh	r7, [r1, #0]
    and	r0, r7
    strh	r0, [r1, #0]
    ldr	r0, =CardListScreen_unk_180C_0
    add	r2, r6, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC07FF
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #2
    ldrb	r1, [r3, #0]
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r5, [r5, #0]
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x0000180D
    add	r3, r6, r2
    movs	r0, #5
    neg	r0, r0
    ldrb	r7, [r3, #0]
    and	r0, r7
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, =0x0000180E
    add	r1, r6, r0
    ldr	r0, =0xFFFFFE03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r7, =CardListScreen_unk_180C_0
    add	r2, r6, r7
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFC07FF
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #4
    ldrb	r1, [r3, #0]
    orr	r0, r1
    strb	r0, [r3, #0]
.L_skip_2:
    ldr	r2, =0x0000180D
    add	r5, r6, r2
    add	r0, r4, #0
    ldrb	r3, [r5, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, r9
    add	r0, r4, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r7, =CardListScreen_unk_180C_0
    add	r4, r6, r7
    ldr	r3, [r4, #0]
    lsl	r2, r3, #14
    lsr	r1, r2, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #11
    ldr	r7, =0xFFFC07FF
    add	r0, r7, #0
    and	r0, r3
    orr	r0, r1
    str	r0, [r4, #0]
    lsr	r2, r2, #25
    cmp	r2, #16
    bls	.L_skip_3
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r5, #0]
    ldr	r2, =0x0000180E
    add	r1, r6, r2
    ldr	r0, =0xFFFFFE03
    ldrh	r3, [r1, #0]
    and	r0, r3
    strh	r0, [r1, #0]
    ldr	r0, [r4, #0]
    and	r0, r7
    str	r0, [r4, #0]
    bl	F_080B4ED4
    ldr	r2, =UnkRam_02019DA8
    movs	r0, #15
    ldrb	r4, [r2, #3]
    and	r0, r4
    movs	r1, #128
.L_loop:
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r7, [r2, #4]
    and	r0, r7
    strb	r0, [r2, #4]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000180D
    add	r0, r0, r6
    mov	r8, r0
    ldrb	r1, [r0, #0]
    mov	ip, r1
    movs	r0, #4
    mov	r2, ip
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, r9
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r3, =0x0000180E
    add	r5, r6, r3
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r0, r2, #25
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r7, =0xFFFFFE03
    add	r4, r7, #0
    and	r4, r3
    orr	r4, r0
    strh	r4, [r5, #0]
    lsr	r2, r2, #25
    cmp	r2, #16
    bls	.L_skip_5
    movs	r0, #5
    neg	r0, r0
    mov	r1, ip
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    mov	r2, r8
    strb	r0, [r2, #0]
    and	r4, r7
    strh	r4, [r5, #0]
    ldr	r3, =CardListScreen_unk_180C_0
    add	r2, r6, r3
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =UnkRam_02019DA8
    movs	r0, #15
    ldrb	r4, [r2, #3]
    and	r0, r4
    movs	r1, #112
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, =CardListScreen_unk_18DE_0
    add	r0, r6, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bls	.L_skip_6
    b	.L_skip_4
.L_skip_6:
    ldr	r2, =CardListScreen_unk_1804_0
    add	r7, r6, r2
    movs	r0, #1
    ldrb	r3, [r7, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldr	r1, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r1, r1, r4
    movs	r6, #32
    add	r0, r6, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =CardListData
    ldr	r1, =CardListHalf_unk_70C0_0
    add	r5, r0, r1
    ldr	r4, [r5, #0]
    lsl	r0, r4, #12
    lsr	r0, r0, #24
    add	r0, #2
    movs	r1, #3
    bl	__modsi3
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r4
    orr	r0, r1
    str	r0, [r5, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    bl	F_080C13CC
    movs	r0, #2
    bl	F_080B8B58
    add	r0, r6, #0
    ldrb	r7, [r7, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_9
    bl	F_080AE6A0
    .hword 0xE00E   @ b.n	0x80bfd8c
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    .hword 0xF7F3
    .ifdef REGION_JP
    .hword 0xFA22, 0x2000
    .else
    .hword 0xF9E2, 0x2000   @ vld1.8	{d18[0]}, [r2], r0
    .endif
    bl	F_080C1508
    bl	F_080BFA24
    movs	r2, #1
    mov	sl, r2
.L_skip_8:
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #16
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r4, =CardListData
    ldr	r7, =CardListHalf_unk_70C0_0
    add	r5, r4, r7
    ldr	r4, [r5, #0]
    lsl	r0, r4, #12
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #3
    bl	__modsi3
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r4
    orr	r0, r1
    str	r0, [r5, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    bl	F_080C13CC
    movs	r0, #3
    bl	F_080B8B58
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1804_0
    add	r1, r1, r0
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    bl	F_080AE6A0
    b	.L_skip_13
    .ltorg
.L_skip_12:
    bl	F_080B3150
.L_skip_13:
    movs	r0, #0
    bl	F_080C1508
    bl	F_080BFA24
    movs	r1, #1
    mov	sl, r1
.L_skip_11:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r5, =CardListScreen
    ldr	r0, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r4, r0, #13
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmn	r1, r0
    beq	.L_skip_14
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_15
    lsr	r2, r4, #28
    lsl	r2, r2, #2
    add	r2, r2, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r1, r1, #24
    sub	r1, #1
    add	r2, r2, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_080C195C
    b	.L_skip_16
    .ltorg
.L_skip_15:
    lsr	r3, r4, #28
    lsl	r3, r3, #2
    add	r3, r3, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r0, #1
    add	r3, r3, r2
    lsl	r0, r0, #20
    lsr	r0, r0, #14
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    bl	F_080B3230
.L_skip_16:
    movs	r0, #2
    bl	F_080B8B58
    movs	r7, #1
    mov	sl, r7
.L_skip_14:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r5, =CardListScreen
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r4, r0, #13
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r6, =0x00001804
    add	r0, r0, r6
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #20
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    add	r1, r1, r0
    ldr	r7, =CardListHalf_unk_70C0_0
    add	r0, r2, r7
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    movs	r7, #150
    lsl	r7, r7, #5
    add	r2, r2, r7
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_17
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_18
    lsr	r2, r4, #28
    lsl	r2, r2, #2
    add	r2, r2, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r1, r1, #24
    add	r1, #1
    add	r2, r2, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_080C195C
    b	.L_skip_19
    .ltorg
.L_skip_18:
    lsr	r3, r4, #28
    lsl	r3, r3, #2
    add	r3, r3, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r3, r3, r6
    add	r0, #1
    ldr	r1, =0x00000FFF
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    bl	F_080B3314
.L_skip_19:
    movs	r0, #3
    bl	F_080B8B58
    movs	r4, #1
    mov	sl, r4
.L_skip_17:
    mov	r7, sl
    cmp	r7, #0
    beq	.L_skip_20
    ldr	r3, =CardListScreen
    ldr	r6, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r6, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r3
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r2, [r0, #0]
    lsl	r2, r2, #14
    lsr	r2, r2, #20
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r3
    ldr	r3, =0x00001806
    add	r1, r1, r3
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    add	r2, r2, r0
    lsl	r2, r2, #1
    ldr	r5, =0x000070C0
    add	r4, r6, #0
    add	r3, r4, r5
    ldr	r0, [r3, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r0, r1, #4
    sub	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    ldr	r7, =0x000012E8
    add	r0, r4, r7
    add	r0, r0, r2
    ldr	r1, =0x00000FFF
    ldrh	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =~CardListHalf_unk_70C0_0_MASK
    ldrh	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    add	r5, r6, r5
    ldrh	r3, [r5, #0]
    lsl	r4, r3, #20
    lsr	r4, r4, #18
    add	r4, r4, r6
    add	r0, r4, #0
    bl	F_080AF904
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #20
    lsr	r0, r0, #20
    bl	F_080C1654
    add	r0, r4, #0
    bl	CardDisplayRenderer
    movs	r0, #0
    bl	PlaySfx
.L_skip_20:
    ldr	r2, =SysState
    movs	r4, #164
    lsl	r4, r4, #1
    add	r0, r2, r4
    ldrh	r1, [r0, #0]
    movs	r0, #8
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_21
    ldr	r2, =UnkRam_02019DA8
    movs	r0, #15
    ldrb	r7, [r2, #3]
    and	r0, r7
    movs	r1, #48
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #4]
    and	r0, r1
    strb	r0, [r2, #4]
    ldr	r0, =0xFFFFF00F
    ldrh	r3, [r2, #4]
    and	r0, r3
    strh	r0, [r2, #4]
    movs	r0, #4
    bl	F_080B8B58
.L_loop_2:
    movs	r0, #1
    bl	PlaySfx
    b	.L_skip_4
    .ltorg
.L_skip_21:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r2, =UnkRam_02019DA8
    movs	r0, #15
    ldrb	r4, [r2, #3]
    and	r0, r4
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r2, #3]
    movs	r0, #16
    neg	r0, r0
    ldrb	r7, [r2, #4]
    and	r0, r7
    strb	r0, [r2, #4]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_22:
    movs	r0, #165
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r3, #2
    add	r0, r3, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =CardListScreen
    ldr	r1, =0x0000180D
    add	r4, r2, r1
    ldrb	r1, [r4, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #5
    neg	r0, r0
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r4, #0]
    ldr	r3, =0x0000180E
    add	r1, r2, r3
    ldr	r0, =0xFFFFFE03
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r7, =CardListScreen_unk_180C_0
    add	r2, r2, r7
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
