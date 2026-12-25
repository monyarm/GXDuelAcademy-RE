#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

/* the Spiritual Art cards: what each takes as the tribute */
#define SPIRITUAL_ARTS(X)                                             \
    X(CARD_SPIRITUAL_EARTH_ART_KUROGANE, ATTR_EARTH, attr_name_earth) \
    X(CARD_SPIRITUAL_WATER_ART_AOI, ATTR_WATER, attr_name_water)      \
    X(CARD_SPIRITUAL_FIRE_ART_KURENAI, ATTR_FIRE, attr_name_fire)     \
    X(CARD_SPIRITUAL_WIND_ART_MIYABI, ATTR_WIND, attr_name_wind)

#define ASK_FOR_ATTRIBUTE(card, attribute, name)                                 \
    case card:                                                                   \
        ReplaceStringInTemplate2(text, str_select_5_s_7_monster_to_offer, name); \
        break;

#define REQUIRE_ATTRIBUTE(card, attribute, name)                      \
    case card:                                                        \
        if (!(u16)CardHasAttribute(location, attribute)) allowed = 0; \
        break;

s32 CostTributeAttribute(struct CardEffectArgs *args) {
    char text[256];
    if (EffectContext.cost_step == 0) {
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) { SPIRITUAL_ARTS(ASK_FOR_ATTRIBUTE) }
        AskQuestion(text);
        EffectContext.cost_step++;
    } else if (PickFieldLocation(PICK_MONSTER)) {
        u32 location = DUEL_FIELD->select.picked_location;
        u16 allowed = CanTributeCard(location, TRIBUTE_FOR_EFFECT, args->location);
        switch (card_number_to_id[LOCATION_CARD(args->location).card]) { SPIRITUAL_ARTS(REQUIRE_ATTRIBUTE) }
        if (allowed) {
            u16 tribute;
            switch (card_number_to_id[LOCATION_CARD(args->location).card]) {
                case CARD_SPIRITUAL_EARTH_ART_KUROGANE:
                    args->target_count = 0;
                    AddEffectTarget(args, location);
                    break;
                case CARD_SPIRITUAL_FIRE_ART_KURENAI:
                    args->target_count = 0;
                    AddEffectTargetU16(args, GetOriginalAtk(location));
                    break;
            }
            QueueActionParam(PLAYER_ACTION(args->player, ACTION_REFRESH_SELECTED_CARD), tribute = location);
            TributeCard(args->player, tribute, args->location);
            return 1;
        }
        PlaySfx(SOUND_ERROR);
    }
    return 0;
}
