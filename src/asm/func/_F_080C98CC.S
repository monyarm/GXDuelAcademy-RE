.file "_F_080C98CC.S"
.thumb
F_080C98CC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r6, r4, #0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    mov	sl, r7
    lsl	r2, r2, #16
    ldr	r5, =TimedDuelScreen
    lsr	r2, r2, #15
    add	r2, r2, r5
    ldrh	r0, [r2, #0]
    mov	r9, r0
    cmp	r0, #9
    bls	.L_skip
    movs	r1, #36
    add	r1, r1, r5
    mov	r8, r1
    movs	r1, #10
    bl	__udivsi3
    add	r1, r0, #0
    add	r1, #3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r0, r8
    movs	r2, #0
    bl	ObjAnimeSetAnim
    lsl	r1, r7, #16
    orr	r1, r4
    mov	r0, r8
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
.L_skip:
    mov	r0, r9
    movs	r1, #10
    bl	__umodsi3
    add	r1, r0, #0
    add	r1, #3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r6, #0
    add	r1, #8
    mov	r0, sl
    lsl	r5, r0, #16
    orr	r1, r5
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r1, #2
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r6, #0
    add	r1, #16
    orr	r1, r5
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r1, #5
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r6, #0
    add	r1, #24
    orr	r1, r5
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r1, #3
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r6, #0
    add	r1, #32
    orr	r1, r5
    ldr	r0, =TimedDuelScreen + 0x24
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
