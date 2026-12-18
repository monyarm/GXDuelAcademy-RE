.file "_F_080DCED4.S"
.thumb
F_080DCED4:
    lsl	r0, r0, #16
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FIRE_SORCERER
    cmp	r1, r0
    ble	.L_skip
    b	.L_skip_2
.L_skip:
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    movs	r0, #144
    lsl	r0, r0, #5
    cmp	r1, r0
    bne	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #140
    cmp	r1, r0
    bne	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =CARD_MASK_OF_DARKNESS
    cmp	r1, r0
    bne	.L_skip_9
    b	.L_skip_4
.L_skip_9:
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #62
    cmp	r1, r0
    bne	.L_skip_11
    b	.L_skip_4
.L_skip_11:
    cmp	r1, r0
    bge	.L_skip_12
    b	.L_skip_13
.L_skip_12:
    add	r0, #44
    cmp	r1, r0
    ble	.L_skip_14
    b	.L_skip_13
.L_skip_14:
    sub	r0, #1
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =CARD_TRAP_MASTER
    cmp	r1, r0
    bne	.L_skip_16
    b	.L_skip_4
.L_skip_16:
    cmp	r1, r0
    bgt	.L_skip_17
    sub	r0, #53
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_PRINCESS_OF_TSURUGI
    cmp	r1, r0
    bne	.L_skip_19
    b	.L_skip_4
.L_skip_19:
    add	r0, #162
    b	.L_skip_18
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_HANE_HANE
    cmp	r1, r0
    bgt	.L_skip_20
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_21
    b	.L_skip_4
.L_skip_21:
    sub	r0, #50
    cmp	r1, r0
    bne	.L_skip_22
    b	.L_skip_4
.L_skip_22:
    cmp	r1, r0
    bgt	.L_skip_23
    sub	r0, #21
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldr	r0, =0x0000119B
    b	.L_skip_18
    .ltorg
.L_skip_20:
    ldr	r0, =CARD_ORD_4589
    cmp	r1, r0
    bne	.L_skip_24
    b	.L_skip_4
.L_skip_24:
    cmp	r1, r0
    bgt	.L_skip_25
    sub	r0, #21
    b	.L_skip_18
    .ltorg
.L_skip_25:
    ldr	r0, =CARD_ORD_4592
    cmp	r1, r0
    bne	.L_skip_26
    b	.L_skip_4
.L_skip_26:
    add	r0, #5
    b	.L_skip_18
    .ltorg
.L_skip_6:
    ldr	r0, =CARD_ORD_4923
    cmp	r1, r0
    bne	.L_skip_27
    b	.L_skip_4
.L_skip_27:
    cmp	r1, r0
    bgt	.L_skip_28
    sub	r0, #185
    cmp	r1, r0
    bne	.L_skip_29
    b	.L_skip_4
.L_skip_29:
    cmp	r1, r0
    bgt	.L_skip_30
    sub	r0, #91
    cmp	r1, r0
    bne	.L_skip_31
    b	.L_skip_4
.L_skip_31:
    cmp	r1, r0
    bgt	.L_skip_32
    sub	r0, #30
    b	.L_skip_18
    .ltorg
.L_skip_32:
    movs	r0, #148
    lsl	r0, r0, #5
    b	.L_skip_18
.L_skip_30:
    ldr	r0, =CARD_ORD_4777
    cmp	r1, r0
    bne	.L_skip_33
    b	.L_skip_4
.L_skip_33:
    cmp	r1, r0
    bgt	.L_skip_34
    sub	r0, #8
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_34:
    ldr	r0, =CARD_ORD_4879
    cmp	r1, r0
    bne	.L_skip_35
    b	.L_skip_4
.L_skip_35:
    add	r0, #34
    b	.L_skip_18
    .ltorg
.L_skip_28:
    ldr	r0, =CARD_ORD_5040
    cmp	r1, r0
    bne	.L_skip_36
    b	.L_skip_4
.L_skip_36:
    cmp	r1, r0
    bgt	.L_skip_37
    sub	r0, #5
    cmp	r1, r0
    bne	.L_skip_38
    b	.L_skip_4
.L_skip_38:
    cmp	r1, r0
    bgt	.L_skip_39
    sub	r0, #65
    cmp	r1, r0
    ble	.L_skip_40
    b	.L_skip_13
