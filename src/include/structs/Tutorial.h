#ifndef TUTORIAL_H
#define TUTORIAL_H

/* the deck edit tutorial (scripts and hand positions in tutorial.json) */
struct Tutorial
{
    u8 running:1;
    u8 unk_0_1:7;
    u8 unk_1;
    u16 unk_2_0:1;
    u16 portrait:12; /* of who talks: bits 0..6 the slot (duelist_bmp_root), bit 7 set */
    u16 unk_2_13:1;
    u16 unk_2_14:1;
    u16 unk_2_15:1;
    u8 unk_4_0:1;
    u8 unk_4_1:7;
    u8 unk_5;
    u16 text_end; /* where the text ends: the column, the line in the upper byte */
    u16 unk_8;
    u8 unk_A_0:4;
    u8 unk_A_4:4;
    u8 unk_B;
    void *unk_C;
    /* the hand pointing at something (ShowTutorialHand) */
    u8 hand_step;
    u8 unk_11;
    u8 hand_frames;
    u8 unk_13;
};

extern struct Tutorial Tutorial;

/* where the hand points: the mode, then x and y */
struct TutorialHandPosition
{
    u32 mode:4;
    u32 unk_0_4:28;
    u32 position; /* x | y << 16 */
};
extern const struct TutorialHandPosition tutorial_hand_positions[];

struct TutorialCard
{
    u8 deck:4;
    u8 unk_0_4:4;
    u8 unk_1;
    u16 card; /* CARD_ */
    u8 in_side_deck:1;
    u8 unk_4_1:7;
    u8 unk_5[3];
};
extern const struct TutorialCard tutorial_cards[];

#endif
