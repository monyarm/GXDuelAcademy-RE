#include "global.h"
#include "card_ids.h"
#include "card_predicates/harpie_lady_cases.inc"
#include "card_predicates/named_dark_magician_cases.inc"
#include "card_predicates/ninja_cases.inc"
#include "card_types.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

/* Whether the equip card args->location may equip the monster target: each Equip Spell's restriction */
s32 CanTargetEquip(struct CardEffectArgs *args, u16 target) {
    s32 equip = LOCATION_CARD(args->location).card;
    u16 card = LOCATION_CARD(target).card;
    s32 player = LOCATION_PLAYER(LOCATION_CARD(target).zone);
    if (LOCATION_SLOT(LOCATION_CARD(target).zone) != ZONE_MONSTER) return 0;
    if (!LOCATION_CARD(target).face_up) return 0;
    switch (card_number_to_id[equip]) {
        case CARD_LEGENDARY_SWORD:
        case CARD_ORD_5010 /* cut: Sword Of Dragon's Soul */:
        case CARD_LIGHTNING_BLADE:
        case CARD_ORD_5279 /* cut: Dragonic Attack */:
        case CARD_ORD_5388 /* cut: Fusion Sword Murasame Blade */:
            return LOCATION_CARD(target).race == TYPE_WARRIOR;
        case CARD_LASER_CANNON_ARMOR:
        case CARD_INSECT_ARMOR_WITH_LASER_CANNON:
            return LOCATION_CARD(target).race == TYPE_INSECT;
        case CARD_MACHINE_CONVERSION_FACTORY:
        case CARD_ORD_4806 /* cut: 7 Completed */:
            return LOCATION_CARD(target).race == TYPE_MACHINE;
        case CARD_ORD_4877 /* cut: Germ Infection */:
        case CARD_ORD_4878 /* cut: Paralyzing Potion */:
            return LOCATION_CARD(target).race != TYPE_MACHINE;
        case CARD_SILVER_BOW_AND_ARROW:
        case CARD_CESTUS_OF_DAGLA:
            return LOCATION_CARD(target).race == TYPE_FAIRY;
        case CARD_RAISE_BODY_HEAT:
            return LOCATION_CARD(target).race == TYPE_DINOSAUR;
        case CARD_POWER_OF_KAISHIN:
            return LOCATION_CARD(target).race == TYPE_AQUA;
        case CARD_ELECTRO_WHIP:
            return LOCATION_CARD(target).race == TYPE_THUNDER;
        case CARD_BOOK_OF_SECRET_ARTS:
            return LOCATION_CARD(target).race == TYPE_SPELLCASTER;
        case CARD_DRAGON_TREASURE:
            return LOCATION_CARD(target).race == TYPE_DRAGON;
        case CARD_FOLLOW_WIND:
            return LOCATION_CARD(target).race == TYPE_WINGED_BEAST;
        case CARD_VILE_GERMS:
            return LOCATION_CARD(target).race == TYPE_PLANT;
        case CARD_MYSTICAL_MOON:
            return LOCATION_CARD(target).race == TYPE_BEAST_WARRIOR;
        case CARD_VIOLET_CRYSTAL:
            return LOCATION_CARD(target).race == TYPE_ZOMBIE;
        case CARD_BEAST_FANGS:
            return LOCATION_CARD(target).race == TYPE_BEAST;
        case CARD_DARK_ENERGY:
            return LOCATION_CARD(target).race == TYPE_FIEND;
        case CARD_ORD_5838 /* cut: Wild Nature's Release */:
            switch ((s32)LOCATION_CARD(target).race) {
                case TYPE_BEAST:
                case TYPE_BEAST_WARRIOR:
                    return 1;
            }
            return 0;
        case CARD_STEEL_SHELL:
            return (u16)CardHasAttribute(target, ATTR_WATER);
        case CARD_INVIGORATION:
            return (u16)CardHasAttribute(target, ATTR_EARTH);
        case CARD_SALAMANDRA:
        case CARD_BURNING_SPEAR:
            return (u16)CardHasAttribute(target, ATTR_FIRE);
        case CARD_ELFS_LIGHT:
        case CARD_BRIGHT_CASTLE:
            return (u16)CardHasAttribute(target, ATTR_LIGHT);
        case CARD_GUST_FAN:
            return (u16)CardHasAttribute(target, ATTR_WIND);
        case CARD_SWORD_OF_DARK_DESTRUCTION:
            return (u16)CardHasAttribute(target, ATTR_DARK);
        case CARD_ORD_4078 /* cut: Cocoon Of Evolution */:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            if (card_number_to_id[card] != CARD_ORD_4284 /* cut: Petit Moth */ || args->player != player)
                return 0;
            return 1;
        case CARD_CYBER_SHIELD:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            switch (card_number_to_id[card]) {
                HARPIE_LADY_CASES
                return 1;
            }
            return 0;
        case CARD_ORD_4658 /* cut: Magical Labyrinth */:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            switch (card_number_to_id[card]) {
                case CARD_ORD_4372 /* cut: Labyrinth Wall */:
                    return 1;
            }
            return 0;
        case CARD_DARK_MAGICIANS_TOME_OF_BLACK_MAGIC:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            switch (card_number_to_id[card]) {
                NAMED_DARK_MAGICIAN_CASES
                case CARD_DARK_MAGICIAN_GIRL:
                    return 1;
            }
            return 0;
        case CARD_CYCLON_LASER:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            switch (card_number_to_id[card]) {
                case CARD_GRADIUS:
                    return 1;
            }
            return 0;
        case CARD_FUHMA_SHURIKEN:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            switch (card_number_to_id[card]) {
                NINJA_CASES
                return 1;
            }
            return 0;
        case CARD_FUSION_WEAPON:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            if (IsFusionMonster(card) && LOCATION_CARD(target).level <= 6u) return 1;
            return 0;
        case CARD_RITUAL_WEAPON:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            if (IsRitualMonster(card) && LOCATION_CARD(target).level <= 6u) return 1;
            return 0;
        case CARD_LEGENDARY_BLACK_BELT:
            if (IS_TOKEN_SLOT(LOCATION_SLOT(target))) return 0;
            if (player != args->player) return 0;
            switch (card_number_to_id[card]) {
                case CARD_CHU_SKE_THE_MOUSE_FIGHTER:
                case CARD_MONK_FIGHTER:
                case CARD_MASTER_MONK:
                    return 1;
            }
            return 0;
        case CARD_ORD_4657 /* cut: Kunai With Chain */:
        case CARD_ORD_4888 /* cut: Ring Of Magnetism */:
            return args->player == player;
        case CARD_LIMITER_REMOVAL:
            if (LOCATION_CARD(target).race != TYPE_MACHINE || args->player != player) return 0;
            return 1;
        case CARD_DEMOTION:
            if (LOCATION_CARD(target).level <= 1u) return 0;
            return 1;
        case CARD_ORD_5534 /* cut: Buster Rancher */:
            return (u32)LOCATION_CARD(target).atk <= 1000;
        case CARD_SNATCH_STEAL:
            if (args->player != player && card_number_to_id[card] != CARD_MATAZA_THE_ZAPPER) return 1;
            return 0;
        case CARD_AXE_OF_DESPAIR:
        case CARD_BLACK_PENDANT:
        case CARD_HORN_OF_LIGHT:
        case CARD_HORN_OF_THE_UNICORN:
        case CARD_MALEVOLENT_NUZZLER:
        case CARD_MEGAMORPH:
        case CARD_METALMORPH:
        case CARD_SWORD_OF_DEEP_SEATED:
        case CARD_ORD_4890 /* cut: Stim Dash Pack */:
        case CARD_ORD_5098 /* cut: The Mask Of Remnants */:
        case CARD_MASK_OF_THE_ACCURSED:
        case CARD_MASK_OF_BRUTALITY:
        case CARD_FAIRY_METEOR_CRUSH:
        case CARD_SCROLL_OF_BEWITCHMENT:
        case CARD_UNITED_WE_STAND:
        case CARD_MAGE_POWER:
        case CARD_ORD_5277 /* cut: Ekibyo Drakmord */:
        case CARD_ORD_5386 /* cut: Heart Of Clear Water */:
        case CARD_ORD_5389 /* cut: Smoke Grenade Of The Thief */:
        case CARD_BIG_BANG_SHOT:
        case CARD_ORD_5724 /* cut: Butterfly Dagger Dash Elma */:
        case CARD_ORD_5725 /* cut: Shooting Star Bow Dash Ceal */:
        case CARD_ORD_5726 /* cut: Gravity Axe Dash Grarl */:
        case CARD_ORD_5727 /* cut: Wicked Dash Breaking Flamberge Dash Baou */:
        case CARD_ORD_5728 /* cut: Rod Of Silence Dash Kay Apostrophe Est */:
        case CARD_ORD_5729 /* cut: Twin Swords Of Flashing Light Dash Tryce */:
        case CARD_ROD_OF_THE_MINDS_EYE:
            return 1;
        case CARD_PREMATURE_BURIAL:
        case CARD_AUTONOMOUS_ACTION_UNIT:
        case CARD_FULFILLMENT_OF_THE_CONTRACT:
        case CARD_RE_FUSION:
            return 0;
    }
    return 0;
}
