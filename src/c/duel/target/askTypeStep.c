#include "global.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"

void AskSelectType(u32);

s32 AskTypeStep(void) {
    if (DUEL_FIELD->select.action_step == 0) {
        AskSelectType(0);
        DUEL_FIELD->select.action_step++;
        return 0;
    }
    DUEL_FIELD->select.answers[0] = PromptState.answer;
    return 1;
}
