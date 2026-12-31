#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"

#define TARGET_CARD   LOCATION_CARD(target->location).card
#define TARGET_NUMBER card_number_to_id[TARGET_CARD]
#define TARGET_STATS  card_stats[TARGET_CARD]

s32 IsFlipEffectMonster(u16 card);

/* The opponent activated the card `target`: does this card answer that one? */
s32 ConditionOnActivation(struct CardEffectArgs *args, struct CardEffectArgs *target) {
    if (!target) return 0;
    if (target->player == args->player) return 0;
    switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
        case CARD_WHITE_HOLE:
            if (!target) return 0;
            return TARGET_NUMBER == CARD_DARK_HOLE;
        case CARD_CALL_OF_THE_GRAVE:
            if (!target) return 0;
            return TARGET_NUMBER == CARD_MONSTER_REBORN;
        case CARD_ANTI_RAIGEKI:
            if (!target) return 0;
            return TARGET_NUMBER == CARD_RAIGEKI;
        case CARD_GRYPHON_WING:
            if (!target) return 0;
            return TARGET_NUMBER == CARD_HARPIES_FEATHER_DUSTER;
        case CARD_ORD_4826: /* Spells that change life points or hands */
            if (!target) return 0;
            switch (TARGET_NUMBER) {
                case CARD_MOOYAN_CURRY:
                case CARD_RED_MEDICINE:
                case CARD_GOBLINS_SECRET_REMEDY:
                case CARD_SOUL_OF_THE_PURE:
                case CARD_DIAN_KETO_THE_CURE_MASTER:
                case CARD_SPARKS:
                case CARD_HINOTAMA:
                case CARD_FINAL_FLAME:
                case CARD_OOKAZI:
                case CARD_GRACEFUL_CHARITY:
                case CARD_BLUE_MEDICINE:
                case CARD_RAIMEI:
                case CARD_POT_OF_GREED:
                case CARD_THE_CHEERFUL_COFFIN:
                case CARD_RESTRUCTER_REVOLUTION:
                case CARD_CONFISCATION:
                case CARD_DELINQUENT_DUO:
                case CARD_PAINFUL_CHOICE:
                    return 1;
            }
            return 0;
        case CARD_ROYAL_COMMAND:
            if (!target) return 0;
            if (IsFlipEffectMonster(TARGET_CARD)) return 1;
            return 0;
        case CARD_ORD_5263: /* Spells that work on one monster */
            if (!target) return 0;
            switch (TARGET_NUMBER) {
                case CARD_LEGENDARY_SWORD:
                case CARD_SWORD_OF_DARK_DESTRUCTION:
                case CARD_DARK_ENERGY:
                case CARD_AXE_OF_DESPAIR:
                case CARD_LASER_CANNON_ARMOR:
                case CARD_INSECT_ARMOR_WITH_LASER_CANNON:
                case CARD_ELFS_LIGHT:
                case CARD_BEAST_FANGS:
                case CARD_STEEL_SHELL:
                case CARD_VILE_GERMS:
                case CARD_BLACK_PENDANT:
                case CARD_SILVER_BOW_AND_ARROW:
                case CARD_HORN_OF_LIGHT:
                case CARD_HORN_OF_THE_UNICORN:
                case CARD_DRAGON_TREASURE:
                case CARD_ELECTRO_WHIP:
                case CARD_CYBER_SHIELD:
                case CARD_MYSTICAL_MOON:
                case CARD_STOP_DEFENSE:
                case CARD_MALEVOLENT_NUZZLER:
                case CARD_VIOLET_CRYSTAL:
                case CARD_BOOK_OF_SECRET_ARTS:
                case CARD_INVIGORATION:
                case CARD_MACHINE_CONVERSION_FACTORY:
                case CARD_RAISE_BODY_HEAT:
                case CARD_FOLLOW_WIND:
                case CARD_POWER_OF_KAISHIN:
                case CARD_ORD_4658:
                case CARD_SALAMANDRA:
                case CARD_MEGAMORPH:
                case CARD_ORD_4806:
                case CARD_MONSTER_REBORN:
                case CARD_BURNING_SPEAR:
                case CARD_GUST_FAN:
                case CARD_TRIBUTE_TO_THE_DOOMED:
                case CARD_CHANGE_OF_HEART:
                case CARD_SWORD_OF_DEEP_SEATED:
                case CARD_BLOCK_ATTACK:
                case CARD_ORD_4877:
                case CARD_ORD_4878:
                case CARD_ORD_4888:
                case CARD_ORD_4890:
                case CARD_SNATCH_STEAL:
                case CARD_ORD_4902:
                case CARD_RUSH_RECKLESSLY:
                case CARD_THE_RELIABLE_GUARDIAN:
                case CARD_NOBLEMAN_OF_CROSSOUT:
                case CARD_PREMATURE_BURIAL:
                case CARD_ORD_5010:
                case CARD_ORD_5099:
                case CARD_MASK_OF_THE_ACCURSED:
                case CARD_MASK_OF_BRUTALITY:
                case CARD_LIGHTNING_BLADE:
                case CARD_ORD_5118:
                case CARD_FAIRY_METEOR_CRUSH:
                case CARD_THOUSAND_KNIVES:
                case CARD_SCROLL_OF_BEWITCHMENT:
                case CARD_UNITED_WE_STAND:
                case CARD_MAGE_POWER:
                case CARD_OFFERINGS_TO_THE_DOOMED:
                case CARD_DARK_MAGICIANS_TOME_OF_BLACK_MAGIC:
                case CARD_CYCLON_LASER:
                case CARD_ORD_5277:
                case CARD_ORD_5279:
                case CARD_FUHMA_SHURIKEN:
                case CARD_RISING_ENERGY:
                    return 1;
            }
            return 0;
        case CARD_ORD_5441: /* cards that destroy a Spell or Trap Card */
            if (!target) return 0;
            switch (TARGET_NUMBER) {
                case CARD_REMOVE_TRAP:
                case CARD_DE_SPELL:
                case CARD_MYSTICAL_SPACE_TYPHOON:
                case CARD_ORD_4940:
                case CARD_ORD_4941:
                case CARD_DUST_TORNADO:
                    return 1;
            }
            return 0;
        case CARD_TRAP_JAMMER:
            if (!target) return 0;
            if (args->player != target->player && CARD_STATS_RACE(TARGET_STATS) == TYPE_TRAP &&
                DUEL_FIELD->select.phase == PHASE_BATTLE)
                return 1;
            break;
        case CARD_ARMOR_BREAK:
            if (!target) return 0;
            if (CARD_STATS_RACE(TARGET_STATS) != TYPE_SPELL) return 0;
            if (CARD_STATS_SUBTYPE(TARGET_STATS) != SUBTYPE_EQUIP) return 0;
            return 1;
        case CARD_SPELL_STOPPING_STATUTE:
            if (!target) return 0;
            if (args->player == target->player) return 0;
            if (CARD_STATS_RACE(TARGET_STATS) != TYPE_SPELL) return 0;
            if (CARD_STATS_SUBTYPE(TARGET_STATS) != SUBTYPE_CONTINUOUS) return 0;
            return 1;
        case CARD_ROYAL_SURRENDER:
            if (!target) return 0;
            if (args->player == target->player) return 0;
            if (CARD_STATS_RACE(TARGET_STATS) != TYPE_TRAP) return 0;
            if (CARD_STATS_SUBTYPE(TARGET_STATS) != SUBTYPE_CONTINUOUS) return 0;
            return 1;
    }
    return 0;
}
