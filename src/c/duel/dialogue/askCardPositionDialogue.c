#include "global.h"

void AskCardPositionDialogue(u32 a0, u16 a1, u16 a2) {
    CreateCardPositionDialogue(a0, a1, a2);
    DrawQuestion();
}

/* nothing calls this */
void F_08009810(void) {}
