#include "global.h"
#include "audio_ids.h"
#include "game/duel.h"
#include "game/screen.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"
#include "video.h"

void AddOamEntry8bpp(u32 position, u16 shape, u16 tile);
void ClearScreenFade(void);
void DrawCardInfoSprite(u8 location);
void DrawCutInPicture(u16 blend);
s32 FadeInWith(s32 speed, u32 effect);
s32 FadeOutWith(s32 speed, u32 effect);
void PlayCardEffectSfx(CardCutIn16 kind);
void PlaySfx(enum Sound sound);

extern const u16 sine_table[]; /* 128 angles in a full turn, 256 = 1 */

#define STEP   DuelState.screen_step
#define FRAMES DuelFieldState.frames

/* how many frames an effect takes, by the player's animation speed */
#define DURATION(slowest, step) ((slowest) - SAVE_ANIMATION_SPEED * (step))
#define STAND_UP_FRAMES         DURATION(32, 8)
#define BLEND_STEP_FRAMES       DURATION(4, 1) /* each of the 4 steps from see-through to solid */
#define FALL_APART_FRAMES       DURATION(20, 4)

#define PICTURE_TILE 225 /* 128 x 144 pixels, 16 tiles a row, as in DrawCutInPicture */
#define PICTURE_ROWS 9   /* of 16 pixels */

/* the picture blends with everything behind it */
#define BLEND_PICTURE  (BLDCNT_STD | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP))
#define WHITEN_SPRITES (BLDCNT_OBJ | BLDCNT_WHITE)

/* how far the pieces have moved, 256 = 1 */
#define SWING sine_table[(FRAMES * 70 / FALL_APART_FRAMES + 26) & 127]

/* -1, 0 (libgcc's division by zero) or 1 */
#define SIGN(x) ((x) / ((x) < 0 ? -(x) : (x)))

static inline s32 RightOf(s32 left, s32 x) {
    return left + x;
}

static inline s32 LeftOf(s32 left, s32 x) {
    return left - x;
}

