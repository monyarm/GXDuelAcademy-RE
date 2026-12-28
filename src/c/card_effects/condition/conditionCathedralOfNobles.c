#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

s32 ConditionCathedralOfNobles(struct CardEffectArgs *args, u32 target) {
    s32 found, i;
    if (args->origin != ORIGIN_FACE_UP) return 1;
    if (!ConditionSendToGraveyard(args, target)) return 0;
    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP) return 0;
    if (!LOCATION_CARD(args->location).face_up) return 0;
    if (!(u16)TestCardFlagAt(args->location, CARD_FLAG_ACTIVATED)) return 0;
    if (!ConditionCanActivate(args, target)) return 0;
    found = 0;
    for (i = 0; i < 5 && !found; i++) {
        u32 location = DUEL_FIELD->select.field[args->player][i];
        if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location))) {
            switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
                case CARD_MYSTICAL_BEAST_SERKET:
                    if ((u16)CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location)) found = 1;
            }
        }
    }
    if (!found) return 0;
    return (u16)ConditionDeckHasMatch(args, target);
}
