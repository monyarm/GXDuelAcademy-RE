#include "global.h"
#include "game/gfx.h"
#include "structs/BattleState.h"
#include "structs/SysState.h"

extern const s8 battle_shake[2][10];
void AddOamEntry8bpp(u32 position, u32 shape, u16 tile);
void DrawDamage(s32 player, s32 number, u16 animated);

#define VALUES (BattleState.sides[1].values)

/* the cards of a battle, one that was hit shaking; `shown`: enum BattleShown */
void DrawSimpleBattle(u16 step, u16 shown) {
    s32 player;

    for (player = 0; player < 2; player++) {
        s32 x = player * 78 + 61;
        s32 y = 36;
        s32 card = HAS_BIT(shown, player * 8);

        switch (step) {
            case 0:
            case 1:
                break;
            case 2:
                if (BATTLE_SHOWS(shown, BATTLE_SHOWS_DAMAGE, player))
                    DrawDamage(player, VALUES[1 - player] - VALUES[player], 1);
                if (BATTLE_SHOWS(shown, BATTLE_SHOWS_DESTROYED | BATTLE_SHOWS_DAMAGE, player)) {
                    x = player * 78 + 61 + battle_shake[0][SysState.frame_count % 10];
                    y = battle_shake[1][SysState.frame_count % 10] + 36;
                }
                break;
            case 3:
                if (BATTLE_SHOWS(shown, BATTLE_SHOWS_DAMAGE, player))
                    DrawDamage(player, VALUES[1 - player] - VALUES[player], 0);
                if (!(BATTLE_SHOWS(shown, BATTLE_SHOWS_DESTROYED, player))) break;
                continue;
            case 4:
                if (BATTLE_SHOWS(shown, BATTLE_SHOWS_DESTROYED, player)) card = 0;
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
