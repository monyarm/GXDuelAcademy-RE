#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

s32 Random(void);

/* the locations asked about stand two in a halfword */
static inline u8 GetAskedLocation(s32 i) {
    u32 location;

    if (i & 1) location = DUEL_FIELD->select.request_args[i / 2] >> 8;
    else location = (u8)DUEL_FIELD->select.request_args[i / 2];
    return location;
}

static inline u32 SwapPlayer(u8 location) {
    u32 other;

    if (location != LOCATION_NONE)
        other = (OPPONENT((u8)(location & LOCATION_PLAYER_BIT) >> 7) & 1) << 7 | LOCATION_SLOT(location);
    else other = LOCATION_NONE;
    return other;
}

/* Painful Choice: the opponent chooses one of the five cards, the computer by chance */
s32 AskForPainfulChoice(void) {
    s32 i;

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            if (DUEL_FIELD->select.request_player) {
                s32 card = Random() % 5;
                u8 chosen = card & 1 ? DUEL_FIELD->select.request_args[card / 2] >> 8
                                     : (u8)DUEL_FIELD->select.request_args[card / 2];
                DUEL_FIELD->select.answers[0] = chosen;
                QueueActionParam(ACTION_SHOW_CARD, chosen);
                return 1;
            }
            AskQuestion(str_select_1_of_the_5_cards);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < 5; i++) {
                u32 location = GetAskedLocation(i);
                location = SwapPlayer(location);
                AddLocationToCardList(location);
            }
            OpenEffectCardList(1, 1);
            DUEL_FIELD->select.action_step++;
            return 0;
    }
    QueueActionParam(ACTION_SHOW_CARD, DuelState.chosen[0].location);
    DUEL_FIELD->select.answers[0] = LOCATION_SWAP_PLAYER(DuelState.chosen[0].location);
    return 1;
}
