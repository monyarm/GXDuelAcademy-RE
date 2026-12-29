#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"

s32 CountCardInZones(enum CardId card, u32 exclude, u16 players, enum ZoneMask zones,
                     enum CardStateMask states, s32 flags);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
s32 CountMonsters(s32 player);
s32 GetToonClass(u16 card);
u16 HasFaceUpToonMonster(u32 player);
u16 HasNoLightDarkOrWindMonster(u32 player);
u16 HasOnlyDefenseMonsters(u32 player);
u16 HasOnlyStrongFaceUpMonsters(u32 player);
u16 IsUmiInEffect(void);
u16 OpponentHasOnlyDefenders(u32 player);

static inline u8 LinkedCard(s32 location, s32 i) {
    return LOCATION_CARD(location).linked_by[i];
}

static inline u8 LinkKind(s32 location, s32 i) {
    return HIGH_BYTE(LOCATION_CARD(location).linked_by[i]);
}

s32 CanAttackDirectly(s32 player, s32 location) {
    s32 card = LOCATION_CARD(location).card;
    s32 i;
    if (CountMonsters(1 - player) == 0) {
        if (card_number_to_id[card] == CARD_ZOMBYRA_THE_DARK) return 0;
        if (CountLinkedCardsNamed(location, CARD_MAGICAL_SCIENTIST, 1, MASK_BIT(CARD_LINK_THIS_TURN)))
            return 0;
        return 1;
    }
    switch (card_number_to_id[card]) {
        case CARD_MYSTIC_LAMP:
        case CARD_LEGHUL:
        case CARD_OOGUCHI:
        case CARD_JINZO_7:
        case CARD_RAINBOW_FLOWER:
        case CARD_QUEENS_DOUBLE:
        case CARD_ORD_5042:
        case CARD_SERVANT_OF_CATABOLISM:
        case CARD_INABA_WHITE_RABBIT:
        case CARD_ORD_5527:
        case CARD_ORD_5528:
        case CARD_RAGING_FLAME_SPRITE:
            return 1;
        case CARD_GEAR_GOLEM_THE_MOVING_FORTRESS:
            if (TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT)) return 1;
            break;
        case CARD_ALLIGATORS_SWORD_DRAGON:
            if (HasNoLightDarkOrWindMonster(1 - player)) return 1;
            break;
        case CARD_DRILLAGO:
            if (HasOnlyStrongFaceUpMonsters(1 - player)) return 1;
            break;
        case CARD_BLACK_TYRANNO:
            if (HasOnlyDefenseMonsters(1 - player)) return 1;
            break;
        case CARD_AMPHIBIOUS_BUGROTH_MK_3:
            if (IsUmiInEffect()) return 1;
            break;
        case CARD_SHADOWSLAYER:
            if (OpponentHasOnlyDefenders(player)) return 1;
            break;
    }
    switch (GetToonClass(LOCATION_CARD(location).card)) {
        case 1:
        case 2:
            if (!HasFaceUpToonMonster(1 - player)) return 1;
            break;
        case 3:
            if (CountCardInZones(CARD_TOON_WORLD, LOCATION_NONE, 1 << player, ZONE_MASK_SPELL_TRAP,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1) &&
                !HasFaceUpToonMonster(1 - player))
                return 1;
            break;
    }
    for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
        s32 linked = LinkedCard(location, i);
        s32 kind = LinkKind(location, i);
        switch (kind) {
            case CARD_LINK_EQUIP: {
                enum CardId id = card_number_to_id[LOCATION_CARD(linked).card];
                if (id == CARD_ORD_5725) return 1;
            } break;
            case CARD_LINK_THIS_TURN: {
                enum CardId id = card_number_to_id[LOCATION_CARD(linked).card];
                if (id == CARD_OVERPOWERING_EYE) return 1;
            } break;
        }
    }
    return 0;
}
