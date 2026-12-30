#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "tokens.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelCard.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

s32 CountMonsters(s32 player);
s32 CountMonstersOfType(u32 player, u32 type);
s32 CountOtherTributableMonsters(u32 player, u32 except, enum TributeFor tribute_for, u16 source);
u16 TestCardFlag(u32 player, u32 slot, u32 flag);
u16 TestCardFlagAt(u32 location, u32 flag);

/* also counts what the attack would cost its player (ResolveAttackDeclaration takes it) */
s32 CanMonsterAttack(s32 location) {
    s32 player = LOCATION_PLAYER(location);
    s32 slot = LOCATION_SLOT(location);
    s32 card = LOCATION_CARD(location).card;
    s32 controller = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    s32 zone = PLACE_ZONE(LOCATION_CARD(location).zone);
    s32 in_defense = LOCATION_CARD(location).defense_position;
    s32 face_up = LOCATION_CARD(location).face_up;
    u16 atk = LOCATION_CARD(location).atk;
    enum Type race = LOCATION_CARD(location).race;
    u32 level = LOCATION_CARD(location).level;
    s32 servants = 0;
    u32 cost = 0;
    s32 i, k;

    if (Duelist[controller].threatening_roar_active) return 0;
    if (IS_TOKEN_SLOT(slot) && LOCATION_CARD(location).card == TOKEN_TRICKY) return 0;
    if (zone != ZONE_MONSTER) return 0;
    if (controller != DUEL_FIELD->select.turn_player) return 0;
    if (!face_up) return 0;
    if (TestCardFlag(player, slot, CARD_FLAG_CANNOT_ATTACK)) return 0;
    switch (card_number_to_id[card]) {
        case CARD_TOTAL_DEFENSE_SHOGUN:
            in_defense = 0; /* attacks in Defense Position */
            break;
        case CARD_METAL_REFLECT_SLIME:
            return 0;
        case CARD_BLUE_EYES_WHITE_DRAGON:
            if (Duelist[controller].burst_stream_used) return 0;
            break;
        case CARD_RED_EYES_B_DRAGON:
            if (Duelist[controller].inferno_fire_blast_used) return 0;
            break;
    }
    if (in_defense) return 0;
    if (TestCardFlag(player, slot, CARD_FLAG_UNK_11)) return 0;
    if (TestCardFlag(player, slot, CARD_FLAG_NO_ATTACK_UNTIL_NEXT_TURN_ENDS)) return 0;
    if (TestCardFlag(player, slot, CARD_FLAG_NO_ATTACK_THIS_TURN)) return 0;
    if (LOCATION_CARD(location).attack_lock_turns) return 0;
    for (i = 0; i < LOCATION_CARD(location).linked_by_count; i++) {
        s32 linked = LOW_BYTE(LOCATION_CARD(location).linked_by[i]);
        u16 kind = MASK_BIT(LINK_KIND(LOCATION_CARD(location).linked_by[i]));

        if (!LOCATION_CARD(linked).face_up || TestCardFlagAt(linked, CARD_FLAG_NEGATED)) continue;
        switch (card_number_to_id[LOCATION_CARD(linked).card]) {
            case CARD_ORD_4878:
                if (kind == MASK_BIT(CARD_LINK_EQUIP) && race != TYPE_MACHINE) return 0;
                break;
            case CARD_MASK_OF_THE_ACCURSED:
                if (kind == MASK_BIT(CARD_LINK_EQUIP)) return 0;
                break;
            case CARD_SPELLBINDING_CIRCLE:
            case CARD_SHADOW_SPELL:
            case CARD_ORD_4736:
            case CARD_ORD_4746:
            case CARD_ORD_5277:
            case CARD_NIGHTMARE_WHEEL:
                if (kind == MASK_BIT(CARD_LINK_WHILE_ON_FIELD)) return 0;
                break;
            case CARD_MAGICAL_SCIENTIST:
                if (kind == MASK_BIT(CARD_LINK_THIS_TURN) && CountMonsters(OPPONENT(controller)) == 0)
                    return 0;
                break;
        }
    }
    for (i = 0; i < 2; i++) {
        for (k = 0; k < 11; k++) {
            u32 at = DUEL_FIELD->select.field[i][k];

            if (at == LOCATION_NONE || !LOCATION_U8_CARD(at).face_up || TestCardFlagAt(at, CARD_FLAG_NEGATED))
                continue;
            switch (card_number_to_id[LOCATION_U8_CARD(at).card]) {
                case CARD_SWORDS_OF_REVEALING_LIGHT:
                    if (i == OPPONENT(controller) && LOCATION_U8_CARD(at).turn_counter < 3) return 0;
                    break;
                case CARD_THOUSAND_EYES_RESTRICT:
                    if (at != location) return 0;
                    break;
                case CARD_INSECT_BARRIER:
                    if (i == OPPONENT(controller) && race == TYPE_INSECT) return 0;
                    break;
                case CARD_GRAVEKEEPERS_SERVANT:
                    servants++;
                    if (i == OPPONENT(controller) && Duelist[controller].deck_count < servants) return 0;
                    break;
                case CARD_TOLL:
                    cost += 500;
                    break;
                case CARD_MESSENGER_OF_PEACE:
                    if (atk >= 1500) return 0;
                    break;
                case CARD_NIGHTMARES_STEELCAGE:
                    if (LOCATION_U8_CARD(at).turn_counter < 2) return 0;
                    break;
                case CARD_GRAVITY_BIND:
                    if (level >= 4) return 0;
                    break;
                case CARD_GORA_TURTLE:
                    if (atk >= 1900) return 0;
                    break;
            }
        }
    }
    switch (card_number_to_id[card]) {
        case CARD_ZOMBYRA_THE_DARK:
            if (CountMonsters(OPPONENT(controller)) == 0) return 0;
            break;
        case CARD_CAVE_DRAGON:
            if (CountMonstersOfType(controller, TYPE_DRAGON) < 2) return 0;
            break;
    }
    if (!TestCardFlagAt(location, CARD_FLAG_ATTACK_DECLARED)) {
        switch (card_number_to_id[card]) {
            case CARD_MANGA_RYU_RAN:
            case CARD_TOON_MERMAID:
            case CARD_TOON_SUMMONED_SKULL:
            case CARD_BLUE_EYES_TOON_DRAGON:
                cost += 500;
                break;
            case CARD_DARK_ELF:
                cost += 1000;
                break;
            case CARD_PANTHER_WARRIOR:
            case CARD_INSECT_QUEEN:
                if (CountOtherTributableMonsters(controller, location, TRIBUTE_FOR_EFFECT, location) == 0)
                    return 0;
                break;
        }
        if (Duelist[controller].life_points < cost) return 0;
    }
    return 1;
}
