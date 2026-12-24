#include "global.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"

void AskMultiple(const char *question, const char *a, const char *b, const char *c);

s32 AskCardType(void) {
    if (DUEL_FIELD->select.action_step == 0) {
        AskMultiple(str_select_card_type, str_card_type_monster, type_name_spell, type_name_trap);
        DUEL_FIELD->select.action_step++;
        return 0;
    }
    DUEL_FIELD->select.answers[0] = PromptState.answer;
    return 1;
}
