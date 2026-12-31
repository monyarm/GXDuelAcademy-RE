#ifndef BATTLE_STATE_H
#define BATTLE_STATE_H

#include "card_types.h"

/* what the display of a battle shows of a player's side; in one halfword, 8 bits for each player */
enum BattleShown
{
    BATTLE_SHOWS_CARD = 1,
    BATTLE_SHOWS_DEF = 2,
    BATTLE_SHOWS_DESTROYED = 4,
    BATTLE_SHOWS_DAMAGE = 8,
};
typedef enum BattleShown BattleShown16 __attribute__((mode(HI)));
#define BATTLE_SHOWS(shown, what, player) ((shown) & (what) << (player) * 8)

/* one player's side of a battle */
/* the function of battle_steps that runs */
enum BattleStep
{
    BATTLE_STEP_START = 0,
    BATTLE_STEP_BEFORE_DAMAGE = 1,
    BATTLE_STEP_DAMAGE = 2,
    BATTLE_STEP_AFTER_DAMAGE = 3,
    BATTLE_STEP_DESTRUCTION = 4,
    BATTLE_STEP_END = 5,
    BATTLE_STEP_OVER = 6, /* the NULL behind them */
};
typedef enum BattleStep BattleStep8 __attribute__((mode(QI)));

struct BattleSide
{
    u16 location:8; /* the card being compared, LOCATION_NONE if there is none */
    enum Type race:5;
    enum Attribute attribute:3;
    u8 unused_2[2];
    u32 atk;          /* its ATK when the attack was declared */
    u32 def;          /* its DEF when the attack was declared */
    u32 battle_value; /* what the battle compares: the attacker's ATK, the defender's ATK or DEF */
    u32 damage;       /* the battle damage to its player */
    u16 destroyed:1;  /* by this battle */
    u16 defense_position:1;
    /* destroyed at the end of the Damage Step by Sword of Dragon's Soul */
    u16 destroy_after_battle:1;
    u16 unused_4_3:5;
    u8 unused_15[3];
};
ASSERT_SIZE(BattleSide, 0x18);

/* the attack being carried out (the battle steps ResolveAttackDeclaration, ResolveBattleDamage, ... run) */
struct BattleState
{
    u8 direct_attack:1;
    u8 attack_negated:1; /* set when Kiseitai or Blast Sphere calls the battle off */
    u8 attack_again:1; /* another attack of the same monster (Black Luster Soldier - Envoy, Element Dragon) */
    /* the attacked monster is a Flip Effect Monster or has a special battle effect */
    u8 target_battle_effect:1;
    u8 unused_0_4:1;
    u16 unused_0_5:5 __attribute__((packed));
    u8 unused_1_2:1;
    u8 attacker_atk_zeroed:1; /* Fairy Box: the battle treats the attacker's ATK as 0 */
    u8 ended:1;
    u16 attacker:8 __attribute__((packed));
    u16 target:8 __attribute__((packed)); /* the location of the attacked monster, 0xFF none */
    u16 target_defense_position:1;        /* the target card's position when the attack was declared */
    u16 target_face_up:1;
    u16 unused_3_7:1;
    u8 unused_4[6];
    BattleStep8 step;
    u8 substep;
    u8 unused_C[4]; /* cleared with step and substep, never read */
    struct BattleSide sides[2];
    u8 unused_40[4];
    s32 values[2]; /* what the battle picture compares, by player */
    BattleShown16 shown;
    u8 unused_4E[2];
    u8 unused_50[0xC];
    u8 monsters[5]; /* the attacked player's when the attack was declared, LOCATION_NONE for an empty zone */
    u8 unused_61[3];
};
ASSERT_SIZE(BattleState, 0x64); /* cleared by ClearDuel */

extern struct BattleState BattleState;
extern struct BattleState AiBattleState; /* an attack the AI tries out (WeighAttack) */

#endif
