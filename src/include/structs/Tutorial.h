#ifndef TUTORIAL_H
#define TUTORIAL_H

/* the deck edit tutorial (scripts and hand positions in tutorial.json) */
struct Tutorial
{
    u8 running:1; /* a text of it is on the screen */
    u16 script:8 __attribute__((packed));
    u32 step:8 __attribute__((packed));
    u16 portrait:12; /* of who talks: TUTORIAL_PORTRAIT and the rest below */
    u8 revealing:1;  /* the page appears line by line (window 0) */
    u8 text_over:1;
    u8 page_over:1;
    u8 clear_page:1; /* before the next one */
    u8 unused_4_1:7;
    u8 unused_5;
    u16 text_end; /* where the text ends: the column, the line in the upper byte */
    u16 revealed; /* up to where: x, y in the upper byte */
    u8 text_color:4;
    u8 unused_A_4:4;
    u8 unused_B;
    const char *text; /* the rest of it */
    u8 state;
    u8 page_state;
    u8 frames;
    u8 unused_13;
};

extern struct Tutorial Tutorial;

/* the parts of `portrait`: the slot (duelist_bmp_root), whether it is loaded, the expression */
#define TUTORIAL_PORTRAIT               (Tutorial.portrait & 0x7F)
#define TUTORIAL_PORTRAIT_LOADED        (Tutorial.portrait & 0x80)
#define TUTORIAL_EXPRESSION             (Tutorial.portrait >> 8)
#define SET_TUTORIAL_PORTRAIT(slot)     Tutorial.portrait = (Tutorial.portrait & 0xF80) | ((slot) & 0x7F)
#define SET_TUTORIAL_PORTRAIT_LOADED()  Tutorial.portrait = (Tutorial.portrait & 0xF7F) | 0x80
#define FORGET_TUTORIAL_PORTRAIT()      Tutorial.portrait = Tutorial.portrait & 0xF7F /* to load it again */
#define SET_TUTORIAL_EXPRESSION(number) Tutorial.portrait = (Tutorial.portrait & 0xFF) | ((number) & 0xF) << 8

/* where the hand points: the mode, then x and y */
struct TutorialHandPosition
{
    u32 mode:4;
    u32 unused_0_4:28;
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
    u8 unused_0_4:4;
    u8 unused_1;
    u16 what;
    u16 arg;
    u16 arg2;
};
extern const struct TutorialStep *const tutorial_scripts[];

struct TutorialCard
{
    u8 deck:4;
    u8 unused_0_4:4;
    u8 unused_1;
    u16 card; /* CARD_ */
    u8 in_side_deck:1;
    u8 unused_4_1:7;
    u8 unused_5[3];
};
extern const struct TutorialCard tutorial_cards[];

#endif
