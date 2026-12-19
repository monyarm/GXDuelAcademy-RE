.file "incrementDP.S"
.thumb
#define DP r0
#define BASE_PTR r1
#define OFFSET r3
#define DP_PTR r2
#define LIMIT r0
IncrementDP:
    push	{lr}
    ldr	BASE_PTR, =SaveData
    ldr	OFFSET, =(DuelPoints - SaveData)
    add	DP_PTR, BASE_PTR, OFFSET @ Calculate Duel_Points address
    ldr	BASE_PTR, [DP_PTR]
    add	BASE_PTR, DP @ Add value to current points
    ldr	LIMIT, =MaxIntMinusOne
    cmp	BASE_PTR, LIMIT @ Check if limit exceeded
    bhi	.L_overflow
    str	BASE_PTR, [DP_PTR]
    b	.L_exit
    .ltorg
.L_overflow:
    ldr	LIMIT, =MaxInt
    str	LIMIT, [DP_PTR] @ Clamp to max points
.L_exit:
    bl	UpdateHeadChecksum
    pop	{r0}
    bx	r0
    .ltorg
