.file "_F_080E8FD4.S"
.thumb
F_080E8FD4:
    push	{r4, r5, lr}
    movs	r5, #0
    bl	F_080E84C0
    ldr	r4, =ScreenWork
    ldrb	r1, [r4, #20]
    lsl	r0, r1, #30
    lsr	r0, r0, #30
    cmp	r0, #2
    bls	.L_skip
    bl	FadeOutMusic
    ldr	r0, =SysState
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r0, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #208
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldrh	r0, [r4, #0]
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldrh	r0, [r4, #2]
    add	r0, #1
    movs	r1, #2
    bl	Mod
    strh	r0, [r4, #2]
    add	r2, r4, #0
    add	r2, #28
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #5
    cmp	r0, #74
    bne	.L_skip_6
    movs	r1, #1
    b	.L_skip_6
    .ltorg
.L_skip_5:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #6
    cmp	r0, #74
    bne	.L_skip_6
    movs	r1, #2
.L_skip_6:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldr	r2, =ScreenWork + 0x30
    add	r0, r2, #0
    sub	r0, #48
    ldrh	r0, [r0, #2]
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_4:
    movs	r0, #16
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    bne	.L_skip_9
    ldrh	r0, [r4, #2]
    add	r0, #1
    movs	r1, #2
    bl	Mod
    strh	r0, [r4, #2]
    add	r2, r4, #0
    add	r2, #28
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #5
    cmp	r0, #74
    bne	.L_skip_11
    movs	r1, #1
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #6
    cmp	r0, #74
    bne	.L_skip_11
    movs	r1, #2
.L_skip_11:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldr	r2, =ScreenWork + 0x30
    add	r0, r2, #0
    sub	r0, #48
    ldrh	r0, [r0, #2]
    cmp	r0, #0
    beq	.L_skip_8
.L_skip_7:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #7
    cmp	r0, #74
    bne	.L_skip_12
    movs	r1, #3
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #8
    cmp	r0, #74
    bne	.L_skip_12
    movs	r1, #4
.L_skip_12:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r0, #0
    bl	PlaySfx
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #32
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r4, =ScreenWork
    ldrh	r0, [r4, #2]
    cmp	r0, #0
    beq	.L_skip_3
    ldrh	r0, [r4, #2]
    add	r0, #1
    movs	r1, #2
    bl	Mod
    strh	r0, [r4, #2]
    add	r2, r4, #0
    add	r2, #28
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_13
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #5
    cmp	r0, #74
    bne	.L_skip_14
    movs	r1, #1
    b	.L_skip_14
    .ltorg
.L_skip_13:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #6
    cmp	r0, #74
    bne	.L_skip_14
    movs	r1, #2
.L_skip_14:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    ldr	r2, =ScreenWork + 0x30
    add	r0, r2, #0
    sub	r0, #48
    ldrh	r0, [r0, #2]
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #7
    cmp	r0, #74
    bne	.L_skip_16
    movs	r1, #3
    b	.L_skip_16
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #8
    cmp	r0, #74
    bne	.L_skip_16
    movs	r1, #4
.L_skip_16:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r0, #0
    bl	PlaySfx
.L_skip_3:
    ldr	r1, =SysState
    movs	r3, #164
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r0, #9
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r1, =ScreenWork
    movs	r0, #0
    strh	r0, [r1, #4]
    ldrh	r2, [r1, #2]
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #2
    add	r1, #28
    add	r0, r0, r1
    movs	r1, #4
    strb	r1, [r0, #14]
    movs	r5, #1
    movs	r0, #1
    bl	PlaySfx
.L_skip_17:
    bl	DrawTitleMenu
    add	r0, r5, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
