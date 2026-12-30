#include "global.h"
#include "characters.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"
#include "strings/debug_strings.h"

/* the last character with a portrait to show here */
#define LAST_PORTRAIT CHARACTER_28

#define ARROW_TILE       0xD4 /* of 4 */
#define PORTRAIT_TILE    0x380
#define PORTRAIT_PALETTE 12

#define TEXT_TILES BG_TILE_ADDRESS(3, 0xC0)

/* where a line and a letter of it are on the screen */
#define LINE_Y(row)      ((row) * 14 + 42)
#define LETTER_X(column) ((column) * 6 + 80)

/* the box has 4 lines of 24 letters */
#define LAST_LINE     3
#define LAST_TEXT_END HALFWORD(25, LAST_LINE + 1)

void AskQuestion(const char *text);
s32 OpenQuestion(void);
s32 CloseQuestion(void);
void DrawQuestionSprites(void);
void FormatSpeechText(const char *text);
void SetUpDuelTextBox(u32 mode);
void CopyTextToBg(void *tiles, u32 background);
void DrawTextOnBg(void *tiles, u32 background);
void LoadDuelistPortraitAt(s32 duelist, u8 variant, u16 tile, u8 palette);

/* `text` page by page in a box over the duel field, beside the portrait of who says it; 1 at the end */
s32 RunDuelistSpeech(const char *text, u8 character, u8 picture) {
    switch (DuelFieldState.scratch) {
        case 0:
            if (character == 0) return 1;
            if (character > LAST_PORTRAIT) character = CHARACTER_JADEN;
            SET_SPEAKER_PORTRAIT_SHOWN();
            SET_SPEAKER_DUELIST(character);
            SET_SPEAKER_PICTURE(picture);
            LoadDuelistPortraitAt(character, picture, PORTRAIT_TILE, PORTRAIT_PALETTE);
            AskQuestion(str_no_question);
            PromptState.open = 0;
            DuelFieldState.scratch++;
            return 0;
        case 1:
            if (OpenQuestion()) DuelFieldState.scratch++;
            return 0;
        case 2:
            FormatSpeechText(text);
            CopyTextToBg(TEXT_TILES, 0);
            DuelFieldState.scratch++;
            /* fall through */
        case 3:
            if (!(DuelFieldState.speaker & SPEAKER_PORTRAIT_SHOWN)) {
                LoadDuelistPortraitAt(DuelFieldState.speaker & SPEAKER_DUELIST, DuelFieldState.speaker >> 8,
                                      PORTRAIT_TILE, PORTRAIT_PALETTE);
                SET_SPEAKER_PORTRAIT_SHOWN();
            }
            DrawQuestionSprites();
            switch (DuelFieldState.scratch_2) {
                case 0:
                    if (DuelFieldState.text_revealing) {
                        s32 x = LOW_BYTE(DuelFieldState.text_revealed);
                        s32 y = HIGH_BYTE(DuelFieldState.text_revealed);
                        s32 column = LOW_BYTE(DuelFieldState.text_end);
                        s32 row = HIGH_BYTE(DuelFieldState.text_end);

                        if (y == LINE_Y(row)) {
                            x += 8;
                            if (x > LETTER_X(column)) DuelFieldState.text_revealing = 0;
                            REG_WIN0H = WINDOW_RANGE_BYTES(80, x);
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
                        DuelFieldState.text_revealed = HALFWORD(x, y);
                        return 0;
                    }
                    DuelFieldState.scratch_2 = 1;
                    break;
                case 1:
                    if (SysState.keys_pressed & KEY_A || SysState.keys_held & KEY_R)
                        DuelFieldState.scratch_2 = 2;
                    break;
                case 2:
                    if (DuelFieldState.text_break) {
                        SetUpDuelTextBox(1);
                        DuelFieldState.text_break = 0;
                    }
                    if (DuelFieldState.text_page_done) {
                        DuelFieldState.text_page_done = 0;
                        DuelFieldState.scratch_2++;
                    }
                    break;
                case 3:
                    if (DuelFieldState.text_ended) {
                        SetUpDuelTextBox(0);
                        DuelFieldState.scratch++;
                    } else {
                        FormatSpeechText(DuelFieldState.text_pos);
                        DrawTextOnBg(TEXT_TILES, 0);
                        DuelFieldState.scratch_2 = 0;
                    }
                    break;
            }
            if (DuelFieldState.text_end != 0 && DuelFieldState.text_end <= LAST_TEXT_END &&
                !DuelFieldState.text_revealing) {
                u16 row = HIGH_BYTE(DuelFieldState.text_end);
                s32 y = LINE_Y(row) + 2;
                u16 column = LOW_BYTE(DuelFieldState.text_end);
                s32 x = LETTER_X(column) + 5;
                AddOamEntry(POSITION(x, (row > LAST_LINE ? LINE_Y(row) - 2 : y)), 0,
                            ARROW_TILE + (SysState.vblank_count & 12) / 4);
            }
            return 0;
        case 4:
            if (CloseQuestion()) {
                DuelFieldState.speaker = 0;
                DuelFieldState.box_priority = 0;
                DuelFieldState.scratch++;
            }
            return 0;
        default:
            REG_DISPCNT &= ~(DISPCNT_WIN0 | DISPCNT_WIN1);
            DuelFieldState.scratch = 0;
            DuelFieldState.scratch_2 = 0;
            return 1;
    }
}
