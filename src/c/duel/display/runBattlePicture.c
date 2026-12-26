#include "global.h"
#include "sheets.h"
#include "structs/ObjAnime.h"
#include "audio_ids.h"
#include "game/bg.h"
#include "game/card.h"
#include "game/cutin.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/text.h"
#include "structs/BattleState.h"
#include "structs/CardStats.h"
#include "structs/DuelFieldState.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

extern const s8 battle_shake[2][10];
extern const u8 fx_shatter_layout[];
s32 FadeIn(s32 speed);
s32 FadeOut(s32 speed);
s32 ReloadDuelField(void);
s32 FadeInDuelDisplay(void);
void DrawAtkDefValue(s32 player, s32 value, s32 defense);
void DrawDamage(s32 player, s32 number, u16 animated);
void DrawTextMaskOnTiles(void *dst, u32 colors);

#define VALUES      (BattleState.sides[1].values)
#define NEXT_STEP() DuelFieldState.show_step++
#define BG_HOFS(bg) (*(u16 *)((u8 *)&REG_BG0HOFS + (bg) * 4))
#define BG_VOFS(bg) (*(u16 *)((u8 *)&REG_BG0VOFS + (bg) * 4))
#define SHOWN(what) BATTLE_SHOWS(shown, what, player)

/* the battle with its picture; 1 at the end */
s32 RunBattlePicture(u16 value, u16 value2, u16 shown) {
    s32 player;

    switch (DuelFieldState.show_step) {
        case 0: {
            if (FadeIn(SAVE_ANIMATION_SPEED + 1)) {
                VALUES[0] = value;
                VALUES[1] = value2;
                BattleState.sides[1].shown = shown;
                for (player = 0; player < 2; player++) {
                    InitTextCanvas8bpp(14, 2);
                    if (SHOWN(BATTLE_SHOWS_DEF)) DrawAtkDefValue(player, VALUES[player], 1);
                    else DrawAtkDefValue(player, VALUES[player], 0);
                    if (SysState.duel_kind != DUEL_KIND_DEMO) {
                        if (IS_TOKEN_SLOT(LOCATION_SLOT(DuelFieldState.battle_cards[player])))
                            DrawTextMaskOnTiles((u8 *)&VRAM + 0x5E40 + player * 0x2500, 0x808);
                        else
                            DrawTextMaskOnTiles(
                                (u8 *)&VRAM + 0x5E40 + player * 0x2500,
                                CARD_STATS_IS_MONSTER(
                                    card_stats[LOCATION_CARD(DuelFieldState.battle_cards[player]).card])
                                    ? 0x808
                                    : 0x707);
                    } else DrawTextMaskOnTiles((u8 *)&VRAM + 0x5E40 + player * 0x2500, 0x808);
                }
                NEXT_STEP();
            }
            return 0;
        }
        case 1:
            DuelFieldState.scratch += (SAVE_ANIMATION_SPEED + 1) * 8;
            REG_BG0VOFS = DuelFieldState.scratch + (u16)-192;
            REG_BG1VOFS = 192 - DuelFieldState.scratch;
            if (DuelFieldState.scratch > 191) {
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        case 2:
            DuelFieldState.scratch += SAVE_ANIMATION_SPEED + 1;
            if (DuelFieldState.scratch > 48) {
                REG_BLDCNT = BLDCNT_WHITE;
                for (player = 0; player < 2; player++) {
                    if (SHOWN(BATTLE_SHOWS_DESTROYED | BATTLE_SHOWS_DAMAGE)) {
                        if (player == 0) REG_BLDCNT |= BLDCNT_TOP(BLDCNT_BG0);
                        else REG_BLDCNT |= BLDCNT_TOP(BLDCNT_BG1);
                    }
                }
                REG_BLDY = 0;
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        case 3: {
            s32 destroyed;

            if (DuelFieldState.scratch == 0) {
                if (!BATTLE_SHOWS(shown, BATTLE_SHOWS_CARD, 1) || !BATTLE_SHOWS(shown, BATTLE_SHOWS_CARD, 0))
                    PlaySfx(SOUND_IMPACT);
                else PlaySfx(SOUND_CARD_CLASH);
            }
            for (player = 0; player < 2; player++) {
                if (SHOWN(BATTLE_SHOWS_DAMAGE)) {
                    u32 at = player * 4;

                    DrawDamage(player, VALUES[1 - player] - *(s32 *)(at + (u8 *)VALUES), 1);
                }
                if (SHOWN(BATTLE_SHOWS_DESTROYED | BATTLE_SHOWS_DAMAGE)) {
                    BG_VOFS(player) = battle_shake[0][SysState.frame_count % 10];
                    BG_HOFS(player) = battle_shake[1][SysState.frame_count % 10] + (player ? -4 : 4);
                    if (player == 0) {
                        if (ObjAnimeUpdate(&DuelFieldState.objects[1]))
                            ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(4, 12), 0, 0);
                    } else {
                        if (ObjAnimeUpdate(&DuelFieldState.objects[0]))
                            ObjAnimeDraw(&DuelFieldState.objects[0], SCREEN_POSITION(124, 12), 0, 0);
                    }
                }
            }
            REG_BLDY = HAS_BIT(SysState.frame_count, 1) * 31;
            DuelFieldState.scratch += SAVE_ANIMATION_SPEED + 1;
            if (DuelFieldState.scratch > 48) {
                struct ObjAnime *object, *other;

                destroyed = 0;
                REG_BG0VOFS = 0;
                REG_BG1VOFS = 0;
                REG_BG0HOFS = 4;
                REG_BG1HOFS = -4;
                LOAD_SHEET(OBJ_TILE_ADDRESS(0x200), fx_shatter);
                LOAD_SHEET(OBJ_TILE_ADDRESS(0x210), fx_shatter_part2);
                object = &DuelFieldState.objects[1];
                ObjAnimeInit(object, fx_shatter_layout, OBJ_TILE_PALETTE(0x200, 3), 1);
                other = &DuelFieldState.objects[0];
                ObjAnimeInit(other, fx_shatter_layout, OBJ_TILE_PALETTE(0x200, 3), 1);
                object->tiles_2d = 1;
                other->tiles_2d = 1;
                object->obj_mode = 1;
                other->obj_mode = 1;
                object->speed = SAVE_ANIMATION_SPEED + 1;
                other->speed = SAVE_ANIMATION_SPEED + 1;
                ObjAnimeSetAnim(object, 0, 0);
                ObjAnimeSetAnim(other, 0, 0);
                for (player = 0; player < 2; player++) {
                    if (SHOWN(BATTLE_SHOWS_DESTROYED)) {
                        destroyed = 1;
                        if (player == 0)
                            ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(4, 10), 0, 0);
                        else ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(124, 10), 0, 0);
                    } else ClearScreenFade();
                    if (destroyed) {
                        REG_BLDCNT =
                            BLDCNT_STD | BLDCNT_BOT(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_BG3);
                        REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, 0);
                    }
                }
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        }
        case 4:
            for (player = 0; player < 2; player++) {
                if (SHOWN(BATTLE_SHOWS_DAMAGE)) DrawDamage(player, VALUES[1 - player] - VALUES[player], 0);
                if (SHOWN(BATTLE_SHOWS_DESTROYED)) {
                    s32 level;

                    REG_DISPCNT &= ~(DISPCNT_BG0 << player);
                    level = DuelFieldState.scratch;
                    REG_BLDALPHA = BLEND_WEIGHTS(BLEND_FULL - level / 3, level / 3);
                    if (player == 0) {
                        if (ObjAnimeUpdate(&DuelFieldState.objects[1]))
                            ObjAnimeDraw(&DuelFieldState.objects[1], SCREEN_POSITION(4, 10), 0, 0);
                    } else {
                        if (ObjAnimeUpdate(&DuelFieldState.objects[0]))
                            ObjAnimeDraw(&DuelFieldState.objects[0], SCREEN_POSITION(124, 10), 0, 0);
                    }
                }
            }
            DuelFieldState.scratch += SAVE_ANIMATION_SPEED + 1;
            if (DuelFieldState.scratch > 48) {
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        case 5:
            DuelFieldState.scratch += SAVE_ANIMATION_SPEED + 1;
            if (DuelFieldState.scratch > 48) {
                DuelFieldState.scratch = 0;
                NEXT_STEP();
            }
            return 0;
        case 6:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
                BgResetOffsets();
                ClearScreenFade();
                REG_DISPCNT = 0;
                NEXT_STEP();
            }
            return 0;
        case 7:
            if (ReloadDuelField()) NEXT_STEP();
            return 0;
        case 8:
            if (FadeInDuelDisplay()) NEXT_STEP();
            return 0;
    }
    DuelFieldState.show_step = 0;
    return 1;
}
