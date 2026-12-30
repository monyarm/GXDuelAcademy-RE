#include "global.h"
#include "game/gfx.h"
#include "audio_ids.h"
#include "game/question_box.h"
#include "structs/SysState.h"

extern const u8 icon_palettes[], icon_attribute_large_light_pal[];
void PlaySfx(u32 sound);
void DrawOfferedTypeName(s32 is_attribute);

/* choosing a Type or an Attribute, which has no lines of answers */
enum ChoiceStep
{
    CHOICE_KEYS = 0,
    CHOICE_NAME = 1,    /* writes the one the cursor has come to */
    CHOICE_PALETTE = 2, /* loads its icon's colors */
};

#define ICONS_IN_ROW 10
#define ATTRIBUTES   6

#define PRESSED(keys) (SysState.keys_pressed & (keys))
#define STEP          PromptState.choice_y[0]
#define CURSOR        PromptState.cursor

/* moves the cursor over what a question offers; 1 once PromptState.answer is chosen */
s32 HandleQuestionInput(void) {
    s32 row;

    switch (PromptState.kind) {
        case PROMPT_MESSAGE:
            if (PRESSED(KEY_A) || SysState.keys_held & KEY_R) return 1;
            break;
        case PROMPT_YES_NO:
            if (PRESSED(KEY_B)) {
                CURSOR = 1;
                PromptState.answer = 0;
                return 1;
            }
            if (PRESSED(KEY_A)) {
                switch (CURSOR) {
                    case 0:
                        PromptState.answer = 1;
                        return 1;
                    case 1:
                        PromptState.answer = 0;
                        return 1;
                }
                PlaySfx(SOUND_CONFIRM);
            }
            if (PRESSED(KEY_UP | KEY_DOWN)) CURSOR = 1 - CURSOR;
            break;
        case PROMPT_TWO_CHOICES:
            if (PRESSED(KEY_A)) {
                PromptState.answer = CURSOR & 1;
                PlaySfx(SOUND_CONFIRM);
                return 1;
            }
            if (PRESSED(KEY_UP | KEY_DOWN)) CURSOR = 1 - CURSOR;
            break;
        case PROMPT_THREE_CHOICES:
            if (PRESSED(KEY_A)) {
                PromptState.answer = CURSOR;
                PlaySfx(SOUND_CONFIRM);
                return 1;
            }
            if (PRESSED(KEY_B)) {
                CURSOR = 2;
                PromptState.answer = 2;
                return 1;
            }
            if (PRESSED(KEY_DOWN)) {
                if (++CURSOR > 2) CURSOR = 0;
            }
            if (PRESSED(KEY_UP)) {
                if ((s8)--CURSOR < 0) CURSOR = 2;
            }
            break;
        case PROMPT_CARD_POSITION:
            if (PRESSED(KEY_A)) {
                switch (CURSOR) {
                    case 0:
                        PromptState.answer = 0;
                        break;
                    case 1:
                        PromptState.answer = 1;
                        break;
                }
                PlaySfx(SOUND_CONFIRM);
                return 1;
            }
            if (PRESSED(KEY_LEFT | KEY_RIGHT)) CURSOR = 1 - CURSOR;
            break;
        case PROMPT_TYPE:
            switch (STEP) {
                case CHOICE_KEYS:
                    if (PRESSED(KEY_A)) {
                        if (PromptState.refused_answer != CURSOR + 1) {
                            PromptState.answer = CURSOR + 1;
                            PlaySfx(SOUND_CONFIRM);
                            return 1;
                        }
                        PlaySfx(SOUND_ERROR);
                        break;
                    }
                    if (PRESSED(KEY_RIGHT)) {
                        row = CURSOR / (u32)ICONS_IN_ROW;
                        CURSOR = CURSOR - row * ICONS_IN_ROW + 1;
                        if (CURSOR > ICONS_IN_ROW - 1) CURSOR = 0;
                        CURSOR += row * ICONS_IN_ROW;
                        STEP = CHOICE_NAME;
                    } else if (PRESSED(KEY_LEFT)) {
                        row = CURSOR / (u32)ICONS_IN_ROW;
                        CURSOR = CURSOR - row * ICONS_IN_ROW - 1;
                        if ((s16)CURSOR < 0) CURSOR = ICONS_IN_ROW - 1;
                        CURSOR += row * ICONS_IN_ROW;
                        STEP = CHOICE_NAME;
                    } else if (PRESSED(KEY_UP | KEY_DOWN)) {
                        if (CURSOR <= ICONS_IN_ROW - 1) CURSOR += ICONS_IN_ROW;
                        else CURSOR -= ICONS_IN_ROW;
                        STEP = CHOICE_NAME;
                    }
                    break;
                case CHOICE_NAME:
                    DrawOfferedTypeName(0);
                    STEP = CHOICE_PALETTE;
                    break;
                case CHOICE_PALETTE:
                    LoadDataInWordChuncks(OBJ_PALETTE(CHOSEN_ICON_PALETTE), icon_palettes + CURSOR * 32, 32);
                    STEP = CHOICE_KEYS;
                    break;
            }
            break;
        case PROMPT_ATTRIBUTE:
            switch (STEP) {
                case CHOICE_KEYS:
                    if (PRESSED(KEY_A)) {
                        if (PromptState.refused_answer != CURSOR + 1) {
                            PromptState.answer = CURSOR + 1;
                            PlaySfx(SOUND_CONFIRM);
                            return 1;
                        }
                        PlaySfx(SOUND_ERROR);
                        break;
                    }
                    if (PRESSED(KEY_LEFT)) {
                        if ((s16)--CURSOR < 0) CURSOR = ATTRIBUTES - 1;
                        STEP = CHOICE_NAME;
                    } else if (PRESSED(KEY_RIGHT)) {
                        if (++CURSOR > ATTRIBUTES - 1) CURSOR = 0;
                        STEP = CHOICE_NAME;
                    }
                    break;
                case CHOICE_NAME:
                    DrawOfferedTypeName(1);
                    STEP = CHOICE_PALETTE;
                    break;
                case CHOICE_PALETTE:
                    LoadDataInWordChuncks(OBJ_PALETTE(CHOSEN_ICON_PALETTE),
                                          icon_attribute_large_light_pal + CURSOR * 32, 32);
                    STEP = CHOICE_KEYS;
                    break;
            }
            break;
    }
    return 0;
}
