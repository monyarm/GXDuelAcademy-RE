#include "global.h"
#include "game/card_list.h"
#include "structs/TrunkScreen.h"

void LoadDeckMenuIcons(void);
void LoadPdaDeckMenuButton(u32 entry);

/* the deck has copies the trunk no longer has: the menu offers to remove them */
void InitDeckMenuEntries(void) {
    struct CardListHalf *list = &CardListData.lists[0];
    s32 i;

    CardListScreen.menu_entries = MASK_BIT(TRUNK_MENU_EDIT_DECK) | MASK_BIT(TRUNK_MENU_LEAVE);
    for (i = 0; i < list->count; i++) {
        struct CardListEntry *entry = &list->entries[i];

        if (entry->location > entry->mark) {
            SHOW_MENU_ENTRY(TRUNK_MENU_REMOVE_MISSING);
            break;
        }
    }
    if (!HAS_BIT(CardListScreen.menu_entries, CardListScreen.menu_entry)) {
        for (i = 0; i <= TRUNK_MENU_LEAVE; i++) {
            if (HAS_BIT(CardListScreen.menu_entries, i)) {
                CardListScreen.menu_entry = i;
                break;
            }
        }
    }
    LoadDeckMenuIcons();
    LoadPdaDeckMenuButton(CardListScreen.menu_entry);
}
