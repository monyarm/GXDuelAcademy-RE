.file "showExodiaHand.S"
.thumb
ShowExodiaHand:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    ldr	r1, =SpecialWinScreen
    ldr	r0, [r1, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
.L_loop_5:
    mov	ip, r1
    cmp	r0, #6
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r2, =VRAM + 0xF000
    ldr	r1, =VRAM + 0xE83A
    movs	r0, #0
    ldr	r3, =scene_exodia_hand
    mov	ip, r3
    movs	r3, #128
    lsl	r3, r3, #3
    add	r7, r3, #0
.L_loop_2:
    add	r5, r2, #0
    add	r5, #64
    add	r6, r1, #0
    add	r6, #64
    add	r4, r0, #1
    movs	r3, #29
.L_loop:
    ldrh	r0, [r2, #0]
    eor	r0, r7
    strh	r0, [r1, #0]
    add	r2, #2
    sub	r1, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r2, r5, #0
    add	r1, r6, #0
    add	r0, r4, #0
    cmp	r0, #19
    ble	.L_loop_2
    movs	r2, #129
    lsl	r2, r2, #2
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r0, #28
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #32
    mov	r3, ip
    bl	LoadPicture8bpp
    ldr	r3, =SpecialWinScreen
    b	.L_skip_3
    .ltorg
.L_case_2:
    ldr	r0, =OBJ_PLTT
    ldr	r1, =fx_exodia_sprites_pal
    movs	r2, #224
    lsl	r2, r2, #1
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM
    ldr	r1, =fx_exodia_sprites
    movs	r2, #128
    lsl	r2, r2, #8
    bl	LoadDataInWordChuncks
    ldr	r3, =SpecialWinScreen
    b	.L_skip_3
    .ltorg
.L_case_3:
    movs	r0, #0
    bl	SlideInExodiaHand
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r3, =SpecialWinScreen
    ldr	r2, [r3, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F6FF
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =VRAM + 0xE000
    ldr	r2, =VRAM + 0xE03A
    movs	r1, #0
    movs	r3, #128
    lsl	r3, r3, #3
    add	r7, r3, #0
.L_loop_4:
    add	r5, r0, #0
    add	r5, #64
    add	r6, r1, #1
    add	r3, r0, #0
    movs	r4, #14
.L_loop_3:
    ldrh	r1, [r2, #0]
    ldrh	r0, [r3, #0]
    eor	r0, r7
    strh	r0, [r2, #0]
    eor	r1, r7
    strh	r1, [r3, #0]
    add	r3, #2
    sub	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop_3
    add	r0, r5, #0
    add	r2, r0, #0
    add	r2, #58
    add	r1, r6, #0
    cmp	r1, #19
    ble	.L_loop_4
    mov	r0, ip
    ldr	r2, [r0, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    mov	r1, ip
    str	r0, [r1, #0]
.L_skip_4:
    movs	r0, #0
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    .hword 0x2001
    bl	SlideInExodiaHand
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r3, =SpecialWinScreen
    ldr	r2, [r3, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    .hword 0x4B13
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r0, #27
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #2
    bl	SwapInTallPicture8bpp
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F7FF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =SpecialWinScreen
    ldr	r0, =0xFFFFF00F
.L_skip_6:
    ldrh	r1, [r2, #2]
    and	r0, r1
    strh	r0, [r2, #2]
    ldr	r3, [r2, #0]
    lsl	r1, r3, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_4
    .hword 0x0000
    .word scene_exodia_charge
    .ltorg
.L_case_7:
    .hword 0x4663
.L_skip_3:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #12
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #12
    ldr	r0, =0xFFF00FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_skip_5:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
