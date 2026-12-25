#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/debug.h"
#include "game/duel.h"
#include "game/textbox.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/DuelEngine.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/ScreenWork.h"

u16 ValidateTargetListStrict(u8 monster, u8 *materials, s32 count);
u16 ValidateTargetListStrictCond(u8 monster, u8 *materials, s32 count);
s32 CoversFourElements(const u8 *locations, s32 count);
void ReplaceStringInTemplate2(char *out, const char *text, const char *replacement);
const char *GetCardNameFromOrdId(u32 card);
extern struct TextBox CardListTextBox;

static inline u16 CardIdAt(u8 location) {
    return card_number_to_id[LOCATION_U8_CARD(location).card];
}

s32 CheckChosenFusionMaterials(void) {
    char message[512];
    char part[256];
    struct CardListHalf *list = CardListData.lists;
    s32 count = 0;
    u16 valid;
    u16 location;
    s32 i;

    for (i = 0; i < list->count; i++) {
        struct CardListEntry entry = list->entries[i];

        if (entry.mark != 0) message[count++] = entry.location;
    }
    location = EffectContext.listing_location;
    switch (CardIdAt(location)) {
        case CARD_POLYMERIZATION:
        case CARD_ORD_4867:
        case CARD_FUSION_GATE:
        case CARD_POWER_BOND:
        case CARD_MIRACLE_FUSION:
        case CARD_DRAGONS_MIRROR:
            break;
        default:
            location = EffectContext.respond_to[0].location;
            if (DuelEngine.cost_asked && DuelEngine.cost_step != 0) location = DuelEngine.effect.location;
            if (CardIdAt(location) != CARD_ELEMENTAL_BURST)
                ASSERT_FAILED(str_duel_visual_list_d_list_selcard_c, 342);
            break;
    }
    switch (CardIdAt(location)) {
        case CARD_POLYMERIZATION:
        case CARD_ORD_4867:
        case CARD_FUSION_GATE:
        case CARD_POWER_BOND:
            valid = ValidateTargetListStrict(EffectContext.monster_to_summon, (u8 *)message, count);
            break;
        case CARD_MIRACLE_FUSION:
        case CARD_DRAGONS_MIRROR:
            valid = ValidateTargetListStrictCond(EffectContext.monster_to_summon, (u8 *)message, count);
            break;
        case CARD_ELEMENTAL_BURST:
            valid = CoversFourElements((u8 *)message, count);
            break;
        default:
            ASSERT_FAILED(str_duel_visual_list_d_list_selcard_c, 364);
            break;
    }
    if (!valid) {
        switch (card_number_to_id[LOCATION_U8_CARD(location).card]) {
            case CARD_POLYMERIZATION:
            case CARD_ORD_4867:
            case CARD_FUSION_GATE:
            case CARD_POWER_BOND:
            case CARD_MIRACLE_FUSION:
            case CARD_DRAGONS_MIRROR:
                ReplaceStringInTemplate2(
                    message, str_incorrect_fusion_material_for_5_s_7_sele,
                    GetCardNameFromOrdId(LOCATION_CARD(EffectContext.monster_to_summon).card));
                break;
            case CARD_ELEMENTAL_BURST:
                ReplaceStringInTemplate2(message, str_you_did_not_correctly_pay_the_activation,
                                         GetCardNameFromOrdId(LOCATION_U8_CARD(location).card));
                ReplaceStringInTemplate2(part, message, attr_name_wind);
                ReplaceStringInTemplate2(message, part, attr_name_water);
                ReplaceStringInTemplate2(part, message, attr_name_fire);
                ReplaceStringInTemplate2(message, part, attr_name_earth);
                break;
        }
        InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, 0);
        ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, message);
        CardListScreen.text_box_shown = 1;
        return 0;
    }
    return 1;
}
