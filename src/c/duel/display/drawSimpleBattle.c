#include "global.h"
#include "game/gfx.h"
#include "structs/BattleState.h"
#include "structs/SysState.h"

extern const s8 battle_shake[2][10];
void AddOamEntry8bpp(u32 position, u32 shape, u16 tile);
void DrawDamage(s32 player, s32 number, u16 animated);

#define VALUES (BattleState.sides[1].values)

/* the cards of a battle, one that was hit shaking; `shown`: 8 bits for each player (RunSimpleBattle) */
void DrawSimpleBattle(u16 step, u16 shown) {
    s32 player;

    for (player = 0; player < 2; player++) {
        s32 x = player * 78 + 61;
        s32 y = 36;
        s32 card = shown >> player * 8 & 1;

        switch (step) {
            case 0:
            case 1:
                break;
            case 2:
                if (shown & 8 << player * 8) DrawDamage(player, VALUES[1 - player] - VALUES[player], 1);
                if (shown & 12 << player * 8) {
                    x = player * 78 + 61 + battle_shake[0][SysState.frame_count % 10];
                    y = battle_shake[1][SysState.frame_count % 10] + 36;
                }
                break;
            case 3:
                if (shown & 8 << player * 8) DrawDamage(player, VALUES[1 - player] - VALUES[player], 0);
                if (!(shown & 4 << player * 8)) break;
                continue;
            case 4:
                if (shown & 4 << player * 8) card = 0;
                break;
        }
        if (card) {
            AddOamEntry(SCREEN_POSITION(x, y), OBJ_64x64, OBJ_TILE(0x200, 0, (player & 1) + 10));
            x += 4;
            x |= (y + 12) << 16;
            AddOamEntry8bpp(x, OBJ_32x32, OBJ_TILE(player ? 324 : 260, 0, (player & 1) * 2 + 12));
        }
    }
}
