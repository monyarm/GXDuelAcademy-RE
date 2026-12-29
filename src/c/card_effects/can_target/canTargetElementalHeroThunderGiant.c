#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 GetOriginalAtk(u32 location);

/* a face-up monster whose original ATK is below this card's ATK (a Token's ATK as it is now) */
s32 CanTargetElementalHeroThunderGiant(struct CardEffectArgs *args, u16 target) {
    s32 atk = LOCATION_CARD(args->location).atk;

    if (TestCardFlagAt(args->location, CARD_FLAG_ONCE_PER_TURN_EFFECT) &&
        PLACE_ZONE(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).face_up) {
        if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) {
            if ((u32)LOCATION_CARD(target).atk < (u32)atk) return 1;
            return 0;
        }
        if (GetOriginalAtk(target) >= atk) return 0;
        return 1;
    }
    return 0;
}
