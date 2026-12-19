.file "setDP.S"
.thumb
#define DP r0
#define BASE_PTR r1
#define OFFSET r2
SetDP:
    push	{lr}
    ldr	BASE_PTR, =BaseMemoryAddr
    ldr	OFFSET, =(DuelPoints - BaseMemoryAddr)
    add	BASE_PTR, OFFSET @ BASE_PTR now points to the DP value
    str	DP, [BASE_PTR] @ set DP to the value in DP
    bl	F_080E6EF8
    pop	{r0}
    bx	r0
    .ltorg
