#ifndef BATTLE_STATE_H
#define BATTLE_STATE_H

/* what the display of a battle shows of a player's side; in one halfword, 8 bits for each player */
enum BattleShown
{
    BATTLE_SHOWS_CARD = 1,
    BATTLE_SHOWS_DEF = 2,
    BATTLE_SHOWS_DESTROYED = 4,
    BATTLE_SHOWS_DAMAGE = 8,
};
#define BATTLE_SHOWS(shown, what, player) ((shown) & (what) << (player) * 8)

/* one player's side of a battle */
struct BattleSide
{
    s32 damage;            /* to the player */
    u8 destroyed:1;        /* the monster */
    u8 defense_position:1; /* its card was in defense position when the attack was declared */
    u8 unk_4_2:6;
    u8 unk_5[7];
    s32 values[2]; /* only of the second: what the battle compares, by player */
    u16 shown;     /* and this too: enum BattleShown */
    u8 unused_16[2];
};

/* the attack being carried out (the battle steps _F_08062E78, _F_08067E60, ... run) */
struct BattleState
{
    u8 direct_attack:1;
    u8 attack_negated:1;
    u8 unk_0_2:3;
    u16 unk_0_5:5 __attribute__((packed));
    u8 unk_1_2:1;
    u8 unk_1_3:1;
    u8 ended:1;
    u16 attacker:8 __attribute__((packed));
    u16 target:8 __attribute__((packed)); /* the location of the attacked monster, 0xFF none */
    u16 target_defense_position:1;        /* the target card's position when the attack was declared */
    u16 target_face_up:1;
    u16 unused_3_7:1;
    u8 unk_4[6];
    u8 step;
    u8 substep;
    u8 unk_C[0x14];
    struct BattleSide sides[2];
    u8 unk_50[0xC];
    u8 monsters[5]; /* the attacked player's when the attack was declared, LOCATION_NONE for an empty zone */
    u8 unused_61[3];
};
ASSERT_SIZE(BattleState, 0x64); /* cleared by _F_08022B6C */

extern struct BattleState BattleState;
extern struct BattleState AiBattleState; /* an attack the AI tries out (WeighAttack) */

#endif
