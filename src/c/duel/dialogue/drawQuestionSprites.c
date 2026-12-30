#include "global.h"
#include "card_frames.h"
#include "structs/SysState.h"
#include "game/gfx.h"
#include "game/question_box.h"

extern const char *type_names[], *attribute_names[];
void AddOamEntry8bpp(u32 position, enum ObjShape shape, u16 tile);
void DrawTextBoxObjs(s32 x, s32 y, const char *text);
void DrawQuestionBoxBackground(s32 x, s32 y, u32 height);
u32 GetCardFrame(s32 location);

#define PORTRAIT_TILE     0x380
#define ICON_TILE         0x380 /* ten to a row, 2 tiles wide (DrawQuestion) */
#define CARD_TILE_ATTACK  68    /* the card upright */
#define CARD_TILE_DEFENSE 132   /* and turned */

/* a face-up card has its frame's color, a Token the first palette's */
#define FRAME_PALETTE()   (GetCardFrame(PromptState.card) % 16 + 1)
#define FACE_DOWN_PALETTE 2

#define ICON_PALETTE        11
#define CHOSEN_ICON_PALETTE 12

#define IS_BLINKED_OFF (DuelFieldState.frames >> 1 & 1)

static inline s32 BoxTop(void) {
    return BOX_TOP;
}

static inline s32 ChoiceY(s32 choice) {
    return PromptState.choice_y[choice] + 8;
}

/* the box of a question with what moves or changes in it: the portrait, the cursor and what there is to choose */
void DrawQuestionSprites(void) {
    s32 i, row;
    u16 attributes;

    if (DuelFieldState.speaker & SPEAKER_PORTRAIT_SHOWN) {
        AddOamEntry8bpp(POSITION(16, BOX_TOP + 16), OBJ_64x32, PORTRAIT_TILE / 2);
        AddOamEntry8bpp(POSITION(16, BOX_TOP + 48), OBJ_64x32, PORTRAIT_TILE / 2 + 8);
    }
    switch (PromptState.kind) {
        case PROMPT_MESSAGE:
            if (DuelFieldState.speaker == 0) {
                s32 x = DuelFieldState.prompt_line_x + 18;

                AddOamEntry(POSITION(x, BoxTop() + ChoiceY(0)), OBJ_8x8, NEXT_ARROW_TILE());
            }
            break;
        case PROMPT_YES_NO:
        case PROMPT_TWO_CHOICES:
        case PROMPT_THREE_CHOICES:
            if (!IS_BLINKED_OFF)
                AddOamEntry(POSITION(24, BoxTop() + ChoiceY(PromptState.cursor)), OBJ_8x8, 0xB7);
            break;
        case PROMPT_CARD_POSITION:
            AddOamEntry(POSITION(80, BoxTop() + ChoiceY(0)), OBJ_16x16,
                        PromptState.cursor != 1 && GetCardFrame(PromptState.card) != CARD_FRAME_TOKEN
                            ? OBJ_TILE(CARD_TILE_ATTACK, 0, FRAME_PALETTE())
                            : CARD_TILE_ATTACK);
            AddOamEntry(POSITION(136, BoxTop() + ChoiceY(0)), OBJ_16x16,
                        PromptState.cursor != 1 ? CARD_TILE_DEFENSE
                        : !PromptState.player   ? OBJ_TILE(CARD_TILE_DEFENSE, 0, FACE_DOWN_PALETTE)
                        : GetCardFrame(PromptState.card) != CARD_FRAME_TOKEN
                            ? OBJ_TILE(CARD_TILE_DEFENSE, 0, FRAME_PALETTE())
                            : CARD_TILE_DEFENSE);
            if (!IS_BLINKED_OFF)
                AddOamEntry(POSITION(PromptState.cursor == 0 ? 72 : 128, BoxTop() + PromptState.choice_y[0]),
                            OBJ_32x32, 64);
            break;
        case PROMPT_TYPE:
            for (i = 1; i <= 20; i++) {
                s32 chosen = 0;
                s32 icon = i - 1;
                s32 tile, x;
                u32 position;

                if (icon == PromptState.cursor) chosen = 1;
                tile = icon % 10;
                x = tile * 19 + 24;
                row = icon / 10;
                position = POSITION(x, row * 18 + 56);
                tile *= 2;
                tile += ICON_TILE;
                tile += row * 64;
                tile |= chosen ? OBJ_TILE(0, 0, CHOSEN_ICON_PALETTE) : OBJ_TILE(0, 0, ICON_PALETTE);
                attributes = tile;
                AddOamEntry(position, OBJ_16x16, attributes);
            }
            DrawTextBoxObjs(24, 91, type_names[PromptState.cursor + 1]);
            break;
        case PROMPT_ATTRIBUTE:
            for (i = 1; i <= 6; i++) {
                s32 chosen = 0;
                s32 icon = i - 1;
                s32 tile;
                u32 position;

                if (icon == PromptState.cursor) chosen = 1;
                position = POSITION(icon * 32 + 32, 64);
                tile = icon % 10;
                tile *= 2;
                tile += ICON_TILE;
                tile += icon / 10 * 64;
                tile |= chosen ? OBJ_TILE(0, 0, CHOSEN_ICON_PALETTE) : OBJ_TILE(0, 0, ICON_PALETTE);
                attributes = tile;
                AddOamEntry(position, OBJ_16x16, attributes);
            }
            DrawTextBoxObjs(32, 82, attribute_names[PromptState.cursor + 1]);
            break;
        case PROMPT_UNUSED:
            break;
    }
    DrawQuestionBoxBackground(8, BOX_TOP + 8, PromptState.box_height);
}
