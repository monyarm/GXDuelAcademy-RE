#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

#ifdef REGION_JP
#define WATER_TEXT 0x379A
#define FIRE_TEXT  0x37A2
#define EARTH_TEXT 0x37AA
#define WIND_TEXT  0x37B2
#else
#define WATER_TEXT 0x35DC
#define FIRE_TEXT  0x35E2
#define EARTH_TEXT 0x35E8
#define WIND_TEXT  0x35EE
#endif
s32 CostTributeAttribute(struct CardEffectArgs *args) {
    char text[256];
    if (EffectContext.cost_step == 0) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_SPIRITUAL_EARTH_ART_KUROGANE:
                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer,
                                         str_select_5_s_7_monster_to_offer + EARTH_TEXT);
                break;
            case CARD_SPIRITUAL_WATER_ART_AOI:
                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer,
                                         str_select_5_s_7_monster_to_offer + WATER_TEXT);
                break;
            case CARD_SPIRITUAL_FIRE_ART_KURENAI:
                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer,
                                         str_select_5_s_7_monster_to_offer + FIRE_TEXT);
                break;
            case CARD_SPIRITUAL_WIND_ART_MIYABI:
                ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer,
                                         str_select_5_s_7_monster_to_offer + WIND_TEXT);
                break;
        }
        AskQuestion(text);
        EffectContext.cost_step++;
    } else if (PickFieldLocation(PICK_MONSTER)) {
        u32 location = DUEL_FIELD->select.picked_location;
        u16 allowed = CanTributeCard(location, 3, args->location);
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
            case CARD_SPIRITUAL_EARTH_ART_KUROGANE:
                if (!(u16)CardHasAttribute(location, ATTR_EARTH)) allowed = 0;
                break;
            case CARD_SPIRITUAL_WATER_ART_AOI:
                if (!(u16)CardHasAttribute(location, ATTR_WATER)) allowed = 0;
                break;
            case CARD_SPIRITUAL_FIRE_ART_KURENAI:
                if (!(u16)CardHasAttribute(location, ATTR_FIRE)) allowed = 0;
                break;
            case CARD_SPIRITUAL_WIND_ART_MIYABI:
                if (!(u16)CardHasAttribute(location, ATTR_WIND)) allowed = 0;
                break;
        }
        if (allowed) {
            u16 tribute;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_SPIRITUAL_EARTH_ART_KUROGANE:
                    CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args);
                    AddEffectTarget(args, location);
                    break;
                case CARD_SPIRITUAL_FIRE_ART_KURENAI:
                    CARD_EFFECT_ARGS_CLEAR_TARGET_COUNT(args);
                    AddEffectTargetU16(args, GetOriginalAtk(location));
                    break;
            }
            QueueActionParam(args->player ? 0x8001 : 1, tribute = location);
            TributeCard(args->player, tribute, args->location);
            return 1;
        }
        PlaySfx(3);
    }
    return 0;
}
