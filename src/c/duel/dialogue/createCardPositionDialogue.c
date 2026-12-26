#include "global.h"
#include "structs/PromptState.h"

void CreateQuestion(const char *question);

/* asks in which position a card goes to the field */
void CreateCardPositionDialogue(const char *question, u16 card, u16 player) {
    CreateQuestion(question);
    PromptState.kind = PROMPT_CARD_POSITION;
    PromptState.card = card;
    PromptState.unk_811_7 = player;
}

void F_08079EA4(const char *question, u32 a1, u32 a2, u16 a3) {
    CreateQuestion(question);
    PromptState.unk_802 = a3;
    PromptState.kind = PROMPT_UNUSED;
}
