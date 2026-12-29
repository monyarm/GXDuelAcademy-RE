#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

static inline u8 LinkKind(u32 kind) {
    return kind & 15;
}

/* name: low confidence, shared by Hannibal Necromancer; Remove Trap: a face-up Trap on the field, but not one that
   Relinquished or Thousand-Eyes Restrict holds */
s32 CanTargetTrapCard(struct CardEffectArgs *args, u16 target) {
    s32 holder;

    if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
    if (LOCATION_CARD(target).link_target != LOCATION_NONE &&
        PLACE_ZONE(LOCATION_CARD(holder = LOCATION_CARD(target).link_target).zone) == ZONE_MONSTER &&
        LOCATION_CARD(holder).face_up) {
        switch (card_number_to_id[LOCATION_CARD(holder).card]) {
            case CARD_RELINQUISHED:
            case CARD_THOUSAND_EYES_RESTRICT:
                if (LinkKind(LOCATION_CARD(target).link_kind) == CARD_LINK_ABSORBED) return 0;
        }
    }
    switch (PLACE_ZONE(LOCATION_CARD(target).zone)) {
        case ZONE_MONSTER:
        case ZONE_SPELL_TRAP:
            if (LOCATION_CARD(target).face_up &&
                CARD_STATS_RACE(card_stats[LOCATION_CARD(target).card]) == TYPE_TRAP)
                return 1;
    }
    return 0;
}
