#include "global.h"
#include "structs/DuelField.h"
#include "game/duel.h"
#include "game/player_request.h"
#include "strings/system_string.h"
#include "structs/PromptState.h"

/* asks whether the monster attacks again, or another question about its effect */
s32 AskToAttackAgain(u32 player) {
    char text[512];

    if (DUEL_FIELD->select.action_step == 0) {
        s32 location = (u8)DUEL_FIELD->select.request_args[0];
        const char *question;

        if (ASKED_BY_LINK) location = REQUEST_SWAP_PLAYER(location);
        question = DUEL_FIELD->select.request_args[0] >> 8 ? str_apply_effect_of
                                                           : str_this_card_destroyed_your_opponents_mons;
        ReplaceStringInTemplate2(text, question, GetCardNameFromOrdId(LOCATION_CARD(location).card));
        AskQuestion(text);
        DUEL_FIELD->select.action_step++;
        return 0;
    }
    DUEL_FIELD->select.answers[0] = PromptState.answer;
    return 1;
}
