#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/duelist_names.h"
#include "structs/DebugMenu.h"
#include "structs/SaveData.h"
#include "structs/StoryDuelRecord.h"
#include "structs/SysState.h"

void FastClearMemory(void *dst, u32 size);
void DrawDebugStoryDuel(s32 index);
void DrawDebugDuelistName(u32 duelist);
void DrawDebugCategory(u32 category);
void DrawOamString(s32 x, s32 y, const u8 *text);
void DrawObjDigits(s32 x, s32 y, s32 number);
s32 GetTimedDuelDraftNumber(s32 n);
s32 FindTimedDuel(u32 duel_number);
s32 GetDebugStoryDuelist(s32 index);
u32 StartDuel(enum DuelKind kind, u32 duel);
extern const u8 versus_text[];

#define LAST_STORY_DUEL 70
#define ROW_Y(row)      ((row) * 16 + 18)

/* what is chosen in the menu's current row */
#define VALUE DebugMenu.values[DebugMenu.row]

/* left and right change the current row's number by 1, L and R by 10 */
#define CHOOSE_NUMBER(limit)                                        \
    last = limit;                                                   \
    if (SysState.keys_pressed & KEY_RIGHT && VALUE < last) VALUE++; \
    if (SysState.keys_pressed & KEY_R) {                            \
        if (VALUE + 10 < last) VALUE += 10;                         \
        else VALUE = last;                                          \
    }                                                               \
    if (SysState.keys_pressed & KEY_LEFT && VALUE > first) VALUE--; \
    if (SysState.keys_pressed & KEY_L) {                            \
        if (VALUE > first + 10) VALUE -= 10;                        \
        else VALUE = first;                                         \
    }

