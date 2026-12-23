#include "global.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"

void AskSelectAttribute(u32 attributes);

s32 F_0806A980(void) {
    if (DUEL_FIELD->select.unk_44 == 0) {
        AskSelectAttribute(DUEL_FIELD->select.unk_36);
        DUEL_FIELD->select.unk_44++;
        return 0;
    }
    DUEL_FIELD->select.unk_46 = PromptState.answer;
    return 1;
}
