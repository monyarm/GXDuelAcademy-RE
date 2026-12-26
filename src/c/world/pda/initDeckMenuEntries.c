#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void LoadDeckMenuIcons(void);
void LoadPdaDeckMenuButton(u32 entry);

/* sets up the menu's entries: the second only while a card can still be added */
void InitDeckMenuEntries(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    s32 i;

    CardListScreen.menu_entries = 5;
    for (i = 0; i < list->count; i++) {
        struct CardListEntry *entry = &list->entries[i];

        if (entry->location > entry->mark) {
            CardListScreen.menu_entries |= 2;
            break;
        }
    }
    if (!HAS_BIT(CardListScreen.menu_entries, CardListScreen.menu_entry)) {
        for (i = 0; i < 3; i++) {
            if (HAS_BIT(CardListScreen.menu_entries, i)) {
                CardListScreen.menu_entry = i;
                break;
            }
        }
    }
    LoadDeckMenuIcons();
    LoadPdaDeckMenuButton(CardListScreen.menu_entry);
}
