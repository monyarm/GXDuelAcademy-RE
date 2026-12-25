#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListParams.h"
#include "structs/CardListScreen.h"
#include "game/gfx.h"

u16 CheckChosenTributes(void);
u16 CheckChosenFusionMaterials(void);

/* confirms the choice in a list opened during a duel: hands over the entries that are marked; 0 when it is not enough */
s32 ConfirmListChoice(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    s32 single = 0;
    s32 i, count;

    switch (CardListParams.purpose) {
        case LIST_CHOOSE_TRIBUTES:
            if (!CheckChosenTributes()) {
                CardListScreen.mode = LIST_MODE_CARDS;
                return 0;
            }
            break;
        case LIST_CHOOSE_MATERIALS:
            if (!CheckChosenFusionMaterials()) {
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
        switch (CardListParams.purpose) {
            case LIST_CHOOSE:
            case LIST_CHOOSE_2:
            case LIST_CHOOSE_TRIBUTES:
            case LIST_CHOOSE_MATERIALS:
                if (CardListParams.required_count > (u32)CardListParams.chosen_count) return 0;
                break;
            case LIST_CHOOSE_SOME:
                if (CardListParams.chosen_count == 0) return 0;
                break;
            case LIST_CHOOSE_ANY:
                break;
        }
        for (i = 0; i < list->count; i++) {
            struct CardListEntry *entry = &list->entries[i];

            if (entry->mark) LoadDataInWordChuncks(&CardListParams.chosen_entries[count++], entry, 4);
        }
        CardListParams.chosen_count = count;
    }
    return 1;
}
