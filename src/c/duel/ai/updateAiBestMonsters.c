#include "global.h"
#include "card_types.h"
#include "characters.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiWork.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

/* finds the best attacker and defender of both sides among the monsters the AI knows */
void UpdateAiBestMonsters(void) {
    s32 player, i;

    for (player = 0; player < 2; player++) {
        AiWork.best_attacker[player] = LOCATION_NONE;
        AiWork.best_defender[player] = LOCATION_NONE;
    }
    for (player = 0; player < 2; player++) {
        for (i = 0; i < 5; i++) {
            s32 location = DUEL_FIELD->select.field[player][i];

            if (location != LOCATION_NONE) {
                u16 zone = LOCATION_CARD(location).zone;
                s32 controller = LOCATION_PLAYER(zone);
                s32 card = LOCATION_CARD(location).card;
                u16 atk = LOCATION_CARD(location).atk;
                u16 def = LOCATION_CARD(location).def;
                u16 face_up = LOCATION_CARD(location).face_up;
                u16 in_defense = LOCATION_CARD(location).defense_position;

                if (CARD_STATS_RACE(card_stats[card]) > TYPE_REPTILE) continue;
                switch (SysState.duel_opponent) {
                    case CHARACTER_CROWLER: /* knows the opponent's Set monsters */
                        break;
                    default:
                        if (!(u8)face_up) { /* the cast keeps this test apart from the next one */
                            atk = 0;
                            def = 0;
                        }
                        if (!face_up) continue;
                }
                if (in_defense) {
                    if (AiWork.best_defender[controller] >> 16 < def)
                        AiWork.best_defender[controller] = location | def << 16;
                } else {
                    if (AiWork.best_attacker[controller] >> 16 < atk)
                        AiWork.best_attacker[controller] = location | atk << 16;
                }
            }
        }
    }
}