/* shows a card big in the middle of the screen; 1 at the end */
s32 RunCardCutIn(u8 location, CardCutIn16 kind) {
    s32 row, column;
    s32 left, top;
    u16 blend;

    switch (STEP) {
        case 0:
            switch (kind) {
                case CUT_IN_SUMMONED:
                case CUT_IN_UNUSED_2:
                case CUT_IN_DECK_TOP_CARD:
                case CUT_IN_SUMMON_FROM_HAND:
                case CUT_IN_HIGHLIGHT:
                    REG_BLDALPHA = 0;
                    break;
                case CUT_IN_HAND_CARD:
                case CUT_IN_UNUSED_4:
                case CUT_IN_TO_GRAVEYARD:
                case CUT_IN_UNUSED_6:
                case CUT_IN_CARD:
                    REG_BLDALPHA = BLEND_WEIGHTS(0, BLEND_FULL);
                    break;
            }
            DrawCardInfoSprite(location);
            ClearScreenFade();
            REG_WIN0H = WINDOW_RANGE(70, 170);
            REG_WIN0V = WINDOW_RANGE(2, 142);
            REG_WININ = WINCNT_ALL | WINCNT_BLD;
            REG_WINOUT = WINCNT_ALL;
            REG_BLDCNT = BLEND_PICTURE;
            REG_BLDY = 0;
            REG_DISPCNT |= DISPCNT_WIN0;
            FRAMES = 0;
            STEP++;
            break;
        case 1:
            switch (kind) {
                case CUT_IN_SUMMONED:
                case CUT_IN_UNUSED_2:
                case CUT_IN_DECK_TOP_CARD:
                case CUT_IN_SUMMON_FROM_HAND:
                    /* stands up from the bottom edge, each row 16 pixels wider than the one behind it */
                    left = 64;
                    top = 128;
                    for (row = PICTURE_ROWS - 1; row >= 0; row--) {
                        s32 inset = 8 - (8 - row) * FRAMES / STAND_UP_FRAMES;
                        s32 x = inset - row;
                        s32 height = sine_table[FRAMES * 32 / STAND_UP_FRAMES & 127] * (128 - row * 16) / 256;

                        AddOamEntry8bpp(POSITION(RightOf(left, x), top - height), OBJ_16x16,
                                        row * 32 + PICTURE_TILE);
                        AddOamEntry8bpp(POSITION(LeftOf(left, x - 96), top - height), OBJ_16x16,
                                        row * 32 + PICTURE_TILE + 12);
                        AddOamEntry8bpp(POSITION(RightOf(left, x + 16), top - height), OBJ_32x16,
                                        row * 32 + PICTURE_TILE + 2);
                        AddOamEntry8bpp(POSITION(LeftOf(left, x - 64), top - height), OBJ_32x16,
                                        row * 32 + PICTURE_TILE + 8);
                        AddOamEntry8bpp(POSITION(RightOf(left, 48), top - height), OBJ_16x16,
                                        row * 32 + PICTURE_TILE + 6);
                    }
                    if (++FRAMES >= STAND_UP_FRAMES) {
                        ClearScreenFade();
                        REG_BLDCNT = WHITEN_SPRITES;
                        FRAMES = 0;
                        DuelFieldState.scratch = 0;
                        STEP++;
                    }
                    break;
                case CUT_IN_TO_GRAVEYARD:
                    blend = FRAMES / BLEND_STEP_FRAMES;
                    REG_BLDALPHA = BLEND_WEIGHTS(blend * 4, BLEND_FULL - blend * 4);
                    DrawCutInPicture(1);
                    if (++FRAMES >= BLEND_STEP_FRAMES * 4) {
                        FRAMES = 0;
                        STEP++;
                    }
                    break;
                case CUT_IN_HAND_CARD:
                case CUT_IN_UNUSED_4:
                case CUT_IN_UNUSED_6:
                case CUT_IN_HIGHLIGHT:
                case CUT_IN_CARD:
                    blend = FRAMES / BLEND_STEP_FRAMES;
                    REG_BLDALPHA = BLEND_WEIGHTS(blend * 4, BLEND_FULL - blend * 4);
                    DrawCutInPicture(1);
                    if (++FRAMES >= BLEND_STEP_FRAMES * 4) {
                        REG_BLDCNT = WHITEN_SPRITES;
                        FRAMES = 0;
                        DuelFieldState.scratch = 0;
                        STEP++;
                    }
                    break;
            }
            if (STEP == 2) PlayCardEffectSfx(kind);
            break;
        case 2:
            switch (kind) {
                case CUT_IN_HAND_CARD:
                case CUT_IN_SUMMONED:
                case CUT_IN_UNUSED_2:
                case CUT_IN_DECK_TOP_CARD:
                case CUT_IN_UNUSED_4:
                case CUT_IN_UNUSED_6:
                case CUT_IN_SUMMON_FROM_HAND:
                case CUT_IN_HIGHLIGHT:
                case CUT_IN_CARD:
                    if (FadeOutWith(SAVE_ANIMATION_SPEED + 3, WHITEN_SPRITES)) STEP++;
                    break;
                case CUT_IN_TO_GRAVEYARD:
                    if (++FRAMES >= DURATION(32, 8)) {
                        REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL, 0);
                        FRAMES = 0;
                        STEP++;
                    }
                    break;
            }
            DrawCutInPicture(0);
            break;
        case 3:
            switch (kind) {
                case CUT_IN_HAND_CARD:
                case CUT_IN_SUMMONED:
                case CUT_IN_UNUSED_2:
                case CUT_IN_DECK_TOP_CARD:
                case CUT_IN_UNUSED_4:
                case CUT_IN_UNUSED_6:
                case CUT_IN_SUMMON_FROM_HAND:
                case CUT_IN_HIGHLIGHT:
                case CUT_IN_CARD:
                    if (FadeInWith(SAVE_ANIMATION_SPEED + 3, WHITEN_SPRITES) && ++FRAMES >= DURATION(32, 8)) {
                        FRAMES = 0;
                        REG_BLDCNT = BLEND_PICTURE;
                        STEP++;
                    }
                    DrawCutInPicture(0);
                    break;
                case CUT_IN_TO_GRAVEYARD:
                    /* every piece of 16 x 16 pixels flies away from the middle, and all fade out */
                    top = 0;
                    left = 64;
                    if (FRAMES == 0) PlaySfx(SOUND_CARD_BREAK);
                    for (row = 0; row < PICTURE_ROWS; row++) {
                        s32 down = row - 4;

                        for (column = 0; column < 7; column++) {
                            s32 right = 3 - column;
                            s32 from_x = column * 16 + left;
                            s32 moved_x = from_x + SWING * right / 16;
                            s32 back_x = right * 16 - 512; /* positions repeat after 512 pixels */
                            u16 x = moved_x - back_x + SIGN(right) * 8;
                            s32 from_y = top + row * 16;
                            s32 moved_y = from_y - SWING * down * 12 / 256;
                            s32 back_y = down * 12 + 512;
                            s32 y = moved_y + back_y - SIGN(down) * 8;

                            AddOamEntry8bpp(POSITION(x, y), OBJ_BLENDED | OBJ_16x16,
                                            column * 2 + PICTURE_TILE + row * 32);
                        }
                    }
                    if (FRAMES >= FALL_APART_FRAMES >> 1)
                        REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - (FALL_APART_FRAMES >> 1) * FRAMES / 16,
                                                     (FALL_APART_FRAMES >> 1) * FRAMES / 16);
                    if (++FRAMES >= FALL_APART_FRAMES) STEP++;
                    break;
            }
            break;
        case 4:
            switch (kind) {
                case CUT_IN_HAND_CARD:
                case CUT_IN_SUMMONED:
                case CUT_IN_UNUSED_2:
                case CUT_IN_DECK_TOP_CARD:
                case CUT_IN_UNUSED_4:
                case CUT_IN_UNUSED_6:
                case CUT_IN_SUMMON_FROM_HAND:
                case CUT_IN_HIGHLIGHT:
                case CUT_IN_CARD:
                    blend = FRAMES / BLEND_STEP_FRAMES;
                    REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - blend * 4, blend * 4);
                    if (++FRAMES >= BLEND_STEP_FRAMES * 4) STEP++;
                    DrawCutInPicture(1);
                    break;
                case CUT_IN_TO_GRAVEYARD:
                    STEP++;
                    break;
            }
            break;
        case 5:
            FRAMES = 0;
            REG_DISPCNT &= ~DISPCNT_WIN0;
            STEP++;
            break;
        case 6:
            ClearScreenFade();
            return 1;
    }
    return 0;
}
