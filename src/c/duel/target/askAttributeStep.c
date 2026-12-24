#include "global.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"

void AskSelectAttribute(u32 attributes);

s32 AskAttributeStep(void) {
    if (DUEL_FIELD->select.action_step == 0) {
        AskSelectAttribute(DUEL_FIELD->select.request_args[1]);
        DUEL_FIELD->select.action_step++;
        return 0;
    }
    DUEL_FIELD->select.answers[0] = PromptState.answer;
    return 1;
}
