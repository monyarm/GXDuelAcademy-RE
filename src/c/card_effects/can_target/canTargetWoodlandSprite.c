#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetWoodlandSprite(struct CardEffectArgs *args, u16 target) {
    s32 i;
    for (i = 0; i < LOCATION_CARD(args->location).linked_by_count; i++) {
        u32 location = (u8)LOCATION_CARD(args->location).linked_by[i];
        s32 kind = LINK_KIND(LOCATION_CARD(args->location).linked_by[i]);
        switch (kind) {
            case CARD_LINK_EQUIP:
            case CARD_LINK_UNION:
                if (target == location) return 1;
        }
    }
    return 0;
}
