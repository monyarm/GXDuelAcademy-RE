#include "global.h"
#include "game/textbox.h"
#include "game/duel.h"
#include "game/ritual.h"
#include "strings/system_string.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/ScreenWork.h"

RitualCheck32 CheckChosenRitualTributes(u8 monster, u8 *materials, s32 count);
void ReplaceStringInTemplate2(char *out, const char *text, const char *replacement);
const char *GetCardNameFromOrdId(u32 card);
extern struct TextBox CardListTextBox;

/* 1 if the chosen entries are right for the Ritual Monster to summon, else shows what is wrong */
s32 CheckChosenTributes(void) {
    char message[512];
    struct CardListHalf *list = CardListData.lists;
    s32 count = 0;
    s32 i;

    for (i = 0; i < list->count; i++) {
        struct CardListEntry entry = list->entries[i];

        if (entry.mark != 0) message[count++] = entry.location;
    }
    CardListScreen.text_box_shown = 0;
    switch ((s32)CheckChosenRitualTributes(EffectContext.monster_to_summon, (u8 *)message, count)) {
        case RITUAL_LEVELS_TOO_HIGH:
        case RITUAL_TOO_MANY_TRIBUTES:
            ReplaceStringInTemplate2(
                message, str_you_have_not_selected_the_correct_offeri_2,
                GetCardNameFromOrdId(LOCATION_CARD(EffectContext.monster_to_summon).card));
            CardListScreen.text_box_shown = 1;
            break;
        case RITUAL_NO_FREE_ZONE:
            ReplaceStringInTemplate2(
                message, str_you_did_not_select_a_correct_offering_to,
                GetCardNameFromOrdId(LOCATION_CARD(EffectContext.monster_to_summon).card));
            CardListScreen.text_box_shown = 1;
            break;
        case RITUAL_LEVELS_TOO_LOW:
            ReplaceStringInTemplate2(
                message, str_you_have_not_selected_the_correct_offeri,
                GetCardNameFromOrdId(LOCATION_CARD(EffectContext.monster_to_summon).card));
            CardListScreen.text_box_shown = 1;
            break;
    }
    if (CardListScreen.text_box_shown) {
        InitTextBox(&CardListTextBox, &ScreenWork, 0x120, 5, 0);
        ShowTextBoxFitted(TEXT_BOX_SIZE(20, 10), 0, message);
        return 0;
    }
    return 1;
}
