.file "runMapMenu.S"
.thumb
RunMapMenu:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    movs	r0, #0
    str	r0, [sp, #0]
    ldr	r0, =MapCursor
    movs	r1, #40
    ldrsh	r7, [r0, r1]
    ldr	r3, =SysState
    ldr	r2, =0x000001F3
    add	r0, r3, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #6
    movs	r4, #250
    lsl	r4, r4, #1
    add	r1, r3, r4
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #2
    orr	r0, r2
    mov	r8, r3
    cmp	r0, #11
    bls	.L_skip
    bl	.L_F_080EE230
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
.L_case:
    bl	CreateMapMenuSprites
    ldr	r1, =MapScreen
    movs	r0, #0
    strh	r0, [r1, #34]
    strh	r0, [r1, #36]
    ldr	r2, =SysState
    ldr	r6, =0x000001F3
    add	r3, r2, r6
    movs	r0, #63
    ldrb	r7, [r3, #0]
    and	r0, r7
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	.L_F_080EE22E
    .ltorg
.L_case_2:
    ldr	r6, =MapMenu
    ldr	r0, =island_areas
    lsl	r2, r7, #4
    add	r1, r0, #0
    add	r1, #8
    add	r1, r2, r1
    ldr	r1, [r1, #0]
    movs	r4, #0
    mov	ip, r6
    movs	r5, #0
    mov	r3, ip
.L_loop:
    strh	r5, [r3, #16]
    add	r3, #28
    add	r4, #1
    cmp	r4, #6
    bls	.L_loop
    movs	r5, #0
    movs	r3, #0
    str	r3, [sp, #4]
    add	r0, r2, r0
    ldrh	r0, [r0, #12]
    str	r0, [sp, #8]
    movs	r4, #0
    cmp	r5, r0
    bcs	.L_skip_6
    ldr	r7, =SaveData
    mov	sl, r7
    ldr	r0, =0x0000FFFE
    mov	r9, r0
.L_loop_2:
    ldrh	r2, [r1, #0]
    lsl	r0, r2, #2
    add	r0, sl
    ldr	r3, =0x00004E9C
    add	r0, r0, r3
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #31
    cmp	r0, #0
    beq	.L_skip_5
    lsl	r0, r3, #30
    cmp	r0, #0
    blt	.L_skip_5
    ldr	r7, =MapScreen
    ldrh	r7, [r7, #34]
    cmp	r4, r7
    bcs	.L_skip_2
    ldr	r2, =0x0000FFFE
    add	r0, r2, #0
    mov	r3, ip
    ldrh	r3, [r3, #16]
    cmp	r3, r9
    beq	.L_skip_5
    ldr	r7, [sp, #4]
    add	r7, #1
    str	r7, [sp, #4]
    ldr	r2, =MapScreen
    ldrh	r2, [r2, #36]
    cmp	r7, r2
    bls	.L_skip_5
    mov	r3, ip
    strh	r0, [r3, #16]
    ldr	r7, =MapScreen
    ldrh	r0, [r7, #36]
    cmp	r0, #0
    bne	.L_skip_4
    add	r0, #1
    strh	r0, [r7, #36]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r5, #6
    bls	.L_skip_3
    ldr	r0, =0x0000FFFF
    ldr	r1, =UnkRam_03001918
    strh	r0, [r1, #0]
    ldr	r2, =MapScreen
    ldrh	r0, [r2, #36]
    cmp	r0, #6
    bne	.L_skip_6
    sub	r0, #1
    strh	r0, [r2, #36]
    b	.L_skip_6
    .ltorg
.L_skip_3:
    strh	r4, [r6, #16]
.L_skip_4:
    add	r6, #28
    add	r5, #1
.L_skip_5:
    add	r1, #2
    add	r4, #1
    ldr	r3, [sp, #8]
    cmp	r4, r3
    bcc	.L_loop_2
.L_skip_6:
    ldr	r4, =MapScreen
    strh	r5, [r4, #32]
    ldr	r2, =0x000001F3
    add	r2, r8
    movs	r0, #63
    ldrb	r6, [r2, #0]
    and	r0, r6
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #64
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    bl	.L_F_080EE22E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r6, =MapMenu
    lsl	r0, r7, #4
    ldr	r1, =island_areas
    add	r0, r0, r1
    mov	r8, r0
    movs	r4, #0
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_3:
    ldrh	r2, [r6, #16]
    mov	r1, r8
    ldr	r0, [r1, #8]
    lsl	r1, r2, #1
    add	r1, r1, r0
    ldrh	r5, [r1, #0]
    ldr	r0, =0x0000FFFE
    cmp	r2, r0
    beq	.L_skip_7
    add	r0, #1
    cmp	r2, r0
    beq	.L_skip_8
    add	r0, r4, #0
    add	r1, r7, #0
    bl	LoadMapMenuEntry
    ldr	r0, =SaveData
    lsl	r1, r5, #2
    add	r1, r1, r0
    ldr	r2, =0x00004E9C
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsr	r1, r1, #2
    add	r0, r4, #0
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    add	r0, r4, #0
    bl	LoadMapMenuTopEdge
    b	.L_skip_9
.L_skip_8:
    add	r0, r4, #0
    bl	LoadMapMenuBottomEdge
.L_skip_9:
    add	r0, r4, #0
    movs	r1, #0
.L_skip_10:
    bl	LoadMapCharacterIcon
    add	r6, #28
    add	r4, #1
.L_skip_11:
    ldr	r0, =MapScreen
    ldrh	r0, [r0, #32]
    cmp	r4, r0
    bcc	.L_loop_3
    movs	r0, #0
    ldr	r3, =MapScreen
    str	r0, [r3, #12]
    ldr	r1, =SysState
    ldr	r4, =0x000001F3
    add	r2, r1, r4
    movs	r0, #192
    ldrb	r6, [r2, #0]
    orr	r0, r6
    strb	r0, [r2, #0]
    movs	r7, #250
    lsl	r7, r7, #1
    add	r1, r1, r7
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_F_080EE22E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r4, =MapScreen
    ldr	r0, [r4, #12]
    movs	r1, #4
    bl	Mod
    add	r5, r0, #0
    cmp	r5, #0
    bne	.L_skip_13
    ldr	r0, [r4, #12]
    movs	r1, #4
    bl	Div
    ldrh	r3, [r4, #32]
    cmp	r0, r3
    bcc	.L_skip_12
    str	r5, [r4, #12]
    ldr	r1, =SysState
    ldr	r4, =0x000001F3
    add	r2, r1, r4
    movs	r0, #63
    ldrb	r6, [r2, #0]
    and	r0, r6
    strb	r0, [r2, #0]
    movs	r7, #250
    lsl	r7, r7, #1
    add	r2, r1, r7
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_skip_13
    .ltorg
.L_skip_12:
    bl	SlideInMapMenuEntry
.L_skip_13:
    ldr	r1, =MapScreen
    ldr	r0, [r1, #12]
    add	r0, #1
    str	r0, [r1, #12]
    b	.L_F_080EE230
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r2, =MapMenu
    ldr	r3, =MapScreen
    ldrh	r5, [r3, #32]
    sub	r0, r5, #1
    lsl	r1, r0, #3
    sub	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    movs	r4, #26
    ldrsh	r0, [r1, r4]
    cmp	r0, #0
    ble	.L_skip_14
    b	.L_F_080EE230
.L_skip_14:
    ldrh	r6, [r3, #36]
    lsl	r0, r6, #3
    sub	r0, r0, r6
    lsl	r0, r0, #2
    add	r0, r0, r2
    lsl	r1, r7, #4
    ldr	r2, =island_areas
    add	r1, r1, r2
    ldr	r1, [r1, #8]
    ldrh	r0, [r0, #16]
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r6, [r0, #0]
    movs	r4, #0
    cmp	r4, r5
    bcs	.L_skip_16
    add	r5, r3, #0
.L_loop_4:
    ldrh	r7, [r5, #36]
    cmp	r4, r7
    beq	.L_skip_15
    add	r0, r4, #0
    bl	TuckMapMenuEntry
.L_skip_15:
    add	r4, #1
    ldrh	r0, [r5, #32]
    cmp	r4, r0
    bcc	.L_loop_4
.L_skip_16:
    add	r0, r6, #0
    bl	LoadLocationPicture
    ldr	r0, =MapScreen
    add	r0, #44
    movs	r2, #1
    ldrb	r1, [r0, #0]
    orr	r1, r2
    strb	r1, [r0, #0]
    ldr	r3, =SysState
    ldr	r1, =0x000001F3
    add	r4, r3, r1
    movs	r0, #63
    ldrb	r6, [r4, #0]
    and	r0, r6
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r7, #250
    lsl	r7, r7, #1
    add	r1, r3, r7
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    b	.L_F_080EE22E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    movs	r5, #1
    ldr	r1, =MapScreen
    add	r4, r1, #0
    add	r4, #44
    add	r0, r5, #0
    ldrb	r6, [r4, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_18
    bl	SlideInLocationPicture
    cmp	r0, #1
    bne	.L_skip_17
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r4, #0]
    and	r0, r7
    strb	r0, [r4, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    movs	r5, #0
.L_skip_18:
    movs	r1, #0
    ldr	r2, =MapScreen
    ldrh	r0, [r2, #32]
    cmp	r1, r0
    bcs	.L_skip_20
    ldrh	r4, [r2, #36]
    ldr	r2, =MapMenu
    add	r3, r0, #0
.L_loop_5:
    cmp	r1, r4
    beq	.L_skip_19
    movs	r6, #26
    ldrsh	r0, [r2, r6]
    cmp	r0, #0
    ble	.L_skip_19
    movs	r5, #0
.L_skip_19:
    add	r2, #28
    add	r1, #1
    cmp	r1, r3
    bcc	.L_loop_5
.L_skip_20:
    cmp	r5, #1
    beq	.L_skip_21
    b	.L_F_080EE230
.L_skip_21:
    ldr	r1, =MapScreen
    add	r1, #44
    movs	r0, #3
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
    ldr	r2, =SysState
    ldr	r0, =0x000001F3
    add	r3, r2, r0
    movs	r0, #63
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r2, r2, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #1
    b	.L_skip_43
    .ltorg
.L_case_7:
    ldr	r4, =MapScreen
    ldrh	r5, [r4, #36]
    lsl	r0, r5, #3
    sub	r0, r0, r5
    lsl	r0, r0, #2
    ldr	r1, =MapMenu
    add	r0, r0, r1
    lsl	r1, r7, #4
    ldr	r2, =island_areas
    add	r1, r1, r2
    ldrh	r2, [r0, #16]
    ldr	r1, [r1, #8]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    ldr	r6, =0xFFFF0002
    add	r2, r2, r6
    cmp	r2, #1
    bhi	.L_skip_22
    ldr	r2, =0x000001F3
    add	r2, r8
    movs	r0, #63
    ldrb	r7, [r2, #0]
    and	r0, r7
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r2, r8
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    b	.L_skip_28
    .ltorg
.L_skip_22:
    movs	r0, #163
    lsl	r0, r0, #1
    add	r0, r8
    ldrh	r1, [r0, #0]
    movs	r2, #1
    and	r2, r1
    cmp	r2, #0
    beq	.L_skip_23
    movs	r0, #0
    str	r0, [r4, #12]
    movs	r2, #249
    lsl	r2, r2, #1
    add	r2, r8
    ldr	r0, =0xFFFFC03F
    ldrh	r4, [r2, #0]
    and	r0, r4
    movs	r6, #128
    lsl	r6, r6, #1
    add	r1, r6, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =SaveData
    ldr	r7, =SaveData_room
    add	r1, r1, r7
    ldr	r2, =0x00000FFF
    add	r0, r2, #0
    and	r3, r0
    ldr	r0, =~SaveData_room_MASK
    ldrh	r4, [r1, #0]
    and	r0, r4
    orr	r0, r3
    strh	r0, [r1, #0]
    movs	r6, #1
    str	r6, [sp, #0]
    movs	r0, #1
    bl	PlaySfx
    b	.L_skip_29
    .ltorg
.L_skip_23:
    movs	r3, #2
    add	r0, r3, #0
    and	r0, r1
    add	r6, r4, #0
    add	r6, #44
    cmp	r0, #0
    bne	.L_skip_24
    add	r0, r3, #0
    ldrb	r7, [r6, #0]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_25
.L_skip_24:
    str	r2, [r4, #12]
    movs	r2, #249
    lsl	r2, r2, #1
    add	r2, r8
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r4, #160
    lsl	r4, r4, #1
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r7, #1
    str	r7, [sp, #0]
    add	r0, r3, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_29
    movs	r0, #2
    bl	PlaySfx
    b	.L_skip_29
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_25:
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_26
    ldrh	r0, [r4, #32]
    sub	r0, #1
    cmp	r5, r0
    bge	.L_skip_26
    add	r0, r5, #0
    bl	TuckMapMenuEntry
    ldrh	r0, [r4, #36]
    add	r0, #1
    strh	r0, [r4, #36]
    ldrh	r0, [r4, #36]
    bl	SlideInMapMenuEntry
    movs	r0, #0
    bl	PlaySfx
    ldr	r1, =0x000001F3
    add	r1, r8
    movs	r0, #192
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r2, r8
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    b	.L_skip_27
    .ltorg
.L_skip_26:
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_29
    ldr	r4, =MapScreen
    ldrh	r0, [r4, #36]
    cmp	r0, #0
    beq	.L_skip_29
    bl	TuckMapMenuEntry
    ldrh	r0, [r4, #36]
    sub	r0, #1
    strh	r0, [r4, #36]
    ldrh	r0, [r4, #36]
    bl	SlideInMapMenuEntry
    movs	r0, #0
    bl	PlaySfx
    ldr	r1, =0x000001F3
    add	r1, r8
    movs	r0, #192
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r2, r8
    movs	r0, #64
    neg	r0, r0
    ldrb	r6, [r2, #0]
    and	r0, r6
.L_skip_27:
    movs	r1, #1
.L_skip_28:
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_29:
    ldr	r0, =MapScreen
    add	r4, r0, #0
    add	r4, #44
    movs	r0, #1
    ldrb	r7, [r4, #0]
    and	r0, r7
    cmp	r0, #0
    bne	.L_skip_30
    b	.L_F_080EE230
.L_skip_30:
    bl	SlideInLocationPicture
    cmp	r0, #1
    beq	.L_skip_31
    b	.L_F_080EE230
.L_skip_31:
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    b	.L_F_080EE230
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r4, =MapScreen
    ldrh	r2, [r4, #36]
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #2
    ldr	r1, =MapMenu
    add	r0, r0, r1
    lsl	r1, r7, #4
    ldr	r2, =island_areas
    add	r1, r1, r2
    ldrh	r2, [r0, #16]
    ldr	r1, [r1, #8]
    lsl	r0, r2, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r3, =0xFFFF0002
    add	r2, r2, r3
    cmp	r2, #1
    bls	.L_skip_32
    bl	LoadLocationPicture
    add	r1, r4, #0
    add	r1, #44
    movs	r0, #1
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
.L_skip_32:
    ldr	r3, =SysState
    ldr	r6, =0x000001F3
    add	r1, r3, r6
    movs	r0, #63
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r3, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    mov	r8, r3
.L_case_9:
    movs	r5, #1
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, r8
    movs	r2, #2
    add	r0, r2, #0
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_34
    ldr	r4, =MapScreen
    add	r4, #44
    add	r0, r2, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_33
    movs	r0, #2
    bl	PlaySfx
.L_skip_33:
    movs	r0, #2
    ldrb	r3, [r4, #0]
    orr	r0, r3
    strb	r0, [r4, #0]
.L_skip_34:
    movs	r2, #0
    ldr	r4, =MapScreen
    ldrh	r3, [r4, #32]
    cmp	r2, r3
    bcs	.L_skip_36
    ldr	r1, =MapMenu
    ldrh	r6, [r4, #36]
    lsl	r0, r6, #3
    add	r7, r6, #0
    sub	r0, r0, r7
    lsl	r0, r0, #2
    add	r0, r0, r1
    movs	r4, #26
    ldrsh	r1, [r0, r4]
    add	r0, r3, #0
.L_loop_6:
    cmp	r1, #0
    ble	.L_skip_35
    movs	r5, #0
.L_skip_35:
    add	r2, #1
    cmp	r2, r0
    bcc	.L_loop_6
.L_skip_36:
    ldr	r4, =MapScreen
    add	r4, #44
    movs	r0, #1
    ldrb	r6, [r4, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_38
    bl	SlideInLocationPicture
    cmp	r0, #1
    bne	.L_skip_37
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r4, #0]
    and	r0, r7
    strb	r0, [r4, #0]
    b	.L_skip_38
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_37:
    movs	r5, #0
.L_skip_38:
    cmp	r5, #1
    beq	.L_skip_39
    b	.L_F_080EE230
.L_skip_39:
    ldr	r2, =SysState
    ldr	r0, =0x000001F3
    add	r3, r2, r0
    movs	r0, #63
    ldrb	r1, [r3, #0]
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r3, #250
    lsl	r3, r3, #1
    add	r2, r2, r3
    movs	r0, #64
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    movs	r1, #1
    b	.L_skip_43
    .ltorg
.L_case_10:
    ldr	r2, =MapScreen
    add	r4, r2, #0
    add	r4, #44
    movs	r0, #1
    ldrb	r6, [r4, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_40
    bl	SlideInLocationPicture
    b	.L_skip_54
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_40:
    ldr	r0, =MapMenu
    ldrh	r3, [r2, #36]
    lsl	r1, r3, #3
    sub	r1, r1, r3
    lsl	r1, r1, #2
    add	r1, r1, r0
    movs	r4, #26
    ldrsh	r0, [r1, r4]
    cmp	r0, #0
    ble	.L_skip_41
    b	.L_F_080EE230
.L_skip_41:
    movs	r4, #0
    ldrh	r6, [r2, #32]
    cmp	r4, r6
    bcs	.L_skip_42
    add	r5, r2, #0
.L_loop_7:
    add	r0, r4, #0
    bl	SlideOutMapMenuEntry
    add	r4, #1
    ldrh	r7, [r5, #32]
    cmp	r4, r7
    bcc	.L_loop_7
.L_skip_42:
    ldr	r1, =MapScreen
    add	r1, #44
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r2, =SysState
    ldr	r4, =0x000001F3
    add	r3, r2, r4
    movs	r0, #63
    ldrb	r6, [r3, #0]
    and	r0, r6
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r7, #250
    lsl	r7, r7, #1
    add	r2, r2, r7
    movs	r0, #64
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
.L_skip_43:
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_F_080EE230
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop_8:
    ldr	r0, =0x0000FFFE
    mov	r2, ip
    strh	r0, [r2, #16]
    b	.L_skip_46
    .ltorg
.L_case_11:
    ldr	r2, =MapMenu
    ldr	r1, =MapScreen
    ldrh	r3, [r1, #36]
    lsl	r0, r3, #3
    sub	r0, r0, r3
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldrh	r3, [r0, #16]
    movs	r4, #26
    ldrsh	r0, [r0, r4]
    mov	ip, r2
    cmp	r0, #0
    ble	.L_skip_44
    b	.L_skip_53
.L_skip_44:
    ldr	r1, =0x0000FFFE
    cmp	r3, r1
    bne	.L_skip_49
    ldr	r0, =island_areas
    lsl	r1, r7, #4
    add	r0, #8
    add	r1, r1, r0
    ldr	r3, [r1, #0]
    movs	r5, #5
    ldrh	r2, [r2, #44]
    sub	r2, #1
    mov	r1, ip
    add	r1, #168
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #16]
    cmp	r2, #0
    blt	.L_skip_46
    ldr	r6, =SaveData
    lsl	r0, r2, #1
    add	r1, r0, r3
    mov	r4, ip
    add	r4, #140
.L_loop_9:
    ldrh	r7, [r1, #0]
    lsl	r0, r7, #2
    add	r0, r0, r6
    ldr	r3, =0x00004E9C
    add	r0, r0, r3
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #31
    cmp	r0, #0
    beq	.L_skip_45
    lsl	r0, r3, #30
    cmp	r0, #0
    blt	.L_skip_45
    cmp	r5, #0
    blt	.L_loop_8
    strh	r2, [r4, #16]
    sub	r4, #28
    sub	r5, #1
.L_skip_45:
    sub	r1, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_9
.L_skip_46:
    mov	r4, ip
    ldrh	r1, [r4, #16]
    ldr	r0, =0x0000FFFE
    cmp	r1, r0
    beq	.L_skip_47
    ldr	r6, =MapScreen
    strh	r1, [r6, #34]
    b	.L_skip_48
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_47:
    mov	r7, ip
    ldrh	r0, [r7, #44]
    ldr	r1, =MapScreen
    strh	r0, [r1, #34]
.L_skip_48:
    movs	r0, #5
    ldr	r2, =MapScreen
    strh	r0, [r2, #36]
    movs	r0, #7
    strh	r0, [r2, #32]
    b	.L_skip_52
    .ltorg
.L_loop_10:
    mov	r1, ip
    add	r1, #184
    ldr	r0, =0x0000FFFF
    strh	r0, [r1, #0]
    b	.L_skip_51
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_49:
    ldr	r3, =island_areas
    lsl	r2, r7, #4
    add	r0, r3, #0
    add	r0, #8
    add	r0, r2, r0
    ldr	r5, [r0, #0]
    movs	r6, #1
    mov	r4, ip
    strh	r1, [r4, #16]
    ldr	r7, =MapScreen
    ldrh	r1, [r7, #36]
    sub	r1, #1
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, ip
    add	r2, r2, r3
    ldrh	r2, [r2, #12]
    ldrh	r4, [r0, #16]
    add	r4, #1
    cmp	r4, r2
    bge	.L_skip_51
    ldr	r7, =SaveData
    lsl	r0, r4, #1
    add	r5, r0, r5
    mov	r1, ip
    add	r1, #28
.L_loop_11:
    ldrh	r3, [r5, #0]
    lsl	r0, r3, #2
    add	r0, r0, r7
    ldr	r3, =0x00004E9C
    add	r0, r0, r3
    ldrb	r3, [r0, #0]
    lsl	r0, r3, #31
    cmp	r0, #0
    beq	.L_skip_50
    lsl	r0, r3, #30
    cmp	r0, #0
    blt	.L_skip_50
    cmp	r6, #6
    bgt	.L_loop_10
    strh	r4, [r1, #16]
    add	r1, #28
    add	r6, #1
.L_skip_50:
    add	r5, #2
    add	r4, #1
    cmp	r4, r2
    blt	.L_loop_11
.L_skip_51:
    mov	r4, ip
    ldrh	r0, [r4, #44]
    ldr	r7, =MapScreen
    strh	r0, [r7, #34]
    movs	r0, #1
    strh	r0, [r7, #36]
    strh	r6, [r7, #32]
.L_skip_52:
    ldr	r1, =0x000001F3
    add	r1, r8
    movs	r0, #192
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r2, r8
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_53:
    ldr	r4, =MapScreen
    add	r4, #44
    movs	r0, #1
    ldrb	r6, [r4, #0]
    and	r0, r6
    cmp	r0, #0
    beq	.L_F_080EE230
    bl	SlideOutLocationPicture
.L_skip_54:
    cmp	r0, #1
    bne	.L_F_080EE230
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r4, #0]
    and	r0, r7
    strb	r0, [r4, #0]
    b	.L_F_080EE230
    .ltorg
.L_case_12:
    ldr	r0, =MapScreen
    add	r4, r0, #0
    add	r4, #44
    ldrb	r1, [r4, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_55
    bl	SlideOutLocationPicture
    cmp	r0, #1
    bne	.L_F_080EE230
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    ldr	r2, =SysState
    ldr	r4, =0x000001F3
    add	r3, r2, r4
    movs	r0, #63
    ldrb	r6, [r3, #0]
    and	r0, r6
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r3, #0]
    movs	r7, #250
    lsl	r7, r7, #1
    add	r1, r2, r7
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	.L_F_080EE22E
    .ltorg
.L_skip_55:
    movs	r0, #2
    neg	r0, r0
    and	r0, r1
    strb	r0, [r4, #0]
    ldr	r2, =0x000001F3
    add	r2, r8
    movs	r0, #63
    ldrb	r3, [r2, #0]
    and	r0, r3
    movs	r1, #128
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r1, #250
    lsl	r1, r1, #1
    add	r1, r8
    movs	r0, #64
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
.L_F_080EE22E:
    strb	r0, [r1, #0]
.L_F_080EE230:
    bl	RunMapAreaName
    bl	MoveMapMenu
    bl	PlaceMapCharacterIcons
    ldr	r0, [sp, #0]
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
