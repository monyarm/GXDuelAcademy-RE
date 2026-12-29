#include "global.h"
#include "structs/DuelField.h"
#include "game/effect_list.h"
#include "game/player_request.h"
#include "strings/system_string.h"
#include "structs/DuelState.h"

/* the locations asked about stand two in a halfword, behind their number */
static inline u32 GetAskedLocation(s32 i) {
    s32 place = i >> 1;

    if (i % 2) return HIGH_BYTE(DUEL_FIELD->select.request_args[place + 1]);
    return LOW_BYTE(DUEL_FIELD->select.request_args[place + 1]);
}

/* the player chooses the order their effects go on the chain in; the answers hold the locations like the arguments */
s32 AskForEffectOrder(u32 player) {
    s32 i;
    s32 pairs = (DUEL_FIELD->select.request_args[0] + 1) >> 1;

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            if (player) {
                for (i = 0; i < DUEL_FIELD->select.request_args[0]; i++)
                    DuelState.chosen[i].location = GetAskedLocation(i);
                DUEL_FIELD->select.action_step = 2;
                return 0;
            }
            AskQuestion(str_select_the_order_of_effects_to_add_to_th);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < DUEL_FIELD->select.request_args[0]; i++) {
                s32 location = GetAskedLocation(i);
                if (ASKED_BY_LINK) location = REQUEST_SWAP_PLAYER(location);
                AddLocationToCardList(location);
            }
            OpenEffectCardList(DUEL_FIELD->select.request_args[0], LIST_PUT_IN_ORDER);
            DUEL_FIELD->select.action_step++;
            return 0;
    }
    for (i = 0; i < pairs; i++) {
        s32 next = i * 2 + 1;
        s32 first = DuelState.chosen[i * 2].location;
        s32 second = DuelState.chosen[next].location;
        if (ASKED_BY_LINK) {
            first = REQUEST_SWAP_PLAYER(first);
            second = REQUEST_SWAP_PLAYER(second);
        }
        if (next < DUEL_FIELD->select.request_args[0])
            DUEL_FIELD->select.answers[i + 1] = HALFWORD(first, second);
        else DUEL_FIELD->select.answers[i + 1] = HALFWORD(first, LOCATION_NONE);
    }
    return 1;
}
