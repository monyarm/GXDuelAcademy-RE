#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

void PlaySfx(enum Sound);
void InitDeckMenuEntries(void);
void PlaceDeckMenuCursor(void);
void DrawListMenuBox(u32 width);
u32 GetPreviousShownMenuEntry(void);
u32 GetNextShownMenuEntry(void);
void LoadPdaDeckMenuButton(u32 entry);
void RemoveMissingCopiesFromDeck(void);

#define BOX_WIDTH 8

/* the menu of the trunk's list; 1 when the player leaves the list */
s32 RunTrunkDeckMenu(void) {
    switch (CardListScreen.box_step) {
        case 0:
            InitDeckMenuEntries();
            CardListScreen.box_frame = 0;
            CardListScreen.box_step = 1;
            break;
        case 1:
            if (CardListScreen.box_frame > (u32)BOX_WIDTH) {
                CardListScreen.box_step = 2;
                CardListScreen.box_frame = 0;
                PlaceDeckMenuCursor();
            } else DrawListMenuBox(CardListScreen.box_frame++);
            break;
        case 2:
            if (SysState.keys_pressed & KEY_LEFT) {
                CardListScreen.menu_entry = GetPreviousShownMenuEntry();
                LoadPdaDeckMenuButton(CardListScreen.menu_entry);
                PlaySfx(SOUND_CURSOR);
            }
            if (SysState.keys_pressed & KEY_RIGHT) {
                CardListScreen.menu_entry = GetNextShownMenuEntry();
                LoadPdaDeckMenuButton(CardListScreen.menu_entry);
                PlaySfx(SOUND_CURSOR);
            }
            if (SysState.keys_pressed & KEY_A) {
                TrunkScreen.menu_choice = CardListScreen.menu_entry;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 3;
            } else if (SysState.keys_pressed & KEY_B) {
                TrunkScreen.menu_choice = TRUNK_MENU_CANCELLED;
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 3;
            }
            PlaceDeckMenuCursor();
            break;
        case 3:
            if (CardListScreen.box_frame > (u32)BOX_WIDTH) {
                CardListScreen.box_frame = 0;
                CardListScreen.box_step = 4;
            } else {
                DrawListMenuBox(BOX_WIDTH - CardListScreen.box_frame);
                CardListScreen.box_frame++;
            }
            break;
        case 4:
            CardListScreen.box_step = 0;
            switch (TrunkScreen.menu_choice) {
                case TRUNK_MENU_EDIT_DECK:
                    TrunkScreen.step = LIST_MODE_DECK_EDITOR;
                    PlaySfx(SOUND_CONFIRM);
                    break;
                case TRUNK_MENU_LEAVE:
                    PlaySfx(SOUND_CANCEL);
                    return 1;
                case TRUNK_MENU_REMOVE_MISSING:
                    RemoveMissingCopiesFromDeck();
                    TrunkScreen.step = LIST_MODE_CARDS;
                    PlaySfx(SOUND_CONFIRM);
                    break;
                default:
                    TrunkScreen.step = LIST_MODE_CARDS;
                    PlaySfx(SOUND_CANCEL);
                    break;
            }
            break;
    }
    return 0;
}
