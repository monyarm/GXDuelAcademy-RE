#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/SysState.h"
#include "structs/Tutorial.h"

void DrawTutorialText(const char *text);
void SetUpTutorialTextBox(u32 mode);
void CopyTextToBg(void *tiles, u32 background);
void DrawTextOnBg(void *tiles, u32 background);
void LoadDuelistPortraitObj(u32 duelist, u32 expression);
void DrawTutorialTextArrow(void);
void DrawTutorialPortrait(void);

static inline u8 GetPageState(void) {
    return Tutorial.page_state;
}

s32 RunTutorialText(void) {
    switch (Tutorial.state) {
        case 0:
            if (Tutorial.frames++ > 16) {
                SetUpTutorialTextBox(2);
                Tutorial.state++;
                Tutorial.frames = 0;
            }
            break;
        case 1:
            DrawTutorialText(Tutorial.text);
            CopyTextToBg(BG_TILE_ADDRESS(1, 0x100), 0);
            Tutorial.state++;
            /* fall through */
        case 2:
            if (!TUTORIAL_PORTRAIT_LOADED) {
                LoadDuelistPortraitObj(TUTORIAL_PORTRAIT, 0);
                SET_TUTORIAL_PORTRAIT_LOADED();
            }
            switch (GetPageState()) {
                case 0:
                    if (Tutorial.revealing) {
                        s32 x = LOW_BYTE(Tutorial.revealed);
                        s32 y = HIGH_BYTE(Tutorial.revealed);
                        s32 column = LOW_BYTE(Tutorial.text_end);
                        s32 row = HIGH_BYTE(Tutorial.text_end);

                        if (y == row * 14 + 42) {
                            x += 8;
                            REG_WIN0H = WINDOW_RANGE(80, (u8)x);
                            if (x >= column * 6 + 80) {
                                Tutorial.revealing = 0;
                                REG_WIN0H = WINDOW_RANGE(80, 224);
                            }
                        } else {
                            x += 8;
                            if (x > 223) {
                                REG_WIN0H = WINDOW_RANGE(80, 224);
                                x = 80;
                                y += 14;
                                REG_WIN1V = WINDOW_RANGE_BYTES(y - 1, 104);
                                REG_WIN0H = WINDOW_RANGE_BYTES(80, x);
                                REG_WIN0V = WINDOW_RANGE_BYTES(y - 1, y + 13);
                            } else {
                                REG_WIN0H = WINDOW_RANGE_BYTES(80, x);
                            }
                        }
                        Tutorial.revealed = HALFWORD(x, y);
                    } else {
                        Tutorial.page_state++;
                    }
                    break;
                case 1:
                    if (SysState.keys_pressed & KEY_A || SysState.keys_held & KEY_R) Tutorial.page_state++;
                    break;
                case 2:
                    if (Tutorial.clear_page) {
                        SetUpTutorialTextBox(1);
                        Tutorial.clear_page = 0;
                    }
                    if (Tutorial.page_over) {
                        Tutorial.page_over = 0;
                        Tutorial.page_state++;
                    }
                    break;
                case 3:
                    if (Tutorial.text_over) {
                        SetUpTutorialTextBox(0);
                        Tutorial.state++;
                    } else {
                        DrawTutorialText(Tutorial.text);
                        DrawTextOnBg(BG_TILE_ADDRESS(1, 0x100), 0);
                        Tutorial.page_state = 0;
                    }
                    break;
            }
            if (Tutorial.text_end != 0 && Tutorial.text_end <= 0x40D && !Tutorial.revealing)
                DrawTutorialTextArrow();
            DrawTutorialPortrait();
            break;
        case 3:
            if (Tutorial.frames++ > 16) {
                REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
                Tutorial.state = 0;
                Tutorial.page_state = 0;
                Tutorial.frames = 0;
                return 1;
            }
            break;
    }
    return 0;
}