.L_skip_40:
    sub	r0, #1
    b	.L_skip_15
    .ltorg
.L_skip_39:
    ldr	r0, =0x000013AD
    b	.L_skip_18
    .ltorg
.L_skip_37:
    ldr	r0, =0x000013BD
    cmp	r1, r0
    bne	.L_skip_41
    b	.L_skip_4
.L_skip_41:
    cmp	r1, r0
    bgt	.L_skip_42
    sub	r0, #9
    b	.L_skip_18
    .ltorg
.L_skip_42:
    ldr	r0, =CARD_4_STARRED_LADYBUG_OF_DOOM
    cmp	r1, r0
    ble	.L_skip_43
    b	.L_skip_13
.L_skip_43:
    sub	r0, #1
    b	.L_skip_15
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_DES_KOALA
    cmp	r1, r0
    bne	.L_skip_44
    b	.L_skip_4
.L_skip_44:
    cmp	r1, r0
    bgt	.L_skip_45
    sub	r0, #248
    cmp	r1, r0
    bne	.L_skip_46
    b	.L_skip_4
.L_skip_46:
    cmp	r1, r0
    bgt	.L_skip_47
    sub	r0, #92
    cmp	r1, r0
    bne	.L_skip_48
    b	.L_skip_4
.L_skip_48:
    cmp	r1, r0
    bgt	.L_skip_49
    sub	r0, #64
    cmp	r1, r0
    bne	.L_skip_50
    b	.L_skip_4
.L_skip_50:
    cmp	r1, r0
    bgt	.L_skip_51
    sub	r0, #8
    b	.L_skip_18
    .ltorg
.L_skip_51:
    ldr	r0, =0x0000148B
    b	.L_skip_18
    .ltorg
.L_skip_49:
    ldr	r0, =CARD_DES_FERAL_IMP
    cmp	r1, r0
    bne	.L_skip_52
    b	.L_skip_4
.L_skip_52:
    cmp	r1, r0
    bgt	.L_skip_53
    sub	r0, #33
    cmp	r1, r0
    ble	.L_skip_54
    b	.L_skip_13
.L_skip_54:
    sub	r0, #1
    b	.L_skip_15
    .ltorg
.L_skip_53:
    ldr	r0, =0x000014FB
    b	.L_skip_18
    .ltorg
.L_skip_47:
    ldr	r0, =0x00001593
    cmp	r1, r0
    bne	.L_skip_55
    b	.L_skip_4
.L_skip_55:
    cmp	r1, r0
    bgt	.L_skip_56
    sub	r0, #14
    cmp	r1, r0
    bne	.L_skip_57
    b	.L_skip_4
.L_skip_57:
    cmp	r1, r0
    bgt	.L_skip_58
    sub	r0, #85
    b	.L_skip_18
    .ltorg
.L_skip_58:
    ldr	r0, =CARD_GRAVEKEEPER_S_GUARD
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #9
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_56:
    ldr	r0, =0x000015DD
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_59
    sub	r0, #72
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_59:
    ldr	r0, =CARD_OLD_VINDICTIVE_MAGICIAN
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #5
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_45:
    ldr	r0, =CARD_ORD_6042
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_60
    sub	r0, #226
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_61
    sub	r0, #149
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_62
    sub	r0, #4
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_62:
    ldr	r0, =0x00001647
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #66
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_61:
    ldr	r0, =CARD_WITCH_DOCTOR_OF_CHAOS
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_63
    sub	r0, #8
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_63:
    ldr	r0, =CARD_DESERTAPIR
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #7
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_60:
    ldr	r0, =CARD_DEKOICHI_THE_BATTLECHANTED_LOCOMOTIVE
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_64
    sub	r0, #89
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_65
    sub	r0, #11
    b	.L_skip_18
    .ltorg
.L_skip_65:
    ldr	r0, =0x000017EA
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #2
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_64:
    ldr	r0, =0x000018B5
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_66
    sub	r0, #62
.L_skip_18:
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_66:
    ldr	r0, =0x000018C2
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #4
.L_skip_15:
    cmp	r1, r0
    blt	.L_skip_13
.L_skip_4:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_13:
    movs	r0, #0
.L_return:
    bx	lr
