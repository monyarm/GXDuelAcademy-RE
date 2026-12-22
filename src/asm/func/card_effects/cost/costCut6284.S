.file "costCut6284.S"
.thumb
CostCut6284:
@ used only by cut card 6284 (Deck Devastation Virus); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r1, =str_select_5_s_7_monster_with_6_d_7_or_great
.ifdef REGION_JP
    ldr	r0, =0x00003F20
.else
    ldr	r0, =0x00003E1A
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    add	r4, sp, #256
    movs	r2, #250
    lsl	r2, r2, #3
    add	r0, r4, #0
    mov	r1, sp
    bl	ReplaceStringInTemplate2
    add	r0, r4, #0
    bl	AskQuestion
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r3, =Duelist
    ldr	r1, =0x00005668
    add	r0, r3, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r3, #40
    add	r1, r1, r3
    ldr	r1, [r1, #0]
    ldr	r0, =0x000007CF
    cmp	r1, r0
    bls	.L_skip_5
    add	r0, r4, #0
    movs	r1, #2
    bl	F_0800DDC0
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
.L_skip_5:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184EC
    movs	r0, #1
    b	.L_skip_7
.L_skip_4:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    sub	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_3:
    movs	r0, #0
.L_skip_7:
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
