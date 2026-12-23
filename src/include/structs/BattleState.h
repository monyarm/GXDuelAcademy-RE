#ifndef BATTLE_STATE_H
#define BATTLE_STATE_H

/* the attack being carried out (the battle steps _F_08062E78, _F_08067E60, ... run) */
struct BattleState
{
    u8 unk_0_0:1; /* set when an attack is declared (_F_08007A08) */
    u8 unk_0_1:1;
    u8 unk_0_2:6;
    u8 unk_1_0:3;
    u8 unk_1_3:1;                           /* set by action 101 */
    u8 ended:1;                             /* set by action 100 (ActionEndBattle) */
    u32 attacker:8 __attribute__((packed)); /* the location of the attacking monster */
    u16 target:8 __attribute__((packed));   /* the location of the attacked monster, 0xFF none */
    u16 unk_3_5:3;
    u8 unk_4[6];
    u8 step; /* the step of the battle */
    u8 substep;
    u8 unk_C[0x58];
}; /* size 0x64 (cleared by _F_08022B6C) */

extern struct BattleState BattleState;

#endif
