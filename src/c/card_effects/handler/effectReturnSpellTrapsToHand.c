#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u8 location, u8 flag);
s32 EffectReturnSpellTrapsToHand(struct CardEffectArgs *args) {
    s32 player, i;
    if (!args->negated) {
        CleanupCardActions();
        for (player = 0; player <= 1; player++) {
            for (i = 0; i <= 10; i++) {
                u32 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && CallCanTarget(args, location)
#ifndef REGION_JP
                    && !TestCardFlagAt(location, CARD_FLAG_IN_CHAIN)
#endif
                )
                    SendCardToGraveyard(location, CARD_DESTINATION_HAND, args->location);
            }
        }
        ProcessCardActions();
    }
    return 0;
}
