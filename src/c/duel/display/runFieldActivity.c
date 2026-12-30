#include "global.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/FieldView.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

void StartFieldViewScroll(void);
void JumpFieldCursor(void);
u16 GetCursorPlace(void);
s32 GetCardAtPlace(u32 place);
s32 IsHandRevealed(s32 player);
s32 ShowCardText(u32 location);
s32 ChangeFieldLayout(u32 layout);
s32 ScrollFieldView(void);
s32 RunDuelMenu(void);
s32 RunPuzzleDuelMenu(void);

void RunFieldActivity(void) {
    u16 keys = SysState.keys_pressed;
    s32 active = 0;

    if ((!(DuelFieldState.flags & FIELD_MARKS_HIDDEN) && !PromptState.open &&
         DuelFieldState.flags & FIELD_CURSOR_SHOWN && !DuelState.screen_running) ||
        DuelState.looking_at_field) {
        active = 1;
    }
    switch (DuelFieldState.activity) {
        case FIELD_ACTIVITY_NONE:
            if (DuelFieldState.layout == 2) {
                StartFieldViewScroll();
                if (FieldView.moving) {
                    FieldView.step = 0;
                    DuelFieldState.activity = FIELD_ACTIVITY_SCROLL;
                    return;
                }
            }
            if (!active) return;
            if (keys & KEY_L && !(DuelFieldState.flags & FIELD_CURSOR_IN_MASK)) JumpFieldCursor();
            if (keys & KEY_R && !(keys & KEY_B) && !DuelState.screen_running && !PromptState.open) {
                DuelFieldState.activity = FIELD_ACTIVITY_R_PRESSED;
                return;
            }
            if (!(keys & KEY_START)) return;
            if (DuelState.looking_at_field) return;
            switch (SysState.duel_kind) {
                case DUEL_KIND_CHARACTER:
                case DUEL_KIND_EXAM:
                    DuelFieldState.activity = FIELD_ACTIVITY_DUEL_MENU;
                    break;
                case DUEL_KIND_POOL:
                    DuelFieldState.activity = FIELD_ACTIVITY_PUZZLE_MENU;
                    break;
            }
            DuelFieldState.scratch = 0;
            return;
        case FIELD_ACTIVITY_R_PRESSED:
            if ((SysState.duel_linked && ActionQueue.current.id & ACTION_PLAYER_1) ||
                DuelState.screen_running || PromptState.open) {
                DuelFieldState.activity = FIELD_ACTIVITY_NONE;
                return;
            }
            if (SysState.keys_released & KEY_R) {
                DuelFieldState.scratch = DuelFieldState.layout + 1;
                if (DuelFieldState.scratch > 2) DuelFieldState.scratch = 0;
                DuelFieldState.activity = FIELD_ACTIVITY_CHANGE_LAYOUT;
                return;
            }
            if (SysState.keys_held & KEY_R && SysState.repeat_timer > 10u) {
                u32 place = GetCursorPlace();
                s32 location = GetCardAtPlace(place);

                if (location != LOCATION_NONE) {
                    s32 shown = 0;

                    switch ((u16)PLACE_ZONE(place)) {
                        case ZONE_HAND:
                            if ((u16)(place & LOCATION_PLAYER_BIT)) {
                                if (IsHandRevealed(1)) shown = 1;
                                if (SysState.duel_kind == DUEL_KIND_POOL) shown = 1;
                                if (!shown) break;
                            }
                            DuelFieldState.text_location = location;
                            DuelFieldState.activity = FIELD_ACTIVITY_CARD_TEXT;
                            return;
                        case ZONE_MONSTER:
                        case ZONE_SPELL_TRAP:
                        case ZONE_FIELD:
                            if ((u16)(place & LOCATION_PLAYER_BIT)) {
                                if (LOCATION_CARD(location).face_up) shown = 1;
                                if (SysState.duel_kind == DUEL_KIND_POOL) shown = 1;
                                if (!shown) break;
                            }
                            DuelFieldState.text_location = location;
                            DuelFieldState.activity = FIELD_ACTIVITY_CARD_TEXT;
                            return;
                    }
                }
                DuelFieldState.activity = FIELD_ACTIVITY_NONE;
            }
            return;
        case FIELD_ACTIVITY_CARD_TEXT:
            if (ShowCardText(DuelFieldState.text_location)) DuelFieldState.activity = FIELD_ACTIVITY_NONE;
            return;
        case FIELD_ACTIVITY_CHANGE_LAYOUT:
            if (ChangeFieldLayout(DuelFieldState.scratch)) DuelFieldState.activity = FIELD_ACTIVITY_NONE;
            return;
        case FIELD_ACTIVITY_SCROLL:
            if (ScrollFieldView()) DuelFieldState.activity = FIELD_ACTIVITY_NONE;
            return;
        case FIELD_ACTIVITY_DUEL_MENU:
            if (RunDuelMenu()) DuelFieldState.activity = FIELD_ACTIVITY_NONE;
            return;
        case FIELD_ACTIVITY_PUZZLE_MENU:
            if (RunPuzzleDuelMenu()) DuelFieldState.activity = FIELD_ACTIVITY_NONE;
            return;
    }
}
