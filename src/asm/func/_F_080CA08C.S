.file "_F_080CA08C.S"
.thumb
F_080CA08C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    movs	r7, #3
    movs	r0, #0
    str	r0, [sp, #4]
    movs	r2, #0
    movs	r6, #0
.L_loop_2:
    lsl	r1, r6, #3
    ldr	r3, =StudentRankingScreen
    add	r0, r1, r3
    ldrh	r0, [r0, #12]
    str	r1, [sp, #12]
    add	r1, r6, #1
    str	r1, [sp, #8]
    cmp	r0, #150
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r6, #0
    bne	.L_skip_3
    ldrh	r0, [r3, #12]
    ldrh	r1, [r3, #10]
    lsl	r2, r7, #16
    lsr	r2, r2, #16
    str	r6, [sp, #0]
    movs	r3, #49
    bl	F_080C9FCC
    str	r6, [sp, #0]
    ldr	r0, =VRAM + 0xD0C0
    ldr	r1, =bg_puzzle_map_3
    movs	r2, #136
    lsl	r2, r2, #2
    movs	r3, #1
    bl	CopyScreenMap
    add	r7, #2
    ldr	r3, =UnkRam_02019E32
    ldrh	r2, [r3, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, #2
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r6, =0xFFFFFC03
    add	r1, r6, #0
    and	r2, r1
    orr	r2, r0
    strh	r2, [r3, #0]
    ldr	r0, =StudentRankingScreen
    ldrh	r2, [r0, #12]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #5
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r6, #1
    mov	r8, r1
    lsl	r2, r6, #16
    mov	sl, r2
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r5, =UnkRam_02019E32
    add	r4, r0, #0
    ldr	r3, =0xFFFFFC03
    mov	r9, r3
.L_loop:
    lsl	r0, r7, #16
    lsr	r0, r0, #16
    movs	r1, #1
    str	r1, [sp, #0]
    movs	r1, #144
    lsl	r1, r1, #1
    ldr	r2, =VRAM + 0xD000
    ldr	r3, =bg_puzzle_map_4
    bl	F_080C9DA4
    add	r7, #1
    ldrh	r2, [r5, #0]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #2
    mov	r1, r9
    and	r2, r1
    orr	r2, r0
    strh	r2, [r5, #0]
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_5:
    ldr	r2, [sp, #12]
    ldr	r3, =StudentRankingScreen
    add	r5, r2, r3
    ldrh	r0, [r5, #12]
    ldrh	r1, [r5, #10]
    lsl	r4, r7, #16
    lsr	r4, r4, #16
    mov	r2, r8
    add	r3, r2, r6
    lsl	r3, r3, #20
    movs	r6, #196
    lsl	r6, r6, #14
    add	r3, r3, r6
    lsr	r3, r3, #16
    mov	r6, sl
    lsr	r2, r6, #16
    str	r2, [sp, #0]
    add	r2, r4, #0
    bl	F_080C9FCC
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r4, #0
    movs	r1, #136
    lsl	r1, r1, #2
    ldr	r2, =VRAM + 0xD000
    ldr	r3, =bg_puzzle_map_3
    bl	F_080C9DA4
    add	r7, #2
    ldr	r0, =UnkRam_02019E32
    ldrh	r2, [r0, #0]
    lsr	r0, r2, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    add	r0, #2
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r3, =0xFFFFFC03
    add	r1, r3, #0
    and	r2, r1
    orr	r2, r0
    ldr	r6, =UnkRam_02019E32
    strh	r2, [r6, #0]
    ldrh	r2, [r5, #12]
.L_skip_4:
    ldr	r0, =StudentRankingScreen
    ldr	r1, [sp, #12]
    add	r0, r1, r0
    ldrh	r0, [r0, #8]
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r3, =UnkRam_02019E32
    ldrh	r3, [r3, #0]
    lsl	r0, r3, #22
    lsr	r0, r0, #24
    sub	r0, #2
    str	r0, [sp, #4]
.L_skip_2:
    ldr	r6, [sp, #8]
    cmp	r6, #14
    bgt	.L_skip_6
    b	.L_loop_2
.L_skip_6:
    ldr	r0, [sp, #4]
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
