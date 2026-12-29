#include "global.h"
#include "card_ids.h"
#include "card_predicates/trap_monster_cases.inc"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
s32 GetCardLocationAtSlot(u32 player, u32 zone, u32 index);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
void InflictDamage(u32 player, u32 amount);

/* player's monster at `location` destroyed one with the given ATK and DEF in battle and sent it to the Graveyard:
   the effects of monsters that wait for that, and Legendary Black Belt */
void TriggerBattleDestroyEffects(s32 player, s32 location, s32 destroyed, s32 atk, s32 def) {
    s32 i;

    if (PLACE_ZONE(LOCATION_CARD(destroyed).zone) != ZONE_GRAVEYARD) return;
    switch (card_number_to_id[LOCATION_CARD(destroyed).card]) {
        TRAP_MONSTER_CASES
        return;
    }
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_INFERNO:
        case CARD_GUARDIAN_ANGEL_JOAN:
        case CARD_KA_2_DES_SCISSORS:
        case CARD_NEEDLE_BURROWER:
        case CARD_INFERNO_HAMMER:
        case CARD_EMES_THE_INFINITY:
        case CARD_ABSORBING_KID_FROM_THE_SKY:
            TriggerCardEffectEventAtLocation(
                EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_DAMAGE_STEP, ORIGIN_MONSTER, location),
                HALVES((u16)destroyed, atk));
            break;
        case CARD_ELEMENTAL_HERO_FLAME_WINGMAN:
        case CARD_ELEMENTAL_HERO_SHINING_FLARE_WINGMAN:
            if (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_MONSTER)
                TriggerCardEffectEventAtLocation(
                    EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_DAMAGE_STEP, ORIGIN_MONSTER, location),
                    HALVES((u16)destroyed, atk));
            break;
        case CARD_MONK_FIGHTER:
        case CARD_MASTER_MONK:
        case CARD_CHU_SKE_THE_MOUSE_FIGHTER:
            if (CountLinkedCardsNamed(location, CARD_LEGENDARY_BLACK_BELT, 1, MASK_BIT(CARD_LINK_EQUIP)) >
                0) {
                for (i = 0; i < 5; i++) {
                    s32 belt = GetCardLocationAtSlot(player, ZONE_SPELL_TRAP, i);

                    if (belt != LOCATION_NONE &&
                        card_number_to_id[LOCATION_CARD(belt).card] == CARD_LEGENDARY_BLACK_BELT) {
                        QueueActionParams(PLAYER_ACTION(player, ACTION_HIGHLIGHT_CARD), (u16)belt, 1);
                        break;
                    }
                }
                InflictDamage(1 - player, def);
            }
            break;
    }
}
