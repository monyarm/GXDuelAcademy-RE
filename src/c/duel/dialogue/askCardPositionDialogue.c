#include "global.h"

void AskCardPositionDialogue(u32 question, u16 card, u16 player) {
    CreateCardPositionDialogue(question, card, player);
    DrawQuestion();
}

/* nothing calls this */
void F_08009810(void) {}
