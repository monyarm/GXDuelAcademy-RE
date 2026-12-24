#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "game/gfx.h"

u16 CheckChosenMaterials(void);
u16 F_0808919C(void);

/* confirms the choice in a list opened during a duel: hands over the entries that are marked; 0 when it is not enough */
s32 ConfirmListChoice(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    s32 single = 0;
    s32 i, count;

    switch (CardListParams.unk_8_0) {
        case 5:
            if (!CheckChosenMaterials()) {
                CardListScreen.mode = LIST_MODE_CARDS;
                return 0;
            }
            break;
        case 6:
            if (!F_0808919C()) {
                CardListScreen.mode = LIST_MODE_CARDS;
                return 0;
            }
        default:
            if (CardListParams.required_count == 1) single = 1;
            break;
    }
    if (single) {
        struct CardListEntry *entry = &list->entries[list->chosen];

        LoadDataInWordChuncks(CardListParams.chosen_entries, entry, 4);
        CardListParams.chosen_count = 1;
    } else {
        count = 0;
        switch (CardListParams.unk_8_0) {
            case 1:
            case 2:
            case 5:
            case 6:
                if (CardListParams.required_count > (u32)CardListParams.chosen_count) return 0;
                break;
            case 3:
                if (CardListParams.chosen_count == 0) return 0;
                break;
            case 4:
                break;
        }
        for (i = 0; i < list->count; i++) {
            struct CardListEntry *entry = &list->entries[i];

            if (entry->unk_0_19) LoadDataInWordChuncks(&CardListParams.chosen_entries[count++], entry, 4);
        }
        CardListParams.chosen_count = count;
    }
    return 1;
}
