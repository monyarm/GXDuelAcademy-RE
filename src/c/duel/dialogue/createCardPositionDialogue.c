#include "global.h"
#include "structs/PromptState.h"

void CreateQuestion(const char *question);

/* asks in which position a card goes to the field */
void CreateCardPositionDialogue(const char *question, u16 card, u16 player) {
    CreateQuestion(question);
    PromptState.kind = PROMPT_CARD_POSITION;
    PromptState.card = card;
    PromptState.player = player;
}

void CreateUnusedQuestion(const char *question, u32 unused1, u32 unused2, u16 unused_802) {
    CreateQuestion(question);
    PromptState.unused_802 = unused_802;
    PromptState.kind = PROMPT_UNUSED;
}
