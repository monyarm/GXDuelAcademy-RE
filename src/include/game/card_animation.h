#ifndef GAME_CARD_ANIMATION_H
#define GAME_CARD_ANIMATION_H

/* The animations of cards on the duel field. Each has a function per layout of the field; what those have in common
   is written once here. */

#include "audio_ids.h"
#include "sheets.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"
#include "structs/ActionQueue.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/FieldView.h"
#include "structs/SaveData.h"
#include "structs/SpriteLayout.h"

/* the pictures of cards lying on the field, one set for each layout */
extern const void *const sprites_field_cards_a_tiles_table[];
extern const void *const sprites_field_cards_b_tiles_table[];
extern const void *const sprites_field_cards_c_tiles_table[];
extern const struct SpriteLayout *const sprites_field_cards_a_layouts_table[];
extern const struct SpriteLayout *const sprites_field_cards_b_layouts_table[];
extern const struct SpriteLayout *const sprites_field_cards_c_layouts_table[];

void DrawPile(u32 player, enum Zone zone, u16 shown, u32 height);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* where the tiles of a moving card are */
#define CARD_TILES         0x200
#define SHUFFLE_CARD_TILES 0x280

#define CARD_OBJECT (&DuelFieldState.objects[1])

/* loads picture `sprite` of a set (a, b or c), `rows` rows of tiles, drawn with `tile_palette` */
#define LOAD_CARD_OBJECT(set, sprite, rows, tile_palette)                                                 \
    LoadTiles2D(OBJ_TILE_ADDRESS(CARD_TILES), sprites_field_cards_##set##_tiles_table[sprite], 16, rows); \
    ObjAnimeInit(CARD_OBJECT, sprites_field_cards_##set##_layouts_table[sprite], tile_palette, 1);        \
    CARD_OBJECT->tiles_2d = 1;                                                                            \
    CARD_OBJECT->fixed_wait = 1

#define SET_CARD_OBJECT_SPEED() CARD_OBJECT->speed = 4 - SAVE_ANIMATION_SPEED

/* the card breaks to pieces, or disappears in a light */
#define PLAY_CARD_LEAVE_SOUND(kind, breaking, vanishing) \
    switch (kind) {                                      \
        case breaking:                                   \
            PlaySfx(SOUND_CARD_BREAK);                   \
            break;                                       \
        case vanishing:                                  \
            PlaySfx(SOUND_CARD_VANISH);                  \
            break;                                       \
    }

/* RunCardAnimationLayout0..2 */
#define DEFINE_RUN_CARD_ANIMATION(layout)                                   \
    u16 ShowCardLeave##layout(u32 kind);                                    \
    u16 ShowNegation##layout(u32 card);                                     \
    u16 ShowDeckShuffle##layout(u32 player);                                \
    u16 ShowTurnPass##layout(u32 player);                                   \
                                                                            \
    u32 RunCardAnimation##layout(void) {                                    \
        switch (DuelState.screen_param) {                                   \
            case CARD_ANIMATION_BREAK:                                      \
            case CARD_ANIMATION_VANISH:                                     \
                return ShowCardLeave##layout((u8)DuelState.screen_param);   \
            case CARD_ANIMATION_SHUFFLE:                                    \
            case CARD_ANIMATION_SHUFFLE + 1:                                \
                return ShowDeckShuffle##layout(ACTION_PLAYER());            \
            case CARD_ANIMATION_TURN_PASS:                                  \
            case CARD_ANIMATION_TURN_PASS + 1:                              \
                return ShowTurnPass##layout(ACTION_PLAYER());               \
            case CARD_ANIMATION_NEGATED:                                    \
                return ShowNegation##layout(ActionQueue.current.params[0]); \
        }                                                                   \
        return 1;                                                           \
    }

/* a hand that opens towards the other player, 4 pictures of 4 x 4 tiles in `sheet` from row `first` (`between` rows
   more for the opponent's), at x, y (the opponent's `distance` higher); 1 at the end */
#define DEFINE_SHOW_TURN_PASS(name, sheet, first, between, x, y, distance)                                 \
    extern const u8 sheet[];                                                                               \
                                                                                                           \
    s32 name(s32 player) {                                                                                 \
        if (DuelState.screen_step == 0) PlaySfx(SOUND_TURN_PASS);                                          \
        CopyTilesToObjColumns(                                                                             \
            OBJ_TILE_ADDRESS(CARD_TILES),                                                                  \
            sheet + (player * (between) + (first)) * 512 + (DuelState.screen_step >> 3) * 128, 4, 4, 16);  \
        AddOamEntry(SCREEN_POSITION(x, (y) - player * (distance)), OBJ_32x32, OBJ_TILE(CARD_TILES, 0, 0)); \
        DuelState.screen_step += SAVE_ANIMATION_SPEED + 1;                                                 \
        if (DuelState.screen_step >= 32) return 1;                                                         \
        return 0;                                                                                          \
    }

/* a sparkle on the card that is negated; `adjust` may move its `x`; 1 at the end */
#define DEFINE_SHOW_NEGATION(name, get_position, right, adjust)                                     \
    void LoadNegationSparkle(u16 card);                                                             \
    u32 get_position(u32 cursor);                                                                   \
    u32 PlaceToCursor(u32 place);                                                                   \
                                                                                                    \
    s32 name(u16 card) {                                                                            \
        u32 player = DuelState.screen_from.player;                                                  \
        u32 zone = DuelState.screen_from.zone;                                                      \
        u32 index = DuelState.screen_from.index;                                                    \
                                                                                                    \
        switch (DuelState.screen_step) {                                                            \
            case 0:                                                                                 \
                LoadNegationSparkle(card);                                                          \
                DuelState.screen_step++;                                                            \
                break;                                                                              \
            case 1: {                                                                               \
                u32 position = get_position(PlaceToCursor(PLAYER_ZONE(player, zone) | index << 8)); \
                u16 left = position;                                                                \
                u32 x = left + (right);                                                             \
                u32 y = SCREEN_Y(position) + 4;                                                     \
                                                                                                    \
                adjust ObjAnimeDraw(CARD_OBJECT, POSITION(x, y), 0, 0);                             \
                if (!ObjAnimeUpdate(CARD_OBJECT)) DuelState.screen_step++;                          \
                break;                                                                              \
            }                                                                                       \
            default:                                                                                \
                return 1;                                                                           \
        }                                                                                           \
        return 0;                                                                                   \
    }

/* the steps of ShowDeckShuffleLayout0..2 from step `first` on: the Deck shuffles five times at x, y. Pattern p of the
   animation is shown as it is, or with `by_step` the pattern of its step p. */
#define SHUFFLE_PATTERN_0 pattern
#define SHUFFLE_PATTERN_1 step->pattern
#define DECK_SHUFFLE_STEPS(first, set, sprite, rows, by_step, x, y)                                   \
    case first:                                                                                       \
        DrawPile(player, ZONE_DECK, 0, 0);                                                            \
        LoadTiles2D(OBJ_TILE_ADDRESS(SHUFFLE_CARD_TILES),                                             \
                    sprites_field_cards_##set##_tiles_table[(sprite) - player], 16, rows);            \
        ObjAnimeInit(CARD_OBJECT, sprites_field_cards_##set##_layouts_table[(sprite) - player],       \
                     OBJ_TILE_PALETTE(SHUFFLE_CARD_TILES, 1), 1);                                     \
        CARD_OBJECT->tiles_2d = 1;                                                                    \
        ObjAnimeSetAnim(CARD_OBJECT, 0, 0);                                                           \
        DuelFieldState.frames = 0;                                                                    \
        DuelState.screen_step++;                                                                      \
        return 0;                                                                                     \
    case (first) + 1: {                                                                               \
        u16 frame = DuelFieldState.frames;                                                            \
        u8 pattern = frame / (4 - SAVE_ANIMATION_SPEED);                                              \
        IF(by_step)(const struct SpriteStep *step = &DuelFieldState.objects[1].anim->steps[pattern];) \
                                                                                                      \
            if (frame == 0) PlaySfx(SOUND_CARD_SLIDE);                                                \
        ObjAnimeGetPattern(CARD_OBJECT, SHUFFLE_PATTERN_##by_step);                                   \
        do {                                                                                          \
            ObjAnimeDraw(CARD_OBJECT, POSITION(x, y), 0, 0);                                          \
        } while (0);                                                                                  \
        if (++DuelFieldState.frames >= 16 / (SAVE_ANIMATION_SPEED + 1)) {                             \
            DuelFieldState.frames = 0;                                                                \
            if (++DuelState.screen_substep > 4) DuelState.screen_step++;                              \
        }                                                                                             \
        return 0;                                                                                     \
    }                                                                                                 \
    case (first) + 2:                                                                                 \
        DrawPile(player, ZONE_DECK, 1, 0);                                                            \
        DuelFieldState.frames = 0;                                                                    \
        break;

#endif
