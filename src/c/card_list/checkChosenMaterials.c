#include "global.h"
#include "game/gfx.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "structs/ScreenWork.h"

u32 F_0805A25C(u8 monster, u8 *materials, s32 count);
void ReplaceStringInTemplate2(char *out, const char *text, const char *replacement);
const char *GetCardNameFromOrdId(u32 card);
void InitTextBox(void *box, void *canvas, u32 size, u32 a3, u32 a4);
void ShowTextBoxFitted(u32 place, u32 a1, const char *text);
extern u8 CardListTextBox[];

/* checks the materials marked in the list for the Fusion or Ritual Monster to summon; returns 1 if they are right, else
   shows what is wrong */
s32 CheckChosenMaterials(void) {
    char message[512];
    struct CardListHalf *list = CardListData.lists;
    s32 count = 0;
    s32 i;

    for (i = 0; i < list->count; i++) {
        struct CardListEntry entry = list->entries[i];

        if (entry.unk_0_19 != 0) message[count++] = entry.location;
    }
    CardListScreen.text_box_shown = 0;
    switch ((s32)F_0805A25C(EffectContext.unk_808, (u8 *)message, count)) {
        case 2:
        case 3:
            ReplaceStringInTemplate2(message, str_you_have_not_selected_the_correct_offeri_2,
                                     GetCardNameFromOrdId(LOCATION_CARD(EffectContext.unk_808).card));
            CardListScreen.text_box_shown = 1;
            break;
        case 4:
            ReplaceStringInTemplate2(message, str_you_did_not_select_a_correct_offering_to,
                                     GetCardNameFromOrdId(LOCATION_CARD(EffectContext.unk_808).card));
            CardListScreen.text_box_shown = 1;
            break;
        case 1:
            ReplaceStringInTemplate2(message, str_you_have_not_selected_the_correct_offeri,
                                     GetCardNameFromOrdId(LOCATION_CARD(EffectContext.unk_808).card));
            CardListScreen.text_box_shown = 1;
            break;
    }
    if (CardListScreen.text_box_shown) {
        InitTextBox(CardListTextBox, &ScreenWork, 0x120, 5, 0);
        ShowTextBoxFitted(SCREEN_POSITION(20, 10), 0, message);
        return 0;
    }
    return 1;
}
