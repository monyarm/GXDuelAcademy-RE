#include "global.h"

void AskCardPositionDialogue(u32 a0, u16 a1, u16 a2) {
    CreateCardPositionDialogue(a0, a1, a2);
    DrawQuestion();
}

/* The original source had a padding word and an unreachable `bx lr` between
   this function and the next object; keep the four trailing bytes so the
   following function stays at its original address. */
asm(".hword 0x0000\nbx lr\n.hword 0x0000");
