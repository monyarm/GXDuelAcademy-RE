#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

/* never called and does nothing: at each player's first Spell or Trap that is one of these Equip Spells it
   only reads the equipped monster's ATK (the name is a guess) */
s32 CheckEquipSpells(void) {
    s32 player, zone;
    s32 atk = 0; /* never used */

    for (player = 0; player < 2; player++)
        for (zone = ZONE_SPELL_TRAP; zone <= ZONE_FIELD; zone++) {
            s32 location = DUEL_FIELD->select.field[player][zone];

            if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))) {
                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_LEGENDARY_SWORD:
                    case CARD_SWORD_OF_DARK_DESTRUCTION:
                    case CARD_DARK_ENERGY:
                    case CARD_LASER_CANNON_ARMOR:
                    case CARD_INSECT_ARMOR_WITH_LASER_CANNON:
                    case CARD_ELFS_LIGHT:
                    case CARD_BEAST_FANGS:
                    case CARD_STEEL_SHELL:
                    case CARD_VILE_GERMS:
                    case CARD_SILVER_BOW_AND_ARROW:
                    case CARD_DRAGON_TREASURE:
                    case CARD_ELECTRO_WHIP:
                    case CARD_CYBER_SHIELD:
                    case CARD_MYSTICAL_MOON:
                    case CARD_VIOLET_CRYSTAL:
                    case CARD_BOOK_OF_SECRET_ARTS:
                    case CARD_INVIGORATION:
                    case CARD_MACHINE_CONVERSION_FACTORY:
                    case CARD_RAISE_BODY_HEAT:
                    case CARD_FOLLOW_WIND:
                    case CARD_POWER_OF_KAISHIN:
                    case CARD_ORD_4658:
                    case CARD_SALAMANDRA:
                    case CARD_BRIGHT_CASTLE:
                    case CARD_ORD_4806:
                    case CARD_BURNING_SPEAR:
                    case CARD_GUST_FAN:
                    case CARD_ORD_4877:
                    case CARD_ORD_4878:
                    case CARD_SNATCH_STEAL:
                    case CARD_ORD_5010:
                    case CARD_LIGHTNING_BLADE:
                    case CARD_CYCLON_LASER:
                    case CARD_ORD_5279:
                    case CARD_CESTUS_OF_DAGLA:
                        atk = LOCATION_CARD(location).link_target;
                        atk = Duelist[LOCATION_U8_PLAYER(atk)].cards[atk].atk;
                }
                break;
            }
        }
    return 1;
}