/* the debug menu in step 0, the choice of a story duel and that duel in the next ones; 1 to leave the menu */
s32 RunDebugMenu(void) {
    s32 i;
    s32 value;
    s32 last;
    s32 first;

    switch (SysState.step_3) {
        case 1:
            FastClearMemory(BG_TILE_ADDRESS(1, 0x20), 0x5000);
            InitTextCanvas(32, 20);
            TextState.ascii = 0;
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            DrawText(33, 9, 1, str_debug_menu_title);
            DrawText(32, 8, 5, str_debug_menu_title);
            DrawText(16, 32, 7, str_debug_story_duel);
            CopyTextToBg(BG_TILE_ADDRESS(1, 0x20), 0);
            DrawDebugStoryDuel(DebugMenu.story_duel);
            SysState.step_3++;
            return 0;
        case 2:
            if (SysState.keys_pressed & KEY_B) {
                PlaySfx(SOUND_CANCEL);
                SysState.step_2 = 0;
                SysState.step_3 = 0;
                SysState.step_4 = 0;
                return 0;
            }
            if (SysState.keys_pressed & KEY_DOWN && DebugMenu.story_duel < LAST_STORY_DUEL) {
                DebugMenu.story_duel++;
                DrawDebugStoryDuel(DebugMenu.story_duel);
            }
            if (SysState.keys_pressed & KEY_UP && DebugMenu.story_duel > 0) {
                DebugMenu.story_duel--;
                DrawDebugStoryDuel(DebugMenu.story_duel);
            }
            if (SysState.keys_pressed & KEY_RIGHT) {
                if (DebugMenu.story_duel <= LAST_STORY_DUEL - 10) DebugMenu.story_duel += 10;
                else DebugMenu.story_duel = LAST_STORY_DUEL;
                DrawDebugStoryDuel(DebugMenu.story_duel);
            }
            if (SysState.keys_pressed & KEY_LEFT) {
                if (DebugMenu.story_duel > 10) DebugMenu.story_duel -= 10;
                else DebugMenu.story_duel = 0;
                DrawDebugStoryDuel(DebugMenu.story_duel);
            }
            if (SysState.keys_pressed & KEY_A) {
                PlaySfx(SOUND_CONFIRM);
                SysState.step_3++;
            }
            return 0;
        case 3:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
                REG_DISPCNT = 0;
                SysState.step_3++;
            }
            return 0;
        case 4:
            StartDuel(DUEL_KIND_CHARACTER, debug_story_duels[DebugMenu.story_duel].id);
            SysState.duel_opponent = GetDebugStoryDuelist(DebugMenu.story_duel);
            SysState.step_3++;
            return 0;
        case 5:
            if (SysState.run_duel != NULL) {
                if (SysState.run_duel()) SysState.step_3++;
            } else SysState.step_3++;
            return 0;
        case 6:
            SysState.step_2 = 0;
            SysState.step_3 = 1;
            return 0;
    }

    AddOamEntry(POSITION(8, ROW_Y(DebugMenu.row)), OBJ_8x8, 1);
    for (i = DEBUG_ROW_CPU_DUEL; i <= DEBUG_ROW_PRACTICAL_EXAM; i++) {
        value = DebugMenu.values[i];
        switch (i) {
            case DEBUG_ROW_CPU_DUEL:
                DrawOamString(120, 50, versus_text);
                AddOamEntry(POSITION(136, 48), OBJ_64x32, 384);
                AddOamEntry(POSITION(200, 48), OBJ_64x32, 392);
                break;
            case DEBUG_ROW_DUEL_PUZZLE:
                DrawObjDigits(136, 66, value + 1);
                DrawObjDigits(168, 66, FindTimedDuel(value));
                DrawObjDigits(200, 66, GetTimedDuelDraftNumber(value));
                break;
            case DEBUG_ROW_PRACTICAL_EXAM:
                DrawObjDigits(120, 98, value + 1);
                AddOamEntry(POSITION(136, 96), OBJ_64x32, 400);
                AddOamEntry(POSITION(200, 96), OBJ_64x32, 408);
                break;
            default:
                DrawObjDigits(120, ROW_Y(i), value);
                break;
        }
    }
    if (SysState.keys_pressed & KEY_UP && DebugMenu.row > DEBUG_ROW_LINK_DUEL) DebugMenu.row--;
    if (SysState.keys_pressed & KEY_DOWN && DebugMenu.row < DEBUG_ROW_STORY_DUEL) DebugMenu.row++;
    if (DebugMenu.row != 0 && DebugMenu.row != DEBUG_ROW_STORY_DUEL) {
        first = 0;
        switch (DebugMenu.row) {
            case DEBUG_ROW_TUTORIAL:
                CHOOSE_NUMBER(48);
                break;
            case DEBUG_ROW_DUEL_PUZZLE:
                CHOOSE_NUMBER(99);
                break;
            case DEBUG_ROW_CPU_DUEL:
                if (SysState.keys_pressed & KEY_LEFT && DebugMenu.duelist > 1) {
                    DebugMenu.duelist--;
                    DrawDebugDuelistName(DebugMenu.duelist);
                }
                if (SysState.keys_pressed & KEY_RIGHT && DebugMenu.duelist < 35) {
                    DebugMenu.duelist++;
                    DrawDebugDuelistName(DebugMenu.duelist);
                }
                break;
            case DEBUG_ROW_PRACTICAL_EXAM:
                last = 6;
                if (SysState.keys_pressed & KEY_RIGHT && VALUE < last) {
                    VALUE++;
                    DrawDebugCategory(VALUE);
                }
                if (SysState.keys_pressed & KEY_LEFT && VALUE > first) {
                    VALUE--;
                    DrawDebugCategory(VALUE);
                }
                break;
        }
    }
    if (SysState.keys_pressed & KEY_A) {
        if (DebugMenu.row != DEBUG_ROW_STORY_DUEL) return 1;
        PlaySfx(SOUND_CONFIRM);
        SysState.step_3++;
        return 0;
    }
    if (SysState.keys_pressed & KEY_B) {
        SysState.step_2++;
        return 1;
    }
    return 0;
}
