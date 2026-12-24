#include "global.h"
#include "structs/CardListData.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u8 ui_deck_buttons_filters[][0x300];
extern const u8 ui_deck_buttons_sort_order[][0x300];
extern const u8 ui_deck_buttons_menu[][0x300];
extern const u8 ui_deck_buttons_deck_parts[][0x300];
extern const u8 ui_deck_buttons_sort_keys[][0x300];

/* loads the tiles of a button of the card list, into the other of its two places */
void LoadListButton(u16 kind, u16 button) {
    const u8 *tiles;

    switch (kind) {
        case 0:
            tiles = ui_deck_buttons_filters[0];
            break;
        case 1:
            if (CardListData.screen == LIST_SCREEN_DUEL) {
                if (button <= 1) {
                    tiles = ui_deck_buttons_sort_order[0];
                    break;
                }
            } else if (button == 0) {
                if (CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR) {
                    if (CardListData.active_list == 0) button = 16;
                } else if (CardListData.active_list == 1) {
                    if (CardListScreen.related_shown) button = 19;
                    else button = 17;
                } else if (CardListScreen.related_shown) {
                    button = 18;
                } else if (CardListScreen.has_menu_halves && CardListScreen.lower_menu_half) {
                    button = 16;
                }
            }
            tiles = ui_deck_buttons_menu[0];
            break;
        case 2:
            tiles = ui_deck_buttons_deck_parts[0];
            break;
        case 3:
            tiles = ui_deck_buttons_sort_keys[0];
            if (button == 11) button = 10;
            break;
        default:
            return;
    }
    tiles += button * 768;
    CardListScreen.button_copy++;
    LoadTiles2D((u8 *)&OBJ_VRAM + ((u16)(CardListScreen.button_copy * 2) * 32 + 20) * 32, tiles, 12, 2);
}
