#ifndef TARGET_SELECT_H
#define TARGET_SELECT_H

enum Phase
{
    PHASE_DRAW = 0,
    PHASE_STANDBY = 1,
    PHASE_MAIN_1 = 2,
    PHASE_BATTLE = 3,
    PHASE_MAIN_2 = 4,
    PHASE_END = 5,
    PHASE_BETWEEN_TURNS = 6,
} __attribute__((packed));

struct TargetSelect
{
    u8 field[2][11]; /* per player: 5 monster, 5 spell/trap, 1 field zone; card-location bytes */
    u8 unk_16[2];
    u8 unk_18_0:1;
    u8 unk_18_1:1;
    u8 unk_18_2:4;
    u8 duel_over:1;
    u8 unk_18_7:1;
    u8 unk_19[3];
    u16 turn; /* from 1 on */
    u8 unk_1E_0:1;
    u8 turn_player:1;
    enum Phase phase:3;
    u8 unk_1E_5:1;
    u8 unk_1E_6:2;
    u8 unk_1F_0:5;
    u8 duel_result:3; /* enum DuelResult */
    u8 unk_20_0:1;
    u8 unk_20_1:1;
    u8 unk_20_2:1;
    u32 unk_20_3:8;
    u32 puzzle_retries:4; /* left, 9 at first */
    u16 phase_step:8 __attribute__((packed));
    u16 phase_substep:8 __attribute__((packed));
    u16 unk_20_31:1;
    u32 unk_24_0:15;
    u16 phase_state:8 __attribute__((packed)); /* where the running duel_phase_steps entry is */
    u16 phase_frames:8 __attribute__((packed));
    u16 unk_24_31:8 __attribute__((packed));
    u16 unk_28_7:8;
    u32 unk_28_15:8;
    u16 unk_28_23:8 __attribute__((packed));
    u8 unk_28_31:1;
    u8 unk_2C;
    u8 unk_2D[3];
    u32 unk_30_0:8;
    u8 linked:1; /* the player with the other GBA is asked: answer comes over the link */
    u8 asking:1; /* until the answer has come */
    /* asked of the player (SetTargetSelectRequest, FlushTargetSelectRequest) */
    u8 request_player:1;
    u8 unk_30_11:1;
    u16 request:6 __attribute__((packed));
    u32 unk_30_18:14;
    u16 request_args[8]; /* or a list behind its length (RequestTargetSelectList) */
    u8 action_step;      /* where the action being carried out is */
    u8 unk_45;
    u16 answer; /* a location, yes or no, ... by request */
    u16 unk_48;
    u8 unk_4A[0xC];
    u16 empty_cursor;   /* where PickFieldLocation found no card */
    u8 picked_location; /* card-location byte PickFieldLocation put here, LOCATION_NONE for none */
    u8 unk_59_0:1;
    u32 unk_59_1:8 __attribute__((packed));
    u8 unk_5A_1:4;
    u8 unk_5A_5:3;
    u8 unk_5B;
    u16 unk_5C;
    u8 unk_5E[6];
};
ASSERT_SIZE(TargetSelect, 0x64);

extern struct TargetSelect TargetSelect;

#endif
