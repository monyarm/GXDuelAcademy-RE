.file "_F_080EA9E0.S"
.thumb
F_080EA9E0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    mov	sl, r7
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r8, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    ldr	r6, =TimedDuelScreen
    lsl	r0, r2, #1
    add	r0, r0, r6
    ldrh	r5, [r0, #0]
    cmp	r5, #9
    bls	.L_skip
    add	r4, r6, #0
    add	r4, #56
    add	r0, r5, #0
    movs	r1, #10
    bl	__udivsi3
    add	r1, r0, #0
    add	r1, #3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    mov	r0, r8
    lsl	r1, r0, #16
    orr	r1, r7
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
.L_skip:
    add	r4, r6, #0
    add	r4, #56
    add	r0, r5, #0
    movs	r1, #10
    bl	__umodsi3
    add	r1, r0, #0
    add	r1, #3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r7, #0
    add	r1, #8
    mov	r0, r8
    lsl	r6, r0, #16
    orr	r1, r6
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    add	r0, r4, #0
    movs	r1, #2
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r7, #0
    add	r1, #16
    orr	r1, r6
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
    mov	r0, r9
    bl	CountPuzzlesInLevel
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r5, #9
    bls	.L_skip_2
    add	r0, r5, #0
    movs	r1, #10
    bl	__udivsi3
    add	r1, r0, #0
    add	r1, #3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    add	r1, r7, #0
    add	r1, #24
    orr	r1, r6
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #1
    bl	ObjAnimeDraw
.L_skip_2:
    add	r0, r5, #0
    movs	r1, #10
    bl	__umodsi3
    add	r1, r0, #0
    add	r1, #3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    mov	r1, sl
    add	r1, #32
    orr	r1, r6
    add	r0, r4, #0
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
