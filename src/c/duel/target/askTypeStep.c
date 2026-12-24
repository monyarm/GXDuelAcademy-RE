#include "global.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"

void AskSelectType(u32);

s32 AskTypeStep(void) {
    if (DUEL_FIELD->select.unk_44 == 0) {
        AskSelectType(0);
        DUEL_FIELD->select.unk_44++;
        return 0;
    }
    DUEL_FIELD->select.unk_46 = PromptState.answer;
    return 1;
}
