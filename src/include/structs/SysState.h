#ifndef SYS_STATE_H
#define SYS_STATE_H

#include "characters.h"
#include "rooms.h"
#include "event_ids.h"

#include "duels.h"
#include "structs/TextBox.h"

#include "structs/LayerManager.h"
#include "structs/CopyQueue.h"
#include "structs/OptionPicker.h"
#include "structs/Dialogue.h"
#include "structs/Sprite.h"

/* the parameters of one affine transformation lie between the attributes of four OAM entries */
struct ObjAffine
{
    u16 attributes_0[3];
    s16 pa;
    u16 attributes_1[3];
    s16 pb;
    u16 attributes_2[3];
    s16 pc;
    u16 attributes_3[3];
    s16 pd;
};

struct OamEntry
{
    u16 attribute_0;
    u16 attribute_1;
    u16 attribute_2;
    s16 affine;
};

#define OAM_ENTRIES         128
#define OAM_AFFINE_MATRICES 32

/* the same as entries, which AddOamEntry fills */
struct OamBuffer
{
    struct OamEntry entries[OAM_ENTRIES];
    u8 count;
    u8 affine_count; /* matrices in use */
    u8 unused_402[2];
};

#define OAM_BUFFER ((struct OamBuffer *)SysState.obj_affine)

typedef s32 (*ScreenFunc)(void);

/* the types of duel_runners */
enum DuelKind
{
    DUEL_KIND_LINK = 1,
    DUEL_KIND_CHARACTER = 2,
    DUEL_KIND_POOL = 3, /* a timed duel */
    DUEL_KIND_DEMO = 4,
    DUEL_KIND_EXAM = 5,
};
typedef enum DuelKind DuelKind16 __attribute__((mode(HI)));

/* SysState.duel of a DUEL_KIND_EXAM: what the exam asks for */
enum PracticalExam
{
    PRACTICAL_EXAM_BATTLE = 0,
    PRACTICAL_EXAM_SPELLS = 1,
    PRACTICAL_EXAM_TRAPS = 2,
    PRACTICAL_EXAM_DAMAGE = 3, /* by effects */
    PRACTICAL_EXAM_FUSION = 4,
    PRACTICAL_EXAM_RITUAL = 5,
    PRACTICAL_EXAM_SPECIAL_SUMMON = 6,
};

enum DuelResult
{
    DUEL_WON = 1,
    DUEL_LOST = 2,
    DUEL_DRAWN = 3,
    DUEL_TIMED_WON = 4,
    DUEL_TIMED_LOST = 5,           /* or drawn */
    DUEL_RESULT_TWO_BYTES = 0xFFF, /* no value: gives the packed enum its size */
} __attribute__((packed));
typedef enum DuelResult DuelResult16 __attribute__((mode(HI)));

enum WinReason
{
    WIN_REASON_LIFE_POINTS = 1,
    WIN_REASON_NO_CARD_TO_DRAW = 2,
    WIN_REASON_EXODIA = 3,
    WIN_REASON_DESTINY_BOARD = 4,
    WIN_REASON_FINAL_COUNTDOWN = 5,
    WIN_REASON_TIME_UP = 6,
} __attribute__((packed));

/* SysState.gfx_flags; screens also set bits 1 and 5, which nothing reads */
enum GfxFlag
{
    GFX_SPRITES = 1,          /* UploadOam copies the sprites each frame */
    GFX_COPY_BY_CPU = 0x1000, /* CopyData, else by DMA */
    GFX_COPY_BY_BIOS = 0x2000,
};
typedef enum GfxFlag GfxFlag16 __attribute__((mode(HI)));

