.file "_F_080E4C20.S"
.thumb
F_080E4C20:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #116
    str	r0, [sp, #8]
    ldr	r5, [sp, #148]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    str	r2, [sp, #12]
    lsl	r3, r3, #24
    lsr	r2, r3, #24
    ldr	r0, [r0, #4]
    ldrb	r0, [r0, #0]
    str	r0, [sp, #20]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    str	r0, [sp, #24]
    lsr	r1, r1, #16
    str	r1, [sp, #28]
    movs	r0, #128
    ldr	r1, [sp, #8]
    ldrb	r1, [r1, #18]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    neg	r0, r0
    asr	r1, r0, #31
    movs	r0, #128
    lsl	r0, r0, #6
    and	r1, r0
    ldr	r3, [sp, #8]
    ldrb	r3, [r3, #19]
    lsl	r0, r3, #29
    lsr	r0, r0, #30
    lsl	r4, r0, #10
    movs	r0, #4
    ldr	r3, [sp, #12]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #128
    lsl	r0, r0, #5
    orr	r0, r4
    orr	r0, r1
    b	.L_skip_2
.L_skip:
    add	r0, r1, #0
    orr	r0, r4
.L_skip_2:
    str	r0, [sp, #32]
    lsl	r2, r2, #10
    ldr	r4, [sp, #8]
    ldrb	r4, [r4, #18]
    lsl	r1, r4, #28
    lsl	r0, r2, #16
    orr	r0, r1
    lsr	r0, r0, #16
    str	r0, [sp, #36]
    ldr	r0, =SysState
    movs	r1, #222
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r3, =0x00000401
    add	r4, r0, r3
    ldrb	r1, [r4, #0]
    str	r1, [sp, #40]
    lsr	r0, r5, #16
    str	r0, [sp, #44]
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    str	r0, [sp, #48]
    str	r2, [sp, #104]
    cmp	r1, #32
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r2, [sp, #44]
    cmp	r2, #0
    bne	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    add	r0, r1, #1
    strb	r0, [r4, #0]
    ldr	r0, [sp, #40]
    ldr	r1, [sp, #44]
    ldr	r2, [sp, #48]
    bl	SetOamAffineRotScale
    movs	r1, #0
    ldr	r3, [sp, #44]
    cmp	r3, #255
    bhi	.L_skip_6
    movs	r1, #1
.L_skip_6:
    movs	r2, #0
    movs	r0, #31
    ldr	r4, [sp, #48]
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_7
    movs	r2, #1
.L_skip_7:
    orr	r1, r2
    movs	r0, #128
    lsl	r0, r0, #1
    cmp	r1, #0
    beq	.L_skip_8
    movs	r0, #192
    lsl	r0, r0, #2
.L_skip_8:
    str	r0, [sp, #52]
    movs	r0, #64
    ldr	r1, [sp, #8]
    ldrb	r1, [r1, #18]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r2, [sp, #8]
    ldr	r0, [r2, #0]
    ldr	r1, [r0, #12]
    add	r0, r0, r1
    add	r0, #4
    str	r0, [sp, #56]
    ldrh	r3, [r2, #16]
    str	r3, [sp, #60]
    movs	r4, #0
    str	r4, [sp, #64]
    ldr	r0, [r2, #4]
    add	r0, #4
    mov	r8, r0
    movs	r0, #0
    str	r0, [sp, #16]
    ldr	r1, [sp, #20]
    cmp	r0, r1
    blt	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    mov	r2, sp
    str	r2, [sp, #80]
.L_loop_2:
    movs	r0, #240
    mov	r3, r8
    ldrh	r3, [r3, #6]
    and	r0, r3
    cmp	r0, #96
    beq	.L_skip_13
    cmp	r0, #96
    bgt	.L_skip_14
    cmp	r0, #32
    beq	.L_skip_15
    cmp	r0, #32
    bgt	.L_skip_16
    cmp	r0, #0
    beq	.L_skip_17
    cmp	r0, #16
    beq	.L_skip_18
    b	.L_skip_19
    .ltorg
.L_skip_16:
    cmp	r0, #64
    beq	.L_skip_20
    cmp	r0, #80
    beq	.L_skip_21
    b	.L_skip_19
.L_skip_14:
    cmp	r0, #160
    beq	.L_skip_22
    cmp	r0, #160
    bgt	.L_skip_23
    cmp	r0, #128
    beq	.L_skip_24
    cmp	r0, #144
    beq	.L_skip_25
    b	.L_skip_19
.L_skip_23:
    cmp	r0, #208
    beq	.L_skip_26
    cmp	r0, #208
    bgt	.L_skip_27
    cmp	r0, #192
    beq	.L_skip_28
    b	.L_skip_19
.L_skip_27:
    cmp	r0, #224
    beq	.L_skip_29
    b	.L_skip_19
.L_skip_17:
    movs	r4, #1
    b	.L_skip_30
.L_skip_20:
    movs	r1, #2
    b	.L_skip_31
.L_skip_24:
    movs	r3, #4
    b	.L_skip_32
.L_skip_28:
    movs	r0, #8
    str	r0, [sp, #72]
    movs	r1, #8
    str	r1, [sp, #76]
    b	.L_skip_33
.L_skip_18:
    movs	r2, #2
    str	r2, [sp, #72]
    movs	r3, #1
    str	r3, [sp, #76]
    b	.L_skip_33
.L_skip_21:
    movs	r4, #4
.L_skip_30:
    str	r4, [sp, #72]
    movs	r0, #1
    str	r0, [sp, #76]
    b	.L_skip_33
.L_skip_25:
    movs	r1, #4
.L_skip_31:
    str	r1, [sp, #72]
    movs	r2, #2
    str	r2, [sp, #76]
    b	.L_skip_33
.L_skip_26:
    movs	r3, #8
.L_skip_32:
    str	r3, [sp, #72]
    movs	r4, #4
    str	r4, [sp, #76]
    b	.L_skip_33
.L_skip_15:
    movs	r0, #1
    str	r0, [sp, #72]
    movs	r1, #2
    str	r1, [sp, #76]
    b	.L_skip_33
.L_skip_13:
    movs	r2, #1
    str	r2, [sp, #72]
    movs	r3, #4
    str	r3, [sp, #76]
    b	.L_skip_33
.L_skip_22:
    movs	r4, #2
    str	r4, [sp, #72]
    movs	r0, #4
    str	r0, [sp, #76]
    b	.L_skip_33
.L_skip_29:
    movs	r1, #4
    str	r1, [sp, #72]
    movs	r2, #8
    str	r2, [sp, #76]
    b	.L_skip_33
.L_skip_19:
    ldr	r0, =str_system_s_opdobj_c
    ldr	r1, =0x000001EB
    ldr	r2, =str_0
    movs	r3, #1
    bl	AgbAssert
.L_skip_33:
    movs	r0, #128
    ldr	r3, [sp, #8]
    ldrb	r3, [r3, #18]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_34
    ldr	r4, [sp, #72]
    lsl	r0, r4, #25
    lsr	r0, r0, #24
    str	r0, [sp, #72]
.L_skip_34:
    ldr	r1, [sp, #72]
    ldr	r2, [sp, #76]
    add	r0, r1, #0
    mul	r0, r2
    str	r0, [sp, #68]
    ldr	r3, [sp, #64]
    add	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #64]
    ldr	r4, [sp, #8]
    ldrb	r1, [r4, #19]
    movs	r0, #32
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_35
    movs	r2, #240
    lsl	r2, r2, #4
    add	r0, r2, #0
    mov	r3, r8
    ldrh	r3, [r3, #6]
    and	r0, r3
    lsl	r0, r0, #4
    ldr	r4, [sp, #104]
    orr	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #36]
.L_skip_35:
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_36
    ldr	r1, [sp, #60]
    lsl	r0, r1, #5
    ldr	r2, =OBJ_VRAM
    add	r0, r0, r2
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r1, r3, #5
    ldr	r4, [sp, #56]
    add	r1, r4, r1
    ldr	r3, [sp, #68]
    lsl	r2, r3, #5
    bl	LoadDataInWordChuncks
    ldr	r4, [sp, #72]
    lsl	r4, r4, #2
    str	r4, [sp, #112]
    ldr	r0, [sp, #76]
    lsl	r0, r0, #2
    mov	sl, r0
    ldr	r1, [sp, #36]
    mov	r9, r1
    mov	r2, r9
    ldr	r3, [sp, #60]
    orr	r2, r3
    mov	r9, r2
    ldr	r4, [sp, #16]
    add	r4, #1
    str	r4, [sp, #100]
    mov	r0, r8
    add	r0, #8
    str	r0, [sp, #108]
    b	.L_skip_37
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_36:
    mov	r1, r8
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #5
    ldr	r2, [sp, #56]
    add	r7, r2, r0
    ldr	r3, [sp, #60]
    lsl	r0, r3, #5
    ldr	r4, =OBJ_VRAM
    add	r6, r0, r4
    ldr	r0, [sp, #72]
    lsl	r0, r0, #2
    str	r0, [sp, #112]
    ldr	r1, [sp, #76]
    lsl	r1, r1, #2
    mov	sl, r1
    ldr	r2, [sp, #36]
    mov	r9, r2
    mov	r4, r9
    orr	r4, r3
    mov	r9, r4
    ldr	r0, [sp, #16]
    add	r0, #1
    str	r0, [sp, #100]
    mov	r1, r8
    add	r1, #8
    str	r1, [sp, #108]
    ldr	r2, [sp, #76]
    cmp	r2, #0
    ble	.L_skip_37
    ldr	r3, [sp, #72]
    lsl	r4, r3, #5
    add	r5, r2, #0
.L_loop:
    add	r0, r6, #0
    add	r1, r7, #0
    add	r2, r4, #0
    bl	LoadDataInWordChuncks
    add	r7, r7, r4
    movs	r0, #128
    lsl	r0, r0, #3
    add	r6, r6, r0
    sub	r5, #1
    cmp	r5, #0
    bne	.L_loop
.L_skip_37:
    mov	r1, r8
    movs	r2, #2
    ldrsh	r0, [r1, r2]
    ldr	r3, [sp, #112]
    add	r0, r0, r3
    lsl	r0, r0, #8
    ldr	r1, [sp, #44]
    bl	Div
    add	r5, r0, #0
    mov	r4, r8
    movs	r1, #4
    ldrsh	r0, [r4, r1]
    add	r0, sl
    lsl	r0, r0, #8
    ldr	r1, [sp, #44]
    bl	Div
    add	r4, r0, #0
    ldr	r2, [sp, #48]
    cmp	r2, #0
    bne	.L_skip_38
    add	r3, r5, #0
    add	r1, r4, #0
    b	.L_skip_39
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_38:
    ldr	r0, [sp, #48]
    add	r0, #32
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r3, =sine_table
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    add	r3, r5, #0
    mul	r3, r2
    ldr	r0, [sp, #48]
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =sine_table
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r4, #0
    mul	r0, r1
    sub	r3, r3, r0
    mul	r1, r5
    add	r0, r4, #0
    mul	r0, r2
    sub	r1, r1, r0
.L_skip_39:
    movs	r0, #1
    ldr	r2, [sp, #12]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_40
    neg	r3, r3
.L_skip_40:
    movs	r0, #2
    ldr	r4, [sp, #12]
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_41
    neg	r1, r1
.L_skip_41:
    movs	r0, #192
    lsl	r0, r0, #2
    ldr	r2, [sp, #52]
    cmp	r2, r0
    bne	.L_skip_42
    ldr	r4, [sp, #72]
    lsl	r0, r4, #3
    sub	r3, r3, r0
    ldr	r2, [sp, #76]
    lsl	r0, r2, #3
    b	.L_skip_43
    .ltorg
.L_skip_42:
    ldr	r4, [sp, #112]
    sub	r3, r3, r4
    mov	r0, sl
.L_skip_43:
    sub	r1, r1, r0
    movs	r0, #48
    mov	r2, r8
    ldrh	r2, [r2, #6]
    and	r0, r2
    lsl	r0, r0, #10
    ldr	r4, [sp, #32]
    orr	r0, r4
    ldr	r2, [sp, #52]
    orr	r0, r2
    ldr	r4, [sp, #28]
    add	r1, r1, r4
    movs	r2, #255
    and	r1, r2
    orr	r0, r1
    ldr	r1, [sp, #80]
    strh	r0, [r1, #0]
    mov	r2, r8
    ldrh	r0, [r2, #6]
    movs	r2, #192
    and	r2, r0
    lsl	r2, r2, #8
    movs	r1, #3
    and	r1, r0
    movs	r0, #31
    ldr	r4, [sp, #40]
    and	r0, r4
    eor	r1, r0
    lsl	r1, r1, #9
    orr	r2, r1
    ldr	r1, [sp, #24]
    add	r0, r3, r1
    ldr	r3, =0x000001FF
    add	r1, r3, #0
    and	r0, r1
    orr	r2, r0
    ldr	r4, [sp, #80]
    strh	r2, [r4, #2]
    mov	r0, r9
    strh	r0, [r4, #4]
    mov	r0, sp
    bl	AddOamEntryAttributes
    movs	r0, #1
    ldr	r1, [sp, #8]
    ldrb	r1, [r1, #19]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_44
    ldr	r2, [sp, #60]
    ldr	r3, [sp, #68]
    add	r0, r2, r3
    b	.L_skip_45
    .ltorg
.L_skip_44:
    ldr	r4, [sp, #60]
    ldr	r1, [sp, #72]
    add	r0, r4, r1
.L_skip_45:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #60]
    ldr	r2, [sp, #100]
    str	r2, [sp, #16]
    ldr	r3, [sp, #108]
    mov	r8, r3
    ldr	r4, [sp, #20]
    cmp	r2, r4
    bge	.L_skip_12
    b	.L_loop_2
.L_skip_12:
    ldr	r0, [sp, #64]
    b	.L_skip_4
.L_skip_10:
    ldr	r0, [sp, #8]
    ldr	r1, [r0, #4]
    ldr	r2, [sp, #20]
    lsl	r0, r2, #3
    add	r0, r0, r1
    sub	r0, #4
    mov	r8, r0
    cmp	r2, #0
    bne	.L_skip_46
    b	.L_skip_47
.L_skip_46:
    mov	r3, sp
    str	r3, [sp, #96]
    str	r2, [sp, #16]
.L_loop_3:
    mov	r4, r8
    ldrb	r4, [r4, #0]
    str	r4, [sp, #84]
    mov	r1, r8
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #8
    lsl	r0, r0, #5
    add	r0, r4, r0
    ldr	r2, [sp, #8]
    ldrh	r2, [r2, #16]
    add	r0, r2, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    movs	r0, #240
    mov	r3, r8
    ldrh	r3, [r3, #6]
    and	r0, r3
    cmp	r0, #96
    beq	.L_skip_48
    cmp	r0, #96
    bgt	.L_skip_49
    cmp	r0, #32
    beq	.L_skip_50
    cmp	r0, #32
    bgt	.L_skip_51
    cmp	r0, #0
    beq	.L_skip_52
    cmp	r0, #16
    beq	.L_skip_53
    b	.L_skip_54
.L_skip_51:
    cmp	r0, #64
    beq	.L_skip_55
    cmp	r0, #80
    beq	.L_skip_56
    b	.L_skip_54
.L_skip_49:
    cmp	r0, #160
    beq	.L_skip_57
    cmp	r0, #160
    bgt	.L_skip_58
    cmp	r0, #128
    beq	.L_skip_59
    cmp	r0, #144
    beq	.L_skip_60
    b	.L_skip_54
.L_skip_58:
    cmp	r0, #208
    beq	.L_skip_61
    cmp	r0, #208
    bgt	.L_skip_62
    cmp	r0, #192
    beq	.L_skip_63
    b	.L_skip_54
.L_skip_62:
    cmp	r0, #224
    beq	.L_skip_64
    b	.L_skip_54
.L_skip_52:
    movs	r4, #1
    b	.L_skip_65
.L_skip_55:
    movs	r1, #2
    b	.L_skip_66
.L_skip_59:
    movs	r3, #4
    b	.L_skip_67
.L_skip_63:
    movs	r0, #8
    str	r0, [sp, #88]
    movs	r1, #8
    str	r1, [sp, #92]
    b	.L_skip_68
.L_skip_53:
    movs	r2, #2
    str	r2, [sp, #88]
    movs	r3, #1
    str	r3, [sp, #92]
    b	.L_skip_68
.L_skip_56:
    movs	r4, #4
.L_skip_65:
    str	r4, [sp, #88]
    movs	r0, #1
    str	r0, [sp, #92]
    b	.L_skip_68
.L_skip_60:
    movs	r1, #4
.L_skip_66:
    str	r1, [sp, #88]
    movs	r2, #2
    str	r2, [sp, #92]
    b	.L_skip_68
.L_skip_61:
    movs	r3, #8
.L_skip_67:
    str	r3, [sp, #88]
    movs	r4, #4
    str	r4, [sp, #92]
    b	.L_skip_68
.L_skip_50:
    movs	r0, #1
    str	r0, [sp, #88]
    movs	r1, #2
    str	r1, [sp, #92]
    b	.L_skip_68
.L_skip_48:
    movs	r2, #1
    str	r2, [sp, #88]
    movs	r3, #4
    str	r3, [sp, #92]
    b	.L_skip_68
.L_skip_57:
    movs	r4, #2
    str	r4, [sp, #88]
    movs	r0, #4
    str	r0, [sp, #92]
    b	.L_skip_68
.L_skip_64:
    movs	r1, #4
    str	r1, [sp, #88]
    movs	r2, #8
    str	r2, [sp, #92]
    b	.L_skip_68
.L_skip_54:
    ldr	r0, =str_system_s_opdobj_c
    ldr	r1, =0x0000025F
    ldr	r2, =str_0
    movs	r3, #1
    bl	AgbAssert
.L_skip_68:
    mov	r3, r8
    movs	r4, #2
    ldrsh	r0, [r3, r4]
    ldr	r1, [sp, #88]
    lsl	r5, r1, #2
    add	r0, r0, r5
    lsl	r0, r0, #8
    ldr	r1, [sp, #44]
    bl	Div
    add	r7, r0, #0
    mov	r2, r8
    movs	r3, #4
    ldrsh	r0, [r2, r3]
    ldr	r1, [sp, #92]
    lsl	r4, r1, #2
    add	r0, r0, r4
    lsl	r0, r0, #8
    ldr	r1, [sp, #44]
    bl	Div
    add	r6, r0, #0
    mov	sl, r4
    ldr	r2, [sp, #48]
    cmp	r2, #0
    bne	.L_skip_69
    add	r4, r7, #0
    add	r1, r6, #0
    b	.L_skip_70
    .ltorg
.L_skip_69:
    ldr	r0, [sp, #48]
    add	r0, #32
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r3, =sine_table
    add	r0, r0, r3
    ldrh	r2, [r0, #0]
    add	r3, r7, #0
    mul	r3, r2
    ldr	r0, [sp, #48]
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r4, =sine_table
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    add	r0, r6, #0
    mul	r0, r1
    sub	r4, r3, r0
    mul	r1, r7
    add	r0, r6, #0
    mul	r0, r2
    sub	r1, r1, r0
.L_skip_70:
    movs	r0, #1
    ldr	r2, [sp, #12]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_71
    neg	r4, r4
.L_skip_71:
    movs	r0, #2
    ldr	r3, [sp, #12]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_72
    neg	r1, r1
.L_skip_72:
    movs	r0, #192
    lsl	r0, r0, #2
    ldr	r2, [sp, #52]
    cmp	r2, r0
    bne	.L_skip_73
    ldr	r3, [sp, #88]
    lsl	r0, r3, #3
    sub	r4, r4, r0
    ldr	r2, [sp, #92]
    lsl	r0, r2, #3
    sub	r1, r1, r0
    b	.L_skip_74
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_73:
    sub	r4, r4, r5
    mov	r3, sl
    sub	r1, r1, r3
.L_skip_74:
    movs	r0, #128
    ldr	r2, [sp, #8]
    ldrb	r2, [r2, #18]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_75
    ldr	r0, [sp, #84]
    add	r0, r9
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_75:
    movs	r0, #32
    ldr	r3, [sp, #8]
    ldrb	r3, [r3, #19]
    and	r0, r3
    mov	r3, r8
    ldrh	r2, [r3, #6]
    cmp	r0, #0
    beq	.L_skip_76
    movs	r3, #240
    lsl	r3, r3, #4
    add	r0, r3, #0
    and	r0, r2
    lsl	r0, r0, #4
    ldr	r3, [sp, #104]
    orr	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #36]
.L_skip_76:
    movs	r0, #48
    and	r0, r2
    lsl	r0, r0, #10
    ldr	r2, [sp, #32]
    orr	r0, r2
    ldr	r3, [sp, #28]
    add	r1, r1, r3
    movs	r2, #255
    and	r1, r2
    orr	r0, r1
    ldr	r1, [sp, #96]
    strh	r0, [r1, #0]
    mov	r2, r8
    ldrh	r3, [r2, #6]
    movs	r2, #192
    and	r2, r3
    lsl	r2, r2, #8
    movs	r1, #3
    ldr	r0, [sp, #12]
    eor	r0, r3
    and	r0, r1
    lsl	r0, r0, #12
    orr	r2, r0
    ldr	r3, [sp, #24]
    add	r0, r4, r3
    ldr	r4, =0x000001FF
    add	r1, r4, #0
    and	r0, r1
    orr	r2, r0
    ldr	r0, [sp, #96]
    strh	r2, [r0, #2]
    ldr	r1, [sp, #36]
    mov	r2, r9
    orr	r1, r2
    strh	r1, [r0, #4]
    mov	r0, sp
    bl	AddOamEntryAttributes
    ldr	r3, [sp, #16]
    sub	r3, #1
    str	r3, [sp, #16]
    movs	r4, #8
    neg	r4, r4
    add	r8, r4
    cmp	r3, #0
    beq	.L_skip_47
    b	.L_loop_3
.L_skip_47:
    movs	r0, #0
.L_skip_4:
    add	sp, #116
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
