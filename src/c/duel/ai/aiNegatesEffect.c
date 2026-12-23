#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

extern const u16 ai_group_chain_responses[];
u16 F_08077078(struct CardEffectArgs *response, struct CardEffectArgs *args, u16 card);

/* whether the AI answers an effect of the player with one of its cards that negate */
s32 AiNegatesEffect(struct CardEffectArgs *args) {
    struct CardEffectArgs response = *args;
    u32 i;

    if (args->player == 0) {
        for (i = 0; i <= 13; i++) {
            s32 wanted = 1;

            switch (ai_group_chain_responses[i]) {
                case CARD_SEVEN_TOOLS_OF_THE_BANDIT:
                    wanted = 0;
                    if ((u32)Duelist[1].life_points > 1000) wanted = 1;
                    break;
                case CARD_MYSTICAL_SPACE_TYPHOON:
                    wanted = 0;
                    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                        case CARD_SWORDS_OF_REVEALING_LIGHT:
                        case CARD_NIGHTMARES_STEELCAGE:
                        case CARD_FAIRY_BOX:
                        case CARD_BURNING_LAND:
                        case CARD_DESTINY_BOARD:
                        case CARD_THE_FIRST_SARCOPHAGUS:
                        case CARD_PYRAMID_OF_LIGHT:
                            wanted = 1;
                            break;
                    }
                    break;
            }
            if (wanted && F_08077078(&response, args, ai_group_chain_responses[i])) return 1;
        }
    }
    return 0;
}