struct SysState
{
    u32 random_seed;       /* Random() state */
    u8 irq_handler[0x140]; /* copied IrqHandler, the interrupt vector */
    /* 1: a VBlank came, 2: its handler is running (VBlankIntr); the doubled reads of the original's
       code show a volatile bitfield */
    volatile u16 vblank_flags:16;
    /* keys as KEYINPUT bits, set each frame by KeyHandling */
    u16 keys_held;
    u16 keys_pressed; /* that went down this frame, or are repeated */
    u16 keys_released;
    u16 repeat_keys_held; /* the keys held when the repeat timer started */
    u16 keys_repeated;    /* what the timer repeats once it runs out */
    u16 repeat_mask;
    u16 repeat_timer:5;
    u16 repeat_delay:5;
    u16 key_log_next:6; /* only counts to 15 */
    u16 key_log[16];    /* the last keys pressed (IsKonamiCodeEntered) */
    GfxFlag16 gfx_flags;
    u8 unused_176[0x46];
    struct ObjAffine *obj_affine; /* the OAM copy, seen as its affine parameters */
    struct LinkQueue *link_queue;
    struct CopyQueue *copy_queue; /* or NULL */
    struct Dialogue *dialogue; /* GetDialogueTiles and GetDialogueMap find its background's tiles and map */
    struct LayerManager *layers;
    struct TextBox *text_box;   /* the one shown, or NULL */
    struct SpriteList *sprites; /* the ones AllocateSprite and DrawSprites use, or NULL */
    struct OptionPicker *option_picker;
    struct ExamScreen *exam_screen;
    ScreenFunc screen;
    void (*vblank_callback)(void);
    void (*vblank_callback_2)(void);
    void (*frame_callback)(void); /* RunMainLoop's */
    u8 fade:6;                    /* 0 shown .. 31 black (FadeOut, FadeIn) */
    u16 unused_1F0_6:8 __attribute__((packed));
    /* the steps of the screens running inside each other (game/steps.h), outermost first */
    u16 step_0:8 __attribute__((packed));
    u16 step_1:8 __attribute__((packed));
    u32 step_2:8 __attribute__((packed));
    u16 step_3:8 __attribute__((packed));
    u16 step_4:8 __attribute__((packed));
    u16 unused_1F6_6:10;
    u8 unused_1F8[2];
    u16 frame_count;
    u16 vblank_count;
    u16 vblank_timer:15; /* counts while the next bit is set */
    u16 vblank_timer_on:1;
    u16 last_sfx_frame;
    u8 new_game:1;
    u8 resume_day_music:1; /* a link error stopped it */
    u8 on_ds:1;
    u8 unused_202_3:5;
    u8 unused_203[1];
    u16 (*run_duel)(void); /* the duel StartDuel set up: a step until it returns 1 */
    DuelKind16 duel_kind:3;
    u16 duel_linked:1;
    u16 duel_opponent:6; /* enum Character, or the deck pool's deck */
    enum WinReason win_reason:3;
    enum DuelResult duel_result:3;
    Duel16 duel;
    u16 staked_card;            /* against Titan, 0: none */
    u16 written_exam_correct:4; /* 10 points each */
    u16 timed_duel_score:7;
    u16 practical_exam_grade:9 __attribute__((packed));
    u8 unused_210_4:4;
    u8 unused_211[1];
    Event16 event;     /* the script the room screen starts with */
    u16 unused_214;    /* cleared on map entry and each day; never read */
    u16 unused_216[4]; /* likewise */
    u16 days_passed;   /* since the date was last shown (AdvanceTime) */
    u16 map_area;      /* the map cursor starts there; 0xFFFF: where the player is */
    u8 date_shown:1;   /* today's, on a black screen (ShowDate) */
    u8 room_visited
        :2; /* in this part of the day; 2 and 3 after a mail on the last night of the week (LeaveRoomForWeekend) */
    u8 advance_day_pending:1;
    u8 first_night_handled:1;
    u8 rooms_set_up:1; /* for this part of the day (SetUpPartOfDay) */
    u8 mail_waiting:1; /* the PDA opens with this mail (RunPdaNewMail) */
    u16 mail:8;
    Room16 mail_duel_room:8 __attribute__((packed)); /* of the duel MAIL_ACCEPTS_DUEL is about */
    Character16 mail_character:8;
    Room16 mail_room:8 __attribute__((packed));
    u8 timed_duel_selected:1;
    u8 unused_224_24:8;
    u32 unused_228_0:10;
    u16 duel_step:8 __attribute__((packed));
    u16 duel_substep:8 __attribute__((packed));
    u32 unused_228_26:6;
    u8 unused_22C[4];
};
ASSERT_SIZE(SysState, 0x230);

extern struct SysState SysState;

#define WAIT_FOR_VBLANK()        \
    SysState.vblank_flags &= ~1; \
    while (!(SysState.vblank_flags & 1))

#endif
