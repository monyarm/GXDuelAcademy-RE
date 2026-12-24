#ifndef GAME_DISCARD_H
#define GAME_DISCARD_H

#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"

s32 GetCardListCount(void);
u32 PickDiscardForAi(u32 unused, s32 except);

/* A step of ProcessTargetSelectRequest: the player discards cards of their choice from the hand. `what` is the
   number of them | (a location that may not be chosen) << 8; `source` is what the list is filled with before the
   hand's cards are added, `ai_except` what the computer may not discard. */
#define DEFINE_DISCARD_STEP(name, source, ai_except)                                              \
    s32 name(u32 player, u16 what, u16 unused, u16 cause) {                                       \
        char text[256];                                                                           \
        s32 count = (u8)what;                                                                     \
        u32 except = what >> 8;                                                                   \
        s32 i;                                                                                    \
                                                                                                  \
        switch (DUEL_FIELD->select.action_step) {                                                 \
            case 0:                                                                               \
                if (count == 0) return 1;                                                         \
                EffectContext.request_frames = 0;                                                 \
                EffectContext.cards_left = count;                                                 \
                DUEL_FIELD->select.action_step++;                                                 \
                return 0;                                                                         \
            case 1:                                                                               \
                if (player) {                                                                     \
                    u32 location;                                                                 \
                    if (!EffectContext.cards_left) return 1;                                      \
                    if (!Duelist[player].hand_count) return 1;                                    \
                    location = PickDiscardForAi(0, ai_except);                                    \
                    if (location == LOCATION_NONE) return 1;                                      \
                    DiscardCard(player, location, cause);                                         \
                    EffectContext.cards_left--;                                                   \
                    return 0;                                                                     \
                }                                                                                 \
                if (count > 1) {                                                                  \
                    ReplaceNumberInTemplate(text, str_discard_6_d_7_cards_from_your_hand, count); \
                    AskQuestion(text);                                                            \
                } else AskQuestion(str_discard_hand);                                             \
                DUEL_FIELD->select.action_step++;                                                 \
                return 0;                                                                         \
            case 2:                                                                               \
                StartEffectCardList(source, 0);                                                   \
                for (i = 0; i < Duelist[0].hand_count; i++)                                       \
                    if (Duelist[0].hand[i] != except) AddLocationToCardList(Duelist[0].hand[i]);  \
                if (!GetCardListCount()) return 1;                                                \
                if (count > GetCardListCount()) count = GetCardListCount();                       \
                OpenEffectCardList(count, 1);                                                     \
                DUEL_FIELD->select.action_step++;                                                 \
                return 0;                                                                         \
            case 3:                                                                               \
                CleanupCardActions();                                                             \
                for (i = 0; i < count; i++)                                                       \
                    SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_GRAVEYARD, \
                                        LOCATION_NONE);                                           \
                ProcessCardActions();                                                             \
                break;                                                                            \
        }                                                                                         \
        return 1;                                                                                 \
    }

#endif
