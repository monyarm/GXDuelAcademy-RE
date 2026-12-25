#ifndef TUTORIAL_H
#define TUTORIAL_H

/* the deck edit tutorial (scripts and hand positions in tutorial.json) */
struct Tutorial
{
    u8 running:1; /* a text of it is on the screen */
    u16 script:8 __attribute__((packed));
    u32 step:8 __attribute__((packed));
    u16 portrait:12; /* of who talks: bits 0..6 the slot (duelist_bmp_root), bit 7 set once it is loaded */
    u8 revealing:1;  /* the page appears line by line (window 0) */
    u8 text_over:1;
    u8 page_over:1;
    u8 clear_page:1; /* before the next one */
    u8 unk_4_1:7;
    u8 unk_5;
    u16 text_end; /* where the text ends: the column, the line in the upper byte */
    u16 revealed; /* up to where: x, y in the upper byte */
    u8 text_color:4;
    u8 unk_A_4:4;
    u8 unk_B;
    const char *text; /* the rest of it */
    u8 state;
    u8 page_state;
    u8 frames;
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

enum TutorialStepKind
{
    TUTORIAL_TEXT = 0, /* `what` the duelist who says it, `arg2` the help text */
    TUTORIAL_HAND = 1, /* `what` its position, `arg2` for how many frames */
    TUTORIAL_LIST_COMMAND = 2,
    TUTORIAL_WAIT = 3,          /* `arg2` frames */
    TUTORIAL_WAIT_FOR_LIST = 4, /* until nothing moves */
    TUTORIAL_SOUND = 5,
    TUTORIAL_NOTHING = 6,
};

struct TutorialStep
{
    u8 kind:4;
    u8 unk_0_4:4;
    u8 unk_1;
    u16 what;
    u16 arg;
    u16 arg2;
};
extern const struct TutorialStep *const tutorial_scripts[];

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
