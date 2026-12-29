#include "global.h"
#include "card_ids.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

u16 CanTributeCard(u32 location, enum TributeFor tribute_for, u32 source);
extern const u16 card_number_to_id[];

/* this card can be Tributed and the hand has a Blue-Eyes White Dragon */
s32 ConditionKaibaman(struct CardEffectArgs *args, u32 target) {
    s32 i;
    u8 location;

    if (CanTributeCard(args->location, TRIBUTE_FOR_EFFECT, args->location) &&
        ConditionCanActivate(args, target))
        SWITCH_LOCATIONS_IN_PILE(i, location, args->player, hand) {
            case CARD_BLUE_EYES_WHITE_DRAGON:
                return 1;
        }
    return 0;
}
