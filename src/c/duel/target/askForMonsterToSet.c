#include "global.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "audio_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"

enum NormalSummonWays GetNormalSummonWays(u32 player, u32 location);

s32 AskForMonsterToSet(u32 player) {
    s32 i;

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            for (i = 0; i < Duelist[player].hand_count; i++) {
                u8 location = Duelist[player].hand[i];
                u16 card = LOCATION_U8_CARD(location).card;
                if (CARD_STATS_IS_MONSTER(card_stats[card]) &&
                    GetNormalSummonWays(player, location) & NORMAL_SUMMON_NOW &&
                    !CannotBeSpecialSummoned(card)) {
                    QueueActionParams(PLAYER_ACTION(player, ACTION_REFRESH_CARD_STATS), 15, (u16)i);
                    DUEL_FIELD->select.action_step++;
                    return 0;
                }
            }
            return 1;
        case 1:
            AskQuestion(str_select_level_4_or_below_monster_to_set);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 2:
            if (PickFieldLocation(PICK_HAND)) {
                u8 location = DUEL_FIELD->select.picked_location;
                u16 card = LOCATION_U8_CARD(location).card;
                if (CARD_STATS_IS_MONSTER(card_stats[card]) &&
                    GetNormalSummonWays(player, location) &
                        (NORMAL_SUMMON_NOW | NORMAL_SUMMON_WITH_TRIBUTE) &&
                    !CannotBeSpecialSummoned(card)) {
                    DUEL_FIELD->select.action_step++;
                    return 0;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
    }
    return 1;
}
