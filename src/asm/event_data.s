event_data:
    .asciz "reserve"
    .asciz "Try $m00014#kCheck $m00023"
    .byte 0x00
    .asciz "P."
    .byte 0x00
    .asciz "(Will you duel?)"
    .byte 0x00
    .asciz "There's a Forbidden Card in your Deck.  Will you reconstruct your Deck?"
    .asciz "You have at least 2 copies of the same Limited Card in your Deck.  Will you reconstruct your Deck?"
    .byte 0x00
    .asciz "You have 3 copies of the same Semi-Limited Card in your Deck.  Will you reconstruct your Deck?"
    .byte 0x00
    .asciz "You do not have enough cards in your Deck.  Will you reconstruct your Deck?"
    .asciz "Students!#nThe \" @3Forbidden/#nLimited Cards@7 \" have changed!#nCheck it out!"
    
    .include "location_titles.S"

    .asciz "(Tomorrow is Saturday.)"
    .asciz "(Tomorrow is Sunday.)"
    .asciz "(I'm so tired...)"
    .asciz "(Where should I go today?)"
    .byte 0x00
    .asciz "(Another week, another adventure!)"
    .byte 0x00
    .asciz "Use PDA"
    .asciz "Look at tutorial"
    .byte 0x00
    .asciz "Go to sleep"
    .asciz "You can now send mail to @4%s@7!"
    .byte 0x00
    .asciz "(Time to start school!)"
    .asciz "You have mail."
    .byte 0x00
    .asciz "Do \"Timed Duel\""
    .asciz "(Select new $C3dorm$C1.)"
    .byte 0x00
    .asciz "(First, it's the written exam.)"
    .asciz "(Next, it's the skill exam.)"
    .byte 0x00
    .asciz "\"Timed Duel\" Rules#r1) The Duel starts on your turn.#r2) You must win during your turn.#r3) If you do not win within the time limit, you fail.#r4) You will also fail if you and your opponent's LP become 0 at#kthe same time or you are unable to draw a card.#r5) Unlike a normal Duel, you can look at your opponent's hand and face-down cards#kanytime you like.#r6) You can also check the cards in your Deck anytime you like."
    .byte 0x00
    .asciz "Time Limit: %d min %d sec"
    .asciz "You have a $C3practical exam$C1 this afternoon!"
    .asciz "The Dorm Switch Exam is finished!#rWait for your results!"
    .asciz "Will you hear the \"Timed Duel\" rules?"
    .asciz "Next Friday is the Dorm Switch Exam."
    .byte 0x00
    .asciz "$m00070 #rThe theme of the practical exam will be \"$C3Battle$C1!\"#rYou must defeat many monsters and deal as much damage as you can in battle!"
    .byte 0x00
    .asciz "$m00070 #rThe theme of the practical exam will be \"$C3Spells$C1!\"#rYou should know by now that Spells are the foundation of any Duel.#rLet's see how skillfully you use Spells during the Duel."
    .asciz "$m00070 #rThe theme of the practical exam will be \"$C3Traps$C1!\"  You're gonna love this!#rYou'll never be an expert duelist if you don't use Traps to frustrate your opponent.#kGot it, young scholar?#rLet's see you stop your opponent's strategy using your Trap Cards."
    .asciz "$m00070 #rThe theme of the practical exam will be... \"$C3Direct Damage$C1!\"#kI loooove the sound of that!#rDo you have the skills to damage your opponent outside of battle?"
    .byte 0x00
    .asciz "$m00070 #rI've decided the theme of the practical exam will be \"$C3Fusion Summons$C1!\"#rYou have to Fusion Summon monsters during this Duel.#rNot only do you need Fusion Monsters, you also need the correct Spell Cards in your Deck.#kIf you don't, detention will be the least of your worries!"
    .asciz "$m00070 #rThe theme of the practical exam will be \"$C3Ritual Summons$C1!\"#rYou must Ritual Summon monsters during this Duel.#rDon't forget to put Ritual Monsters and Ritual Spells in your Deck."
    .asciz "$m00070 #rThe theme of the practical exam will be \"$C3Special Summons$C1!\"  This will be the hardest test yet!#rThe key to passing this exam is to Special Summon as many monsters as possible.#rSince I'm feeling so generous, let me give you a hint.#kThere are many different ways to Special Summon monsters.#rYou should gear your Deck for that.#kWhat?  You didn't like my hint?  Well... maybe I don't like you!"
    .asciz "$m00067#rThe theme of this practical exam will be \"$C3Battle$C1.\"#rThe key is to defeat many monsters and deal as much damage as you can in battle."
    .asciz "$m00067#rThe theme of this practical exam will be \"$C3Spells$C1.\"#rThe key is using as many Spells as possible during the Duel."
    .asciz "$m00067#rThe theme of this practical exam will be \"$C3Traps$C1.\"#rThe key is using as many Traps as possible during the Duel."
    .asciz "$m00067#rThe theme of this practical exam will be \"$C3Direct Damage$C1.\"#rThe key is to deal damage outside of battle during the Duel."
    .byte 0x00
    .asciz "$m00067#rThe theme of this practical exam will be \"$C3Fusion Summons$C1.\"#rThe key is to Fusion Summon as much as possible during the Duel."
    .asciz "$m00067#rThe theme of this practical exam will be \"$C3Ritual Summons$C1.\"#rThe key is to Ritual Summon as much as possible during the Duel."
    .asciz "$m00067#rThe theme of this practical exam will be \"$C3Special Summons$C1.\"#rThe key is to Special Summon monsters to the Field as much as possible during the Duel."
    .asciz "Is your Deck ready?"
    .asciz "Next Friday will be the $C3Dorm Switch Exam$C1.#rAs you already know, the $C3Dorm Switch Exam$C1 consists of#rthe $C3written exam$C1#kand the $C3practical exam$C1.#kYou heard me - 2 parts.#rIn the $C3written exam$C1, there will be a $C3quiz$C1 on basic dueling facts.#rOh, one more thing.#kTo make sure you know all the card rules, you must also take the \"$C3Timed Duel$C1.\"#rIn the $C3practical exam$C1, you'll Duel under a different theme each time.#rDuel Academy's excellent $C4proctors$C1 will duel against you.#rNow it doesn't matter if you win or lose!#rYour grade will be based on whether you obeyed the theme or not. #rNow then, I'll announce the theme of the $C3practical exam$C1.  I hope you have your notepad ready."
    .byte 0x00
    .asciz "(Oh yeah, I have something to do today...)"
    .byte 0x00
    .asciz "(I'm so nervous that I don't think I can sleep yet...)#r(I'll go somewhere to calm my nerves.)"
    .byte 0x00
    .asciz "You can retry until 10 times in Skill Exam.#rBut your point decrements 10pts by 1 retry."
    .byte 0x00
    .asciz "Day"
    .asciz "January"
    .asciz "February"
    .byte 0x00
    .asciz "March"
    .asciz "April"
    .asciz "May"
    .asciz "June"
    .byte 0x00
    .asciz "July"
    .byte 0x00
    .asciz "August"
    .byte 0x00
    .asciz "September"
    .asciz "October"
    .asciz "November"
    .byte 0x00
    .asciz "December"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "!"
    .asciz "?"
    .asciz "Duel"
    .byte 0x00
    .asciz "Cards arrived!"
    .byte 0x00
    .asciz "Shop"
    .byte 0x00
    .asciz "Lesson"
    .byte 0x00
    .asciz "Day of Exam"
    .asciz "Allowance"
    .asciz "New pack arrived!"
    .asciz "Forbidden/Limited Cards changed"
    .asciz "Card Collection Percentage#kWritten Exam#kYou've completed all Timed Duels...#kAnd you've won your fair share of Duels...#rExcellent!  Congratulations!#kYou're finally \"$l01!\""
    .asciz "Not only have you gathered all the cards, but you also passed the written exam and the Timed Duel.#rYou've also won a plenty of Duels.#rCongratulations!#nFrom now on, you're \"$l02!\""
    .asciz "You've managed to collect all the cards.#rYou did it!  You earned the title \"$l03!\""
    .asciz "Not bad - you cleared all the Timed Duels.#r... Fine.  I'll give you the title \"$l04!\""
    .byte 0x00
    .asciz "You answered a lot of written exam questions.#rYou deserve to be called \"$l05!\""
    .asciz "You've won over 100 Duels!#rYour new title is#n\"$l06!\""
    .byte 0x00
    .asciz "You've finally won 50 Duels.#nYou've also cleared over half the Timed Duels.#rI approve your rank of \"$l07.\""
    .byte 0x00
    .asciz "Since you've cleared 25 Timed Duels, you're now \"$l08!\""
    .asciz "You never gave up and won 30 Duels.#rYou fulfilled the obligations for the title \"$l09.\""
    .byte 0x00
    .asciz "Good, you're dueling.  You've won over 10 Duels.#rYou're no longer a beginner.  You're \"$l10.\"#rHowever, the road to \"$l01\" is still very far away.#rYou can't rest yet.  You have to keep dueling."
    .asciz "You've mastered the basics of dueling.#rAs \"$l11,\" keep dueling and gain more experience."
    .asciz "You're back to \"$l12.\"#rYour journey's only just begun!#nDon't give up!"
    .asciz "No wonder you're \"$l01.\"#kI admire your tenacity.#rKeep showing the entire school why you're \"$l01!\""
    .byte 0x00
    .asciz "You're working hard as \"$l02.\"#rI'll give you a hint on how to become the $C3King$C1!#rYou have to have a $C3written exam score of 60%$C1!#rNext, get $C310 wins from each of the duelists in the school$C1!#rIf you win that many, it'll be easy to win $C3a total of 200 Duels$C1.#rThat's the key to becoming \"$l01!\""
    .byte 0x00
    .asciz "This time, you remain at \"$l03.\"#rYou've stalled when the title of $C3King$C1 is in your sights?#nThat's not like you.#rGet at least $C340% on your written exam$C1!#rThat's the only way to keep advancing!"
    .byte 0x00
    .asciz "You've fulfilling your rank as \"$l04.\"#kBut you're not good enough to become King of Games yet.#rTo rise to the next rank...#nto show you've mastered all the combos...#rIncrease your $C3card collection percentage to 100%$C1!"
    .byte 0x00
    .asciz "I'm keeping you at \"$l05!\"#rHowever, if you want to become the best, you must learn to think logically.#rI know you can $C3clear all the Timed Duels questions correctly$C1!"
    .byte 0x00
    .asciz "Looking at your dueling history, you're fine as \"$l06.\"#rYou should now learn more about the cards.#rTry to get $C320% on the written exam score$C1!#rIf you can't do that, I don't think you're an \"$C3Honored Duelist$C1.\""
    .byte 0x00
    .asciz "Nice!#nThat's the spirit!#rHowever, to break the \"$l07\" barrier, you need to $C3win at least 100 Duels$C1!#rKeep dueling,#n$p00!"
    .byte 0x00
    .asciz "You'll remain at \"$l08,\" but...#kIf you keep winning Duels and polish your strategies, you can keep moving up!#r$C3Win at least 50 Duels and answer 50 Timed Duels correctly$C1.#nGot it?#rThose are the requirements to open the road to your future!"
    .byte 0x00
    .asciz "You're deserving of \"$l09.\"#kYou can keep dueling, but shouldn't you take a look at the $C3Timed Duels$C1?#rIf you want to rise to the next rank, answer $C325 Timed Duels questions correctly$C1."
    .byte 0x00
    .asciz "Your title isn't going to change this time.#rAre you happy staying at \"$l10?\"#rIf you're aiming higher, $C3win at least 30 Duels$C1.#rShow me that you got what it takes to become a champion!"
    .byte 0x00
    .asciz "You're still a beginner as \"$l11.\"#rIf you don't want to be a \"$C3Novice$C1,\" anymore, $C3win at least 10 Duels$C1.#rNever forget to duel!"
    .byte 0x00
    .asciz "Too bad, but your title doesn't change, \"$l12\".#rIf you're serious about becoming the best,  $C3win at least 10 Duels$C1.  I believe in you."
    .byte 0x00
    .asciz "Sorry, but you're still \"$l13.\"#rIf you don't want to remain a weakling...#r$C3Win at least 10 Duels$C1!"
    .byte 0x00
    .asciz "Sorry, but you've fallen in rank to\"$l02.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l03.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l04.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l05.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l06.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l07.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l08.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l09.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l10.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l11.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l12.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Sorry, but you've fallen in rank to\"$l13.\"#rDon't get discouraged - keep working to get your rank back!"
    .asciz "Due to your results, you can choose between...#r\"$y2\"#n\"$y1\"#n\"$y0\"#rYou can enter 1 of the 3 dorms.#rNow choose!"
    .asciz "Due to your results, you can choose between...#r\"$y1\"#n\"$y0\"#rYou can enter 1 of the 2 dorms.#rNow choose!"
    .byte 0x00
    .asciz "Due to your results, your dorm is \"$y0!\"#kStudy hard!"
    .asciz "Understood.#kI expect you to study hard at $y0!"
    .asciz "Understood.#kI expect you to study hard at $y1!"
    .asciz "Understood.#kI expect you to study hard at $y2!"
    .asciz "Understood.#kStarting tonight, I expect you to hit the books at $y0!"
    .byte 0x00
    .asciz "Understood.#kStarting tonight, I expect you to hit the books at $y1!"
    .byte 0x00
    .asciz "Understood.#kStarting tonight, I expect you to hit the books at $y2!"
    .byte 0x00
    .asciz "Yaaaaawn...#rI pulled an all-nighter studying...#kSo I know I'm gonna ace the test...#rYaaaaawn..."
    .byte 0x00
    .asciz "Hey chill out, $p00!#kOr you're gonna burn yourself out before the afternoon test.#rJust relax!"
    .asciz "Written exams are my specialty.#rSorry ol' chap, but I'll get the highest score."
    .byte 0x00
    .asciz "Good morning.#nHow do you feel today?#rIf you studied properly, you should do fine.#kGood luck!"
    .asciz "...Oh man!#nI fell asleep again.#rOh well, what's done is done.  Just gotta focus on the practical exam!"
    .byte 0x00
    .asciz "......Wha-!?#rAww man, I slept through the entire thing...#kAnd I pulled an all-nighter too.#nWhat a waste..."
    .asciz "#>0_044Huh? What's my secret of acing the exam?#r#>0_041Simple, actually.#kJust know all the solutions."
    .asciz "You can't slack now!#nYou still have the practical exam in the afternoon.#kYou better be ready."
    .asciz "#>0_015That's game!#nThe practical exam was a piece of cake!#r#>0_011No more classes today!  I'm gonna go home and duel $p02!"
    .asciz "Sigh... I flunked.  Again.#rI'll never be $l01."
    .asciz "I'm shocked that I did not achieve a high grade on the practical exam.#rBut this is not an issue.#nMy written portion was quite excellent."
    .byte 0x00
    .asciz "How did you do?#nPretty good by the looks of it.#rHow did I do?#nI'll leave that to your imagination."
    .asciz "Congratulations, you passed!"
    .byte 0x00
    .asciz "Your score wasn't good enough to pass."
    .byte 0x00
    .asciz "(I don't have to take the test, so I'm free as a bird!)"
    .asciz "(There's nothing special I have to do this afternoon.)"
    .byte 0x00
    .asciz "(Everyone's nervous about the test results.)"
    .byte 0x00
    .asciz "We now have a new $l01!#rYour name will be engraved forever in the annals of Duel Academy history!#r#>0_312Congratulations, $p00!"
    .asciz "Welcome, $p00.#nTake a look around!"
    .asciz "Come on in!$t"
    .asciz "Anything catch your eye?"
    .byte 0x00
    .asciz "What would you like?"
    .byte 0x00
    .asciz "Is this okay?"
    .asciz "Are you sure?"
    .asciz "You're not going to buy anything?"
    .asciz "You're leaving already?"
    .asciz "You don't want it?"
    .byte 0x00
    .asciz "You don't like it, huh?"
    .asciz "Do you buy anything else?"
    .asciz "You want anything else?"
    .asciz "I'm sorry, but it's sold out."
    .asciz "Sorry, but we ran out of packs."
    .asciz "We have a new pack today."
    .asciz "Thank you!"
    .byte 0x00
    .asciz "Thanks!$t"
    .asciz "Please come again!"
    .byte 0x00
    .asciz "Catch you again!$t"
    .byte 0x00
    .asciz "Whoa!  $p00, you're now $L.#rSweet!  But that doesn't mean you're better than me!#r#>0_015Let's keep duelin'!"
    .asciz "Come to think of it, when I was a kid, I used to hear monsters talk at night.#rI wake up in the middle of the night, and when I opened my card box...#rYeah, my monster cards were speaking.#k#>0_012Cool, huh?"
    .asciz "Man, I love dueling!#kEspecially with my buddies!#rThere's nothing I'd rather do!"
    .asciz "Which card do I love the most?#rWell, I love them all, but I guess it'll be...#n\"$c6311!\"#rEven my other heroes are scared of this lady."
    .byte 0x00
    .asciz "You're lucky that you're so good at dueling.#rMe?  If I was a car, I'd be a lemon.#kIf I was a stereo, I'd be an 8-track.#rSigh..."
    .byte 0x00
    .asciz "Huh?  You think I have two brothers?#r#>0_022Ha ha, that's not true.  I mean, Jaden is LIKE a brother...#kBut he's not my REAL brother.#rSometimes I wish he was, though."
    .asciz "Aww, man.  I thought I created an awesome Deck...#kBut it was totally filled with Forbidden Cards.#r#>0_021Making a Deck is soooo hard."
    .asciz "My awesome card is \"$c6175!\"#nI always keep one in my Deck.#r#>0_022It helps me get out of a lot of jams."
    .asciz "Like, it's weird.  When I'm dueling, I start to hear these strange voices.#rI wonder what they are.#nIt would be lishus if the monsters were talking to me!"
    .asciz "What's wrong, $p00?#nYou don't look so good.#r#>0_033Buck up, buddy  You don't want to flunk like me!#r#>0_031I totally know how you feel.  I've gone through hard times too.  But I believe in you!"
    .byte 0x00
    .asciz "My dad wants me to take over our family hot sauce business.#rYeah, you don't hear that everyday, huh $P00?"
    .byte 0x00
    .asciz "Yeah, my \"$c4348\" is totally lishus!#rIt reminds me of my mom back home.#nIt's like she's watching over me."
    .asciz "$p00, so you're $Y.#nIt's proof that you're mastering the complexities of Duel Monsters.#rMe?  I'll only enter $y2 when I become the top duelist in the school.#rAnd that day will come when I defeat $P01!"
    .asciz "One...#nTwo...#nDraw!#rOne...#nTwo...#nDraw!#rThis is how I train for a duel.#kWorking hard and calculating quantum duel formulas is the only way to become a dueling champion!#rOne...#nTwo...#nDraw!"
    .byte 0x00
    .asciz "How's the nerd $p04 doing?#rAs you can see, the nerd $p04 is feeling smashing as usual.#r......#n#>0_043Wait, don't call me the nerd!"
    .asciz "My best card?#kMY BEST CARD?!?#rIf you construct your Deck correctly, no card is better than another!#rOnly a fool would rest all his hopes on a single card!#r#>0_044...Hey!  Is that my \"$c5975?\"#k#>0_043Give that back!"
    .asciz "I know \"$c6018.\"#rThere's something special about that card.#r#>0_052I should put it in my Deck."
    .byte 0x00
    .asciz "$P01......#rWhenever I talk to him, he throws me off my game.#rHe really is something..."
    .byte 0x00
    .asciz "Looks like you're doing well, $p00.#rYou have a knack for catching the flow of a duel.   Just like $p01.#r#>0_053N-Not that I care.  I'm just pointing it out.  Don't get any funny ideas!"
    .byte 0x00
    .asciz "My favorite card?#kThat's a strange question to ask.#rI guess it'll be \"$c5767.\"#r#>0_053...How rude!#nIt is NOT \"$c6095!\""
    .byte 0x00
    .asciz "That slacker $P01!#kHe's screwing up all my plans!#r$p08 doesn't trust me anymore, my pride's shot... I hate him!"
    .asciz "Ha ha ha!#nWhat's wrong, $p00?#kDropping out already?#r#>0_063Just like the loser you are!#nIf you don't want to try, then get outta here!"
    .byte 0x00
    .asciz "Thank you, $p00.  You taught me a valuable lesson.#kYou taught me that there are bigger losers than me!#rCompared to you, I'm a champion!"
    .asciz "My main card, huh?#kFine, I'll tell ya!#nIt's this one!#rThat's right, this \"$c5811.\"#k#>0_063Hold on a sec!  Why are you here!?"
    .byte 0x00
    .asciz "The only way to understand another's soul is through dueling.#r$p00, maybe you'll learn what this means someday."
    .byte 0x00
    .asciz "...$p00,#nI hope you're paying attention to Forbidden Cards.#rYou can't duel any other students if you have Forbidden Cards in your Deck."
    .asciz "You've never met duelists as skilled as the ones in this school.#rBut don't worry.#kIf you believe in yourself, you'll find your way."
    .asciz "...My favorite card.#nI've never thought about that.#rIt must be a card that I can count on to win#kand to pull out a victory in a close duel.#rI'll think about it."
    .byte 0x00
    .asciz "Ho ho ho ho ho!#nMy hair?  It was cut by one of the top stylists in the world!#rA duelist must appear professional all the time.  That's something you should learn, young scholar!#r#>0_083What?  Bowl head?#nMy hairstyle is not a bowl!"
    .byte 0x00
    .asciz "Duel Academy is for the dueling elite.#rSo why does Chancellor $p31 think highly of that Slifer slacker?#rI don't get it!#nI don't get it at all!"
    .asciz "Shadow Games?#kHumph, those are nothing but fairy tales and myths.#rJust because you can't win your duels#rdoesn't mean you can blame it on such nonsense!"
    .byte 0x00
    .asciz "This school is for the best students with the top grades.#r#>0_083However...#kEver since $P01 showed up, our reputation has been plummeting.#rSomething must be done!"
    .asciz "Hey, $p00.#nIt seems like you have gotten used to living here.  Excellent!#r#>0_093But if you keep coming to me for your allowance, you will never stand on your own two feet.#r#>0_091Work hard so that you can make it on your own!"
    .asciz "I'm going to check out an ancient relic on this island.#r#>0_092It's like going on a picnic, don't you think?  No...?  Oh...#kAnyway, I'm looking forward to the lunch $P32 made me."
    .byte 0x00
    .asciz "In the past, alchemists used magical potions to make gold.#rIf I was able to do that, I wouldn't have to teach anymore.#rRight, $C4Pharaoh$C1?"
    .byte 0x00
    .asciz "What?!?#k$p00, you successfully transformed bread into $C3gold$C1?#rOkay, so you left a slice of bread out in the rain, and...#r#>0_094$p00, that's not $C3gold$C1!  That's mold!"
    .asciz "$P00, are you getting your exercise?#rDuels are fine, but exercise is important too.#nWhy don't you go run a few laps."
    .byte 0x00
    .asciz "My!  $p00, your eyes are bloodshot!#kYou were dueling with $p01 'til late at night, Weren't you?#r#>0_101Take these eyedrops and go to the nurse's office."
    .byte 0x00
    .asciz "Let me think...#kI guess I like volleyball better than tennis.#rBack in my day, I was known as the \"Queen of Smash!\"#r#>0_102Don't be so surprised!#nI'm not that old!"
    .byte 0x00
    .asciz "$p00.#nWas my last test difficult?#rI wanted to give an easier exam so everyone could pass, but...#r#>0_102But that wouldn't build character!"
    .asciz "Professor $p09?#r#>0_113How rude!  That's not the correct name.#nIt's $p10.#r#>0_111Wait...#nOr was it $p31?#r#>0_112Ha ha ha, I'm only kidding.  I'm $p11.#nSorry to scare you.#r#>0_114...By the way, who are you again?"
    .byte 0x00
    .asciz "Hi there, $p01.#rWhat?  You're $p04?#nOr are you $p06?#r#>0_112Ha ha ha, I'm just kidding.#rYou're $p00, right?#nI remembered all along.#r#>0_114...By the way, do you know who I am?"
    .asciz "Oh, it's you.#nUh, what was your name again?#r#>0_112Ha ha ha, I'm just kidding.#rYou're $p00, right?  I knew that all along.#r#>0_114...By the way, is it lunchtime yet?"
    .asciz "Ha ha ha.#nOf course you can't win just by studying the textbooks.#rHowever, to learn the various strategies you'll encounter,#rit's important to study up."
    .asciz "Recently, $p05 has been going out alone.#rLike, she hasn't told me or $p13 what she's up to.#k#>0_123I bet she's meeting her secret boyfriend.#r#>0_122She should just come clean and tell us!#nBut knowing $p05, she won't."
    .byte 0x00
    .asciz "Hey, $p00!#n#>0_122What's with the long face?#rHow dare you look sad when you're talking to someone as great as me!"
    .asciz "Men these days!  Losing their nerve...#nLeaving school...#kObsessed with dueling...#r#>0_123Talk about a bunch of losers!"
    .asciz "My favorite card?#kMine is \"$c5318.\"#rIt's way cool.#nUnlike SOME people I know!"
    .byte 0x00
    .asciz "Let me see... My schedule today is...#kA morning duel with $p04#kand a lunch duel with $p06.#r#>0_132Oh!  And a dinner duel with $P07! #r#>0_135You know I'm kidding, right?#k#>0_132...Right?"
    .byte 0x00
    .asciz "$p00, why did you become a duelist?#k#>0_132I know why I did.  I mean, check out all the hot guys who duel!#kThey're so cute!#kAnd dreamy!#r#>0_133Oops.#nI should wipe the drool."
    .byte 0x00
    .asciz "$p00, who was $p05 talking about when she said she has her eye on someone?#rDo you think it's $p01?#kOr $p04?#r#>0_132Me?  I like $P07!#r#>0_135Huh?#nOh $p00, there's no need to get jealous!"
    .byte 0x00
    .asciz "My fav card is \"$c5901!\"#r#>0_132I mean, he's just sooooo hot!"
    .byte 0x00
    .asciz "H-Hi...#n$p00, how are me?#r#>0_143I-I mean, how are you?#nI know I said it wrong!#rYou don't need to correct me, you meanie!"
    .asciz "H-Hi...#nHow are you, $p00?#r............#r#>0_143I-I-I gotta pull my together!#nI can't hold a conversation if I get all nervous!"
    .byte 0x00
    .asciz "H-Hi...#n$p00, how you are?  I mean, you are how?#rArgh!#nMy tongue's all tied!#r#>0_143Stop laughing at me!#nIt's not like I enjoy getting butterflies in my stomach!"
    .byte 0x00
    .asciz "M-My favorite card?#r...It's \"$c6125!\"#nWhat, you got a problem with that!"
    .byte 0x00
    .asciz "My...#r#>0_152My dream is to become a great game designer.  The greatest in history!"
    .byte 0x00
    .asciz "$p00, I thought of a new game.#rYou hide in a cardboard box and infiltrate your enemy's base.#r#>0_152Do you like it?#nI bet no one's ever tried this idea in a game before!"
    .byte 0x00
    .asciz "$p00, I thought of a new game.#rYou wear an alligator cap and sneak around in the jungle.#r#>0_152Do you like it?#nI bet no one's ever tried this idea in a game before!"
    .byte 0x00
    .asciz "My \"$c5201\" is my most precious card.#r#>0_152They're holding hands.  And dancing.  They're having so much fun."
    .asciz "Hello, $P00.#nHow are your alchemic studies?#r#>0_162Ha ha ha, surprised?#rYes, just for today...#nI'm pretending to be Professor $p09.#r#>0_163...Yay!#nMeow meow meow!  Wait, that's Pharaoh..."
    .asciz "Congratulations on your acceptance to Duel Academy.#rTo make things official, write your name on this document.#r#>0_162......Today, I'm pretending to be a $C4proctor$C1.#nScared ya, didn't I?"
    .byte 0x00
    .asciz "Get your name on!#kGet your blame on!#kNo, that's the wrong catchphrase...#r#>0_161I'm trying to be $P01, but I forgot what his line was.#r#>0_162Get your grime on!#k#>0_163......That one's totally wrong."
    .byte 0x00
    .asciz "The card \"$c5972\" gets my game on!#rNinjas are awesome!  They totally get my game on!#r...I don't think I'm using that line correctly."
    .byte 0x00
    .asciz "#>0_172One...#nTwo...#nDraw!#rOne...#nTwo...#nDraw!#r#>0_171What me doing?#kSame exercises training as $p04.  In $y1.#r#>0_172Me skills increased!#rOne...#nTwo...#nDraw!"
    .asciz "#>0_171What that, $p00?#nYou trouble drawing right card in duel?#rDo what me do.  Scream this:#r#>0_172ME DRAW RIGHT CARD!!!#k#>0_171You turn!#r#>0_172ME DRAW RIGHT CARD!!!"
    .byte 0x00
    .asciz "#>0_172Ahhh ahhh ahhh ah ah ahhh!#r#>0_171Me name not Tarzan.#rMe Damon.#nDamon me name.#r#>0_172Ahhh ahhh ahhh ah ah ahhh!"
    .asciz "You want see me best card?  Me draw it!#k#>0_172Me draw favorite card!#r#>0_173No way!#n\"$c4042?!?\""
    .asciz "The nuances of seances $t#kWhat was I singing?#r#>0_182It's the $p18 Seance Crew fight song.#r#>0_181Excuse me, no no no.#nOnly members can enter."
    .byte 0x00
    .asciz "Spiritual girl with the spiritual eyes $t#kWhat was I singing?#r#>0_182It's the $p18 Seance Crew power ballad.#r#>0_181Excuse me, no no no.#nOnly members can enter."
    .byte 0x00
    .asciz "Mystic man with the mystic mind $t#kWhat was I singing?#r#>0_182It's the $p18 Seance Crew anthem.#r#>0_181Excuse me, no no no.#nOnly members can enter."
    .asciz "My favorite card is \"$c4008.\"#rIt calls out to me.#rI wish I could meet and speak with him."
    .asciz "$P05?#rI guess she's good looking if you're into that kind of thing.#kAnd I guess she's not totally stupid.#r#>0_192But she's a sow compared to me!#kRight, $p00?"
    .asciz "Hi!#nI made a lunch just for you today, $p00!#k#>0_192Open wide!#r#>0_193How's it taste?#nIt's my special chocolate potato cake!#rDo you like it?"
    .asciz "#>0_193$P00!#rMr. $P00!#rSir $P00!#rThe honorable sir $P00!#r#>0_192...Hee hee.#nWhich one should I call you?"
    .asciz "What's up with that girl $P05?#kShe seems friendly with you, $p00.  Too friendly.#rCan it be?#nShe must love you!#kHow dare she steal my sweetie pie!"
    .asciz "#>0_202$P00!#rMr. $P00!#rSir $P00!#rThe honorable sir $P00!#r#>0_203Hmm, I wonder which one's best..."
    .asciz "What's up with that girl $P05?#kShe seems friendly with $p07.  Too friendly.#rCan it be?#nShe must love him!"
    .byte 0x00
    .asciz "#>0_201Hey, $p00.#nWhere ya goin'?#rWhat?#kYou're going to take a shower?#r#>0_203I-I'm fine.#nI'll go alone later...#r#>0_202Leave me alone!#nI SAID I'LL GO LATER!"
    .byte 0x00
    .asciz "This is my favorite card \"$c6390.\"#r#>0_203You can't fathom how hard it was to get the same card as $p07."
    .asciz "Duel duel duel!#nThat's all you talk about!#nDuel duel duel duel duel!#r#>0_213If you love dueling so much, why don't you enroll in a dueling school!#r#>0_211What?#nThis IS a dueling school?#k...Uh, yeah.  I knew that."
    .byte 0x00
    .asciz "You duel all morning, all night... Before breakfast, after breakfast, during breakfast!#r#>0_213If you love dueling so much, why don't you become the King of Games!#r#>0_211What?#nYou're trying to become the King of Games?#k...I see.  I guess I can respect that."
    .byte 0x00
    .asciz "Hey, $p00!#nHeard any interesting rumors lately?#rI'll pay ya good money for it."
    .byte 0x00
    .asciz "My top card is definitely \"$c6457!\"#r#>0_212But a kid like you probably doesn't know why."
    .asciz "Hey there, $p00!#k#>0_233WHAT?  You forgot my name again?#rJeez, this is the LAST time, alright?  Remember it!#nMy name is...#r#>0_232Oh! $p06!#nI'm coming right away!"
    .asciz "#>0_233Argh, that $p06!#k\"Go get me a soda!\" Why doesn't he get his own soda!!!#r#>0_232Oh! $p06!#nI'm coming right away!"
    .asciz "#>0_233Grr! \"Yes, Chazz!  Whatever you say, Chazz!\" #kStop being such a yes-man, Conklin!#r#>0_232It's not like I'M being one!"
    .byte 0x00
    .asciz "#>0_233You wanna know my favorite card?#r#>0_232You're weird, $p00!#nOf course it's \"$c5031!\"  What else can it be?#rSheesh!"
    .byte 0x00
    .asciz "Hey there, $p00!#k#>0_243WHAT?  You forgot my name again?#rJeez, this is the LAST time, alright?  Remember it!#nMy name is...#r#>0_242Oh! $p06!#nI'm coming right away!"
    .asciz "#>0_243Argh, that $p06!#k\"Go get me a lemon soda!\" But duh, he forgot to tell me what flavor!#r#>0_242Oh! $p06!#nI'm coming right away!"
    .asciz "#>0_243Grr! \"Yes, Chazz!  Whatever you say, Chazz!\" #kStop being such a yes-man, Topher!#r#>0_242It's not like I'M being one!"
    .asciz "My favorite card is actually \"$c5031.\"#rKeep it a secret, aight?"
    .byte 0x00
    .asciz "I'm so happy that such excellent students#khave chosen to attend my school.#r#>0_312I hope at Duel Academy, you'll learn a wide variety of dueling subjects#kand become a well-rounded member of duelist community."
    .asciz "#>0_312Ha ha ha, I like your spirit!#r#>0_311If you have so much energy left, maybe I should give you more homework.#k#>0_312Ha ha ha ha ha!"
    .byte 0x00
    .asciz "#>0_313A duel, like life, is not over until the very end.#r#>0_311There's always a combo that opens up hundreds of new possibilities.#rRemember that, $p00."
    .asciz "It's nice to focus on constructing a single Deck,#kbut it can be fun to create other types of unique Decks.#rYou may discover a new strategy that you didn't think of before."
    .asciz "#>0_321Psst, $p00!#nListen!  I've been thinking about dueling too.#r#>0_322I'll sound so cool!  \"I summon in Defense Position!\"#r#>0_323What?#nI can only Set in Defense Position?"
    .byte 0x00
    .asciz "#>0_321Psst, $p00!#nListen!  I've been thinking about dueling too.#r#>0_322\"I activate a Trap Card from my hand!\"  That's soooo nice!#r#>0_323What?#nI can't activate a Trap Card from my hand?"
    .asciz "#>0_321Psst, $p00!#nListen!  I've been thinking about dueling too.#r#>0_322I've been having trouble deciding whether to put 5 or 6 \"$c6031\" in my Deck.#r#>0_323What?#nI can only have up to 3 copies of the same card in my Deck?"
    .byte 0x00
    .asciz "#>0_321Psst, $p00!#nI just realized something incredible!#r#>0_322If I put only the 5 \"$C2Exodia$C1\" cards in my Deck, I can win on my first turn!  I'm a genius!#r#>0_323What?  I need to have at least 40 cards in my Deck?  What a bummer..."
    .asciz "#>0_331$p00!#n$p00!#rWho's the owner of Duel Academy?#rHe seems to talk a lot about \"loser dogs\" and \"chumps.\"#r#>0_332I wonder who it is."
    .byte 0x00
    .asciz "#>0_331$p00!#n$p00!#rDon't you think $P32 and $p13 sound the same?#rRumor has it that they also sound like $C2some Ojama fellow$C1...#r#>0_332Like weird..."
    .asciz "#>0_331$p00!#n$p00!#rDid you know $p06 has brothers?#rThe youngest is $C4Chazz$C1.#nThe oldest is $C4Slade$C1.#r#>0_332And the middle is named $C4Drdek$C1!#nThat's such a weird name!#r#>0_331Huh?#nThat's not his name?"
    .asciz "#>0_331$p00!#n$p00!#rI saw a strange man at $S15 yesterday.#r#>0_332He seemed really sad.  I wonder who it was.#r#>0_331...Huh?#nThat person is a professor?"
    .byte 0x00
    .asciz "(There's no one in front of the school...)"
    .byte 0x00
    .asciz "(No one is dueling...)"
    .byte 0x00
    .asciz "(It's not test time yet, so the arena is totally empty.)"
    .byte 0x00
    .asciz "(No one's here at this time.)"
    .asciz "(There's no one exercising.)"
    .byte 0x00
    .asciz "(Huh? No one's here.  I wonder if it's closed...)"
    .asciz "(Chancellor Sheppard is out.)"
    .asciz "(Dr. $p08 doesn't seem to be around.)"
    .asciz "(This is the $C3boys' dorm for Obelisk Blue$C1.)"
    .byte 0x00
    .asciz "(There's no one in the lobby.)"
    .byte 0x00
    .asciz "(I'm back in my room.  What should I do?)"
    .asciz "(This is the $C3girls' dorm for Obelisk Blue$C1.)"
    .asciz "(Phew, no one's here.)"
    .byte 0x00
    .asciz "(No one seems to be around...)"
    .byte 0x00
    .asciz "(I can see the $C3Ra Yellow dorm$C1.)"
    .asciz "(I guess no one's hungry.)"
    .byte 0x00
    .asciz "$m01140"
    .asciz "(No one's standing outside the $C3Slifer Red dorm$C1.)"
    .byte 0x00
    .asciz "$m01145"
    .asciz "$m01140"
    .asciz "(Professor $p09 isn't here...)"
    .byte 0x00
    .asciz "No one's here...  I guess they're all out.)"
    .asciz "(All I can hear are the splashing waves...)"
    .asciz "(Why is it so hot up in the mountains?)"
    .asciz "(I see no boats in the harbor...)"
    .asciz "Congratulations on your acceptance to Duel Academy.#rTo make things official, write your name on this document."
    .asciz "So you're $p00.#kLet me see, you're part of... Slifer Red.#rThe Slifer dorm is next to the bridge leading to the harbor.#nYour orientation continues there.#kGood luck!"
    .asciz "Welcome to Slifer Red!"
    .byte 0x00
    .asciz "I'm the headmaster of Slifer Red, Professor Lyman Banner."
    .asciz "And this little buddy is $C4Pharaoh$C1."
    .asciz "I'm Jaden.  Nice to meet ya!"
    .byte 0x00
    .asciz "And I'm Syrus, Jaden's roommate.  Glad to meet you too."
    .asciz "I'm Chumley.  I've been at Slifer Red the longest, like for years."
    .byte 0x00
    .asciz "Duel Academy is separated into 3 levels: Slifer Red, Ra Yellow and Obelisk Blue."
    .byte 0x00
    .asciz "Your level was assigned based on your entrance exam score.#kLooks like you're here in Slifer Red with us."
    .asciz "However, there's an exam every month to change levels.#kDepending on your grade, you may be able to switch."
    .asciz "If you score really well, you can choose whatever level you want."
    .asciz "Other than your level, you also get a duelist title."
    .byte 0x00
    .asciz "Your title has different ranks, like \"Apprentice Duelist,\" \"Novice Duelist\" and \"Fiery Duelist.\""
    .byte 0x00
    .asciz "The top rank is \"King of Games!\"  Only one person in the entire school can get that rank!"
    .asciz "Yeah, we don't need two kings in one school."
    .byte 0x00
    .asciz "I'm gonna be King of Games like tomorrow!"
    .asciz "Yeah, if anyone can become King of Games, I think it'll be you."
    .asciz "I don't \"think.\"  I \"know!\" I KNOW I'll be King of Games!"
    .asciz "I guess so."
    .asciz "But to become King of Games, there's more to it than winning lots of duels.#kThere are a bunch of other requirements."
    .asciz "Hundreds and thousands of duelists have tried to become the King of Games, but it's like impossible."
    .byte 0x00
    .asciz "Hey, I already said I'm gonna be King of Games!  Didn't you hear me?"
    .byte 0x00
    .asciz "Becoming King of Games doesn't depend on what level you are.#kIt's all about fulfilling all the requirements."
    .asciz "In all the years I've been here, no one from Slifer Red has ever become King of Games."
    .byte 0x00
    .asciz "But I sense something special about you."
    .byte 0x00
    .asciz "Why don't you walk around the school and duel with the other students and collect cards."
    .byte 0x00
    .asciz "But in order to do that, you'll have to master the controls."
    .byte 0x00
    .asciz "If you want, I can explain them to you.  What do you say?"
    .asciz "Sure!#nThere's nothing I love better than dueling.  And I love a challenge!#nI'll wait for ya at $m!"
    .byte 0x00
    .asciz "Sorry - I have a report on duel theory due, like, yesterday.  Another day, I promise!"
    .asciz "Sure, why not.#nIf I don't duel, I'll never be as good as $p01.#nIs $m good for you?"
    .byte 0x00
    .asciz "Aww, sorry!#nI promised I'd help Jaden write his report."
    .byte 0x00
    .asciz "Sure.#nI oughta get out of bed sometime.  How about we duel at $m?"
    .byte 0x00
    .asciz "Nah, I gotta take a make-up class on duel strategy.  I can't flunk again."
    .asciz "Interesting.  I accept your challenge.  We shall meet at $m.#nNow that that's decided, I'll research your Deck to exploit all its weaknesses."
    .asciz "I don't have time.  The housekeeping staff are checking our rooms.  I have to erase all my equations off the walls."
    .asciz "Sounds like fun.  I knew our paths would cross sometime.  Better now than never.#nI'll be waiting at $m."
    .byte 0x00
    .asciz "I'm sorry, but there's something I need to look into.#nSome other day, okay?"
    .byte 0x00
    .asciz "Humph, you dare challenge me!#nFine!  Come to $m, $p!  I'll show you how pathetic you are!"
    .byte 0x00
    .asciz "I refuse!#nUnlike you, I'm a busy man!#nIf you really want to duel me, work your schedule around mine!"
    .byte 0x00
    .asciz "I accept.#nI will wait for you at $m.  I hope you present a challenge, $p."
    .byte 0x00
    .asciz "I promised to duel someone else that day.#nI cannot accept your duel."
    .asciz "The amount of DP you receive in a duel#rdepends on the amount of damage you deal your opponent#kand the number of monsters you destroy.#nThose are the main factors."
    .byte 0x00
    .asciz "Do you know about \"$C3Timed Duels$C1?\"#rThe cards are placed in advance, and you have to win the duel in one turn.#rYou can study all the questions that appear in the \"Timed Duels,\" so you gotta do your homework."
    .byte 0x00
    .asciz "If you do well on the tests and switch dorms, you'll gain more friends to talk with."
    .byte 0x00
    .asciz "You want to duel me?#k#>0_063Whatever, $p00!#r#>0_064If you want to duel an elite duelist like me,#r$C3raise your rank$C1!#r#>0_062Remember that!  But that's probably too hard for a dunce like you!"
    .asciz "To raise your rank, it's important to win your duels."
    .asciz "To become $l01, you need to prepare well for your tests.#rRight, @1 Pharaoh @7?"
    .asciz "You know, @3 if you stay for awhile at $y0 @7 like me, you get to know a lot of people.#kLike there's this dude @3 who actually looks like a girl @7."
    .asciz "You know, @3 if you stay for awhile at $y0 @7 like me, you get to know a lot of people.#kThere's @3 someone who looks like he shoulda graduated decades ago @7.#r#>0_034He musta pulled a million all-nighters in a row to look that old.#nNot lishus."
    .byte 0x00
    .asciz "Hear the story?#kThat $y0 punk $C3refused to duel$C1 $p06!  That's not cool!"
    .byte 0x00
    .asciz "Yeah!  $p06 was really ticked off!#rBut I guess that $y0 fella was \"$C3superior$C1.\""
    .byte 0x00
    .asciz "But no one should disrespect $p06 like that!#rIf $C3a duelist keeps doing that$C1, he'll lose his temper for real!"
    .byte 0x00
    .asciz "Yeah, and when he blows his lid, that's when he's REALLY scary!"
    .asciz "The P.E. teacher Professor $p10 is @3 really nice to us dropouts@7.#nHee hee!"
    .asciz "When dueling $p02 @3 in the morning @7, he sometimes @3 acts really weird @7.#rIt looks like he's staring at some weird card in his Deck."
    .asciz "Huh?#kWho's stronger, you or the great fantastic $p07?#r#>0_082How dare you compare yourself to him!#nOf course $p07 is better!#kI can tell who'd win every if you two never duel!#rIf $C3Zane actually loses to an amateur like you, I'll give you 3000 DP$C1!#r#>0_081And I don't have to worry about you ever collecting!#nNow shoo, $p00!"
    .asciz "Recently, $C3there's someone wandering around $S13$C1."
    .byte 0x00
    .asciz "Gosh, that is like inexcusable."
    .asciz "And they say that he's pretty good-looking."
    .asciz "#>0_132Really?  Oh, then I hope I get to meet him!"
    .byte 0x00
    .asciz "#>0_122I'm kidding, Mindy!"
    .byte 0x00
    .asciz "#>0_133You're soooo mean!"
    .asciz "The headmaster of our $y1 dorm is Professor $p11.#kHe is quite the duelist.#r#>0_044However, @3 if you don't visit him for over a month@7, the ol' chap gets quite lonely."
    .byte 0x00
    .asciz "Have you ever dueled $p14 or $p15?#rWhen those two @3 lose over and over, they finally get serious @7.#rEspecially when @3 they're in the Duel Arena at night @7.#r#>0_042I hope to duel $p14 when he's on his game."
    .byte 0x00
    .asciz "I think $p20 is hiding something.  He only duels for real against the tough duelists.#r#>0_015Next time, I'm gonna @3 duel him at the harbor @7!"
    .byte 0x00
    .asciz "#>0_132Hey!#nHave you heard of the \"$p18 Seance Crew?\""
    .byte 0x00
    .asciz "#>0_123What kind of name is that?#nThat sounds sooooo stupid."
    .asciz "#>0_131They're looking for new members.#kBut there's like these special requirements.#rSomething about putting some $C3Jin-something in your Deck$C1...#kTotally forgot what it was, though."
    .byte 0x00
    .asciz "Uhh, Mindy?  How do you find out things like this?"
    .byte 0x00
    .asciz "#>0_023I heard that the REAL headmaster is in $y0.#rAnd he attacks @3 the strongest duelist in the dorm @7!#r#>0_024Aww man, I hope I don't run into him!"
    .asciz "Shadow Games?#nThose have to do with the Millennium Items or something, right?#rSince it's called the \"Shadow\" Games, maybe they occur during the @3 night @7."
    .byte 0x00
    .asciz "Big trouble, $p00!#nThere's a thief in the school!#rThey say the criminal is someone who goes here.#rYou should  @3 meet everyone @7 so you know what the thief might look like."
    .byte 0x00
    .asciz "Have ya heard?#n$p06 lost to that no-good $p00 again."
    .asciz "You for real?#k#>0_241Man, he's been downhill for awhile."
    .asciz "$C3If he keeps losing$C1,#khe's gonna be demoted to a lower dorm!"
    .asciz "If that happens, who are we gonna follow next?"
    .byte 0x00
    .asciz "The school representative is gonna be-"
    .byte 0x00
    .asciz "$C2It's totally gonna be me!#n#>1_1002"
    .byte 0x00
    .asciz "What are you talking about, Jaden?  Everyone knows it'll be $p07!"
    .asciz "But Sy, what if he doesn't want to?"
    .asciz "$C2Guys, I already said it's gonna be me!#n#>1_2003"
    .asciz "Well, if my bro's not gonna do it, then it'll probably be $C3the duelist with the highest title$C1."
    .asciz "Did you hear?#nA rival school wants to duel our top duelist!"
    .byte 0x00
    .asciz "But I heard that $P07 isn't going to duel.#rWhat's Chancellor Sheppard totally gonna do?"
    .byte 0x00
    .asciz "By the way, who's that school sending to take us on?"
    .byte 0x00
    .asciz "According to the $p13 gossip channels, it's someone named#rChar or Chuz or something like that..."
    .asciz "#>0_123The Masked Chazz!"
    .byte 0x00
    .asciz "#>0_132Yeah.#nThat's what I was gonna say."
    .byte 0x00
    .asciz "Oh sweet!  Duel Academy is hosting a special exhibit on  $C4Yugi Muto's$C1 Deck!"
    .byte 0x00
    .asciz "Yugi Muto?  THE Yugi Muto?  The first King of Games?#nAre you serious?"
    .byte 0x00
    .asciz "Uh, yeah."
    .asciz "#>0_162Ha ha ha!#nReally now!  Excellent!"
    .asciz "...What's up with him?"
    .byte 0x00
    .asciz "Yeah, I totally saw $p19 go to $C3 Obelisk Blue's boys' dorm $C1.#rSomething's up.  Her eyes were all twinkling like she was in love.#kI wonder who $p19 likes.#r#>0_032Probably some \"$C3 shrewd $C1\" duelist."
    .asciz "Just awhile ago, I dueled $p17 from $y2.#rI won, but...#kI felt really bad.  He was really down on himself because he couldn't draw the right cards.#r$C3When he loses too many times, he flees into the mountains$C1.  Such a strange guy."
    .asciz "#>0_122You're awesome!#n$p05, keep beating all their tails!"
    .asciz "#>0_054Umm, that wasn't the point of my story, Jasmine."
    .asciz "$p00!  $p00!#kI have to warn you - don't challenge anyone in $y2.#rDr. $p08 gets really upset if you beat anyone in that dorm.#rIf you keep beating the students in @3 $y2 @7, he might want to get revenge!"
    .byte 0x00
    .asciz "$p04 is saying that he's creating a special \"Seventh Deck\" to beat me.#r#>0_012I wonder what the Deck's gonna be like.#nI bet it'll be sweet!"
    .asciz "Hey, guess what!  There's gonna be the#n\"@3Duel Academy Festival @7!\"#nThe party's gonna be held all over campus. And the highlight of the festivities will be a big dueling event!#r#>0_022Aww man, I wish I could enter, but I'm probably not good enough."
    .byte 0x00
    .asciz "Oh my?  The \"@3 Duel Academy Festival @7\" is already next month!#nThe year passes by so quickly.#rI wonder which dorm will win this year?#k#>0_102I hope you'll compete, $p00!  I'm rooting for you!"
    .byte 0x00
    .asciz "Finally, next month will be the long-awaited \"@3 Duel Academy Festival @7.\"#k$p00, as our representative, I hope you show everyone what you've learned.#r#>0_092That's more important than the championship... though the championship would be nice."
    .asciz "It's time for the \"@3 Duel Academy Festival @7!\"  Everyone knows Obelisk Blue has the best duelists - it'll be a mere formality.#rMake sure to polish off the rough edges of your Deck.#nYou don't want to embarrass yourself."
    .byte 0x00
    .asciz "Heard the news?#n$p06 dropped out of school!"
    .byte 0x00
    .asciz "I thought so.#kThat's why those two chumps were looking for a new boss."
    .asciz "#>0_132Ha ha ha!#kI guess those two are like lost squirrels without their leader!"
    .asciz "#>0_122I know.  Such losers.#nLike you don't see us kowtowing to anyone."
    .byte 0x00
    .asciz "Huh? You didn't go anywhere yesterday, $p00?#nYou can't stay indoors all day.#rI mean, $C3if you stay in your room all the time$C1, you'll be like $p03!#k#>0_022Don't tell him I said that!"
    .byte 0x00
    .asciz "During the Duel Academy Festival, $p21 was really cheering $p00 on!  I've never seen $p21 so excited!#r#>0_032I bet if $p00 @3 wins it all@7, he'll be happy too."
    .asciz "Recently, I see that @3 all the students are going home together @7.  How nice.  It reminds me of my days as a child.#rAhh, memories."
    .asciz "#>0_022Hooray!  $C3Christmas$C1!#nI wonder what Santa has for me this year!"
    .asciz "#>0_014$p02!#k#>0_013Do you actually still believe in Santa Claus?"
    .byte 0x00
    .asciz "#>0_044\"Duel Theory\" comic book...#r#>0_041What a strange gift.#kI received this from Professor $p11. For some reason, he thinks today is $C3Christmas$C1.#r#>0_044...I hope he doesn't have a few bolts loose."
    .asciz "What should I give $p02 as a $C3Christmas$C1 present...  How about this\"$c6314\" doll?"
    .asciz "#>0_052Ha ha ha.  It must be hard being the big brother."
    .byte 0x00
    .asciz "It's almost @3 New Year's #nDay @7.#rI gotta make a New Year's resolution.  I promise to give up grilled cheese sandwiches... Nah, forget it."
    .asciz "It's almost $C3Valentine's Day$C1.#kAll the girls are gonna give me chocolate, but that's gonna make me fat.#r#>0_033What?#nYou don't think so? C'mon, the girls love me...right?"
    .asciz "$C3Valentine's Day$C1?#kNo thanks!#nI'm too busy solving duel formulas to talk with the ladies.#rI came to Duel Academy to learn, not for chocolate!#rYou need to get your priorities straight!"
    .asciz "This chocolate is for $p04 and this one's for $p06.#k#>0_132And this gourmet bar is for $p07!#nHe'll be sooo thrilled!"
    .byte 0x00
    .asciz "Oh yeah.  It's almost $C3Valentine's Day$C1.#rI wonder who $p05 is going to give chocolate to..."
    .byte 0x00
    .asciz "Oh Zane!  You want to go out with me?  Of course I will!"
    .byte 0x00
    .asciz "...She is totally not listening to me."
    .byte 0x00
    .asciz "Huh?#n$C3Reverse Valentine's Day$C1?#r#>0_063I give candy to the girls who gave me chocolate on Valentine's Day?#kThat means I'll have to buy hundreds of candy!  Thousands even!"
    .asciz "Right on, $p06!#nYou're a man's man!"
    .byte 0x00
    .asciz "Yeah, you stud!#nYou Romeo!"
    .asciz "Be quiet!#kYou're embarrassing me."
    .byte 0x00
    .asciz "It's almost @3 Reverse Valentine's Day @7.  You give gifts to the girls who gave you presents on Valentine's Day.#rBut in this school, the girls @3 like getting Monster Cards @7 instead of candy.#r#>0_022That's Duel Academy for ya."
    .asciz "I've heard there's a big dude who steals cards from duelists at night. #rSeems like he's going after \"$C3superior people$C1,\" whatever that means."
    .byte 0x00
    .asciz "#>0_024Aww man!#nWhat if he takes my best cards?"
    .byte 0x00
    .asciz "Yeah, you better watch out.  You don't want to lose that card your brother gave you!"
    .byte 0x00
    .asciz "#>0_023My \"$c6175!\""
    .asciz "#>0_014Over there!"
    .byte 0x00
    .asciz "Hey, don't forget about me!#k#>0_014Wait up!"
    .byte 0x00
    .asciz "#>0_063What, can't say anything?"
    .byte 0x00
    .asciz "Good, but I'll make sure to shut you up permanently!"
    .byte 0x00
    .asciz "............"
    .byte 0x00
    .asciz "Ha ha ha......"
    .byte 0x00
    .asciz "Ha ha.#kIn the den of the beast."
    .byte 0x00
    .asciz "Gotta find clues.  Gotta find clues.#nC'mon clues, show yourself!#r#>0_211Ahh!#n#>1_1503#rO-Oh, it's your $p00!#nDon't scare me like that!#rHuh?#kWhat am I doing here?#r#>0_212Oh, uh... Your room was messy, so I thought I'd clean it up for you."
    .byte 0x00
    .asciz "#>0_082Yes, now you look like an elite duelist.#rThe $y2 uniform fits you like a glove!#rTo celebrate, I'll let you $C2skip the next test$C1.#r#>0_081Welcome again, #n$p00!"
    .byte 0x00
    .asciz "???"
    .asciz "#>0_034Bogus.  I knew I should a been working on my report instead.#nNot cool."
    .byte 0x00
    .asciz "...Why didn't you tell the others about me?"
    .asciz "Hey, I'm talking to you!#kSay something!"
    .byte 0x00
    .asciz "Where did he go?#kI'm so worried..."
    .asciz "Sigh..."
    .asciz "Me see it!#nMe draw \"$c6426!\"#r#>0_172...Perfect!#nMe skills perfect!"
    .asciz "(I know that person...)"
    .asciz "Ha ha ha ha...#kYou've woken up."
    .byte 0x00
    .asciz "(But still...)#r(What was that?)"
    .byte 0x00
    .asciz "#>0_042Listen to me, $p00!#nI've finally done it!#rI finally perfected my Deck to counteract $p01's Elemental Hero Deck!#r#>0_041I will not allow his fusion heroes to appear before me!"
    .byte 0x00
    .asciz "A-Alright!#rLet's go after 'em!#n$p00!"
    .byte 0x00
    .asciz "$C2Crack!#n#>1_1503"
    .asciz "Dude, I totally know how you feel.#rBecause I had given up too.#r#>0_032But after seeing $p01 duel, I wanted to start again!  I remembered how lishus it was!#rDon't give up or you'll be a loser like me!#r#>0_031So c'mon!  Stand up, $p00!#kStand up and duel me!#rThen you'll find out why you loved dueling in the first place, $p00!#r#>0_032If I can do love dueling again, you totally can!"
    .asciz "#>0_212Ha ha, surprised you into silence?#r#>0_211I just watched your duel.#rI've never seen such intensity!#rI realized I didn't have the right to take your dreams away,#kespecially since I ran away from mine.#r#>0_212But I've changed!  You changed me!  I'm going after my dream again.#rI'll pursue my quest for truth instead of money!#r#>0_211This is the card I treasured most when I was a duelist.#r#>0_211You may not use it, but I want you to have it.  Keep chasing your dream!"
    .asciz "Sweet!#kThere are so many awesome duelists in this school.#r#>0_012So every duel is a cool new challenge!#r#>0_011I never knew what I was missing!#r#>0_012I'm totally psyched!#r#>0_011Yeah!#kSo $p00, let's duel right here!#rA stunning sunset, the splashing waves...#k#>0_012What a perfect setting for a duel!  Get your game on!"
    .asciz "#>0_023Ahh!#nWhat is it, $p00?#r#>0_021Huh?#kDueling is the best way to get rid of depression?#r#>0_024Aww man.  I wasn't prepared to duel.#k#>0_021You come from left field sometimes."
    .asciz "To tell you the truth, my dad wrote me a letter.#rHe said that I have to quit dueling and take over my family's hot sauce shop.#r#>0_032Who can blame him.  I mean, until I met $p01, my grades were totally bogus.#r#>0_034But... But...#kI don't want to drop out!#kI want to stay here with $p02 and $p01!#r#>0_031Heh...#kIf I went back to the dorms right now, $p01 will know that I've been crying.#kThat's embarrassing to the max.#r#>0_032I need to kill some time.  Let's duel, $p00!"
    .byte 0x00
    .asciz "Hey $p00.#kDid you know that there's a dorm on the far end of the island?  No one's using it right now.#rA long time ago, it was a dorm for special students.#rBut several students from that dorm have gone mysteriously missing.#rRumor has it that those students were experimenting with the Shadow Games.#r#>0_053......It looks like you don't believe me.#r#>0_051But I'm telling the truth.#kOne of the missing students......is my brother.#r...I'm sorry.#kIt's not like you can do anything about it.#rAll I did was make you worry about me.  #r#>0_052Forget about it!  Hey, no need to get gloomy!  Why don't we duel and lighten the mood, $p00?#r#>0_051I just feel like dueling..."
    .asciz "#>0_051Wait a second, $p00.#kI'll give you this card."
    .asciz "#>0_062$p00!#kDuel me, right here right now!#r#>0_061My brothers are counting on me!#rI have to prove to them#nthat I'm the best!#rAnd now's the time to show 'em!#k#>0_062$p00!  I'll crush you like a grape!"
    .byte 0x00
    .asciz "What?#nToday is Christmas?#r#>0_112I completely forgot until you told me."
    .asciz "#>0_114Sniff... How kind of you to wish me a Merry Christmas.#rI'm so so so so so so happy!#r#>0_112Well then!#kLet me give you a present!"
    .byte 0x00
    .asciz "(I'll go somewhere else...)"
    .asciz "(I see...)"
    .byte 0x00
    .asciz "#>0_181Sorry for the quick notice, but we're having a seance tomorrow night.#rCome to my room then, okay?"
    .asciz "What?#kYou lack a card to ante?#rThen there is no point in dueling!#r#>0_251Fine!#nKid, our Shadow Game will be settled at another time.#r#>0_252Farewell... for now!"
    .asciz "(...How suspicious...)"
    .byte 0x00
    .asciz "(??? I don't like the feeling of this...)"
    .asciz "(It's $P19.  What's going on?)#r(I don't think I've been spotted...)"
    .byte 0x00
    .asciz "Mwa ha ha ha!#nHow perfect!"
    .asciz "Wait, $p00!#kI'll let you have this card.#rSo you better not tell anyone what just happened!#r#>0_061If my brothers found out... I don't even want to imagine what they'd do to me."
    .asciz "...$p00..."
    .byte 0x00
    .asciz "#>0_015Yeah, that was a sweet duel!#r#>0_011Huh?#nIt's getting dark.#rLet's go home, $p00!"
    .byte 0x00
    .asciz "Aww man!  It's already nighttime!  Time flies when you're dueling.#r#>0_021$p00, let's get home before we miss curfew!"
    .byte 0x00
    .asciz "#>0_032Heh, thanks.#nI'm all good now.#rLet's go, $p00!"
    .asciz "#>0_042That was a soothing duel, $p00.#nDidn't you think so?#r#>0_041...My, look at the time.#k#>0_042Don't worry - I know the way back."
    .byte 0x00
    .asciz "#>0_051Thank you, $p00.#nI feel a lot better.#rWe should be getting back.#k#>0_052Let's go together, $p00."
    .byte 0x00
    .asciz "#>0_061...Humph, not bad for someone on your skill level.#k#>0_062But don't get the wrong idea!#rI still don't think you're much of a duelist!#rWe're going!#nC'mon, let's go, $p00!"
    .byte 0x00
    .asciz "#>0_071It's getting dark.#k#>0_072The duel lasted awhile.#rLet's go, $p00."
    .byte 0x00
    .asciz "Hey you!#nWhat are you doing!"
    .asciz "Oh hi, $p00!#kYou've got a letter from home."
    .byte 0x00
    .asciz "$p00, you're doing very well.  Even your parents have heard of your exploits.#rHowever, speaking about your parents and the allowance they give you...#kThey're afraid that you won't try your best if you keeping getting an allowance month after month.#rSo you're not getting any allowance this month.#rIt may sound harsh, but it is for your own good.#nI hope you understand.#rOh, one more thing.  Don't forget to brush your teeth after meals!"
    .asciz "It proves that your parents believe in you.#r#>0_091So I hope you study hard and make them proud, $p00."
    .asciz "(They won't duel me because I'm only $L.)#r(I have to hurry up and raise my rank!)"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Sweet!#rI get to duel $L!#nThis rocks!"
    .byte 0x00
    .asciz "Wow!#nThat's an awesome Deck!#rHey! I got an idea!#nLet's duel!"
    .asciz "Hey $p00!#kYou're just in time for a duel!  Whattaya say?"
    .asciz "What, no?#nAww, that stinks."
    .byte 0x00
    .asciz "Oh well.#nWhen you're up to it, give me a holler."
    .asciz "#>0_014Why not?#nI totally want to duel right now!"
    .byte 0x00
    .asciz "That's so sweet!  $L actually wants to duel me!#rIt's time to bring my A game!"
    .byte 0x00
    .asciz "Hey, glad you showed up.#rLet's do this!#nI've been waiting for this duel for a long time!"
    .byte 0x00
    .asciz "Yeah, you're here!#nI knew you wouldn't miss a duel!#rTime's a wastin' - get your game on!"
    .byte 0x00
    .asciz "#r"
    .byte 0x00
    .asciz "Wow!#nNo wonder you're $L!#r#>0_012Awesome duel!"
    .byte 0x00
    .asciz "Doh, I lost!#nThanks $L, let's do it again sometime!"
    .byte 0x00
    .asciz "Aww shucks, I lost.#k#>0_012Great duel, buddy.  We'll get our game on again!"
    .byte 0x00
    .asciz "And that's game!#nThat was a great duel!#rI'm impressed, $p00!"
    .byte 0x00
    .asciz "Alright!#nThat's game!#kSweet!"
    .byte 0x00
    .asciz "Yeah!#nThat's game!#kLet's duel again later!"
    .byte 0x00
    .asciz "Not bad.#kBut I thought $L would do a little better."
    .byte 0x00
    .asciz "Man, a draw?#k#>0_011Well next time, I'll win for sure, $p00!"
    .asciz "Cool!#nI met someone in Slifer Red who's just as skilled as me!"
    .asciz "Sweet!#nI'm gonna get to duel one to the top duelists in the school!#rI'm totally fired up!"
    .asciz "Listen, check this out:#nI always wanted to know how good $L actually is.#rAnd now's my chance to find out!"
    .asciz "Yeah!#nThat's the spirit!#r#>0_011Even my partner's anxious to duel you!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "What! $L wants to duel me?#r...Really?"
    .byte 0x00
    .asciz "Umm...#kIf you have time, do you want to duel?  You can say no if you want..."
    .asciz "Hey $p00!#nLet's duel!"
    .byte 0x00
    .asciz "I understand...#kI wouldn't present much of a challenge."
    .byte 0x00
    .asciz "Yeah...#nI knew you wouldn't."
    .asciz "What?  No?#k#>0_021Some other time then!"
    .byte 0x00
    .asciz "Ahh!#nY-You're really here?#r#>0_024$L is gonna duel me?  Aww man, I thought it was all a joke."
    .asciz "Get your game on... Get your game on...#kAhh!  $p00!#r#>0_022Uh, I wasn't doing anything.  Just practicing my... Never mind, let's start!"
    .asciz "$p00!#nOver here!#r#>0_024Sheesh, you're so late.#nI didn't think you'd show up."
    .byte 0x00
    .asciz "#r"
    .byte 0x00
    .asciz "Thanks for the duel...#rI knew I wouldn't pose much of a challenge."
    .asciz "Yeah, I lost.#kThere's no way I could beat $L."
    .byte 0x00
    .asciz "Aww man.#nI lost...#rAnd you're a Slifer Red, just like me.#nI can't beat anybody."
    .byte 0x00
    .asciz "What?  I won?#nI really won?#nReally?  Pinch me.#r...Ouch!  I'm not dreaming!#k#>0_022I beat $L!"
    .byte 0x00
    .asciz "Hooray!  I won!#rMan, it feels great to beat a duelist ranked higher than me.#nSorry, I didn't mean to gloat."
    .asciz "I'm the winner!#kI put a couple counters in my Deck, and they sure came in handy!"
    .asciz "What?#kW-We tied?#nAgainst $L?#r...No way..."
    .byte 0x00
    .asciz "Phew, I pulled out a draw.#k#>0_024Man, am I tired!"
    .asciz "I can't believe we tied.#r#>0_022It's like we have the exact same skills."
    .asciz "I-I-I'm so nervous...#rO-Okay, I'll start.#nD-D-D-Duel!"
    .asciz "Watch me, $p01!#nI'll prove that you helped me become a better duelist!"
    .asciz "Don't take me lightly just because I'm not as skilled as my brother!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Whoa, you want to duel me?#nThis is my lucky - or maybe unlucky - day."
    .byte 0x00
    .asciz "You want to duel a guy who's flunked before?#nDude, you're weird."
    .asciz "We're both in $y0.  Why not."
    .byte 0x00
    .asciz "Yeah, why would you duel a guy who's flunked..."
    .asciz "#>0_034Oh, I thought you actually wanted to..."
    .byte 0x00
    .asciz "#>0_032Eh, don't worry about it.#nI'll take ya on later."
    .byte 0x00
    .asciz "Lishus!  A chance like this comes only once in a lifetime.#rCan't let it go to waste!"
    .asciz "#>0_032I'm dueling $L.  I totally gotta get psyched!#r#>0_031Hope my kangaroos and koalas are ready as I am..."
    .byte 0x00
    .asciz "Phew... W-Wait a sec...#nLet...me...catch my...breath...#r#>0_031Can't...walk so fast...#nO-Okay... I'm ready now!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "I'm just glad I got to duel ya!#r#>0_031But...um...#kCan you autograph this?  It'll be lishus!"
    .byte 0x00
    .asciz "No way, I'm not upset.#rDueling isn't all about winning, ya know!"
    .asciz "I can't believe I lost to another $y0.  Especially a newbie.#rI'm gonna eat a grilled cheese sandwich to cheer myself up."
    .asciz "Hey!  It wasn't luck!#kIt's because my monsters talk to me!"
    .asciz "Surprised?#kI was good enough to get into Duel Academy, ya know."
    .byte 0x00
    .asciz "Don't feel bad about losing to me.#rDueling isn't all about winning, ya know!"
    .asciz "I tied $L.  Not too shabby."
    .asciz "A draw?  Where's the closure?"
    .asciz "I didn't win, but I didn't lose...#k#>0_032But what's most important is that I didn't lose."
    .asciz "#>0_034I really get to duel $L!?#rI'm glad I stayed in school!"
    .byte 0x00
    .asciz "Don't underestimate me because I'm cute like a koala!"
    .asciz "Here's a lesson in hard knocks.#nFirst rule, you gotta know how to duel!  Duh!"
    .byte 0x00
    .asciz "Hello.  My name is $P04.#rAs you can tell by my yellow jacket, I'm in $y1."
    .byte 0x00
    .asciz "It's not every day $L wants to duel.#kTherefore, I will operate with my finest Deck."
    .byte 0x00
    .asciz "You're just in time.#nI was constructing my ultimate Deck to use against $p00.#rYou can help me test it!"
    .byte 0x00
    .asciz "Ah, you have quite the interesting Deck.#rWhat do you say to a Duel?#nMaybe we shall both learn new strategies and techniques."
    .byte 0x00
    .asciz "I see...#rI thought this was my chance to calculate the strengths and weaknesses of $L.#kQuite disappointing."
    .asciz "Another time then.#nCall me when you're up to the challenge."
    .byte 0x00
    .asciz "Okay.#nEven I don't feel like dueling sometimes... Actually, I lie.#kI feel like dueling all the time."
    .byte 0x00
    .asciz "$p00!  I've created a strategy specifically designed to defeat you!#rThere is no error in my calculations!"
    .byte 0x00
    .asciz "Look!#nI put my heart and soul in these six Decks!#rThe Deck I'll use to defeat $p00 is...#nThis one!"
    .asciz "According to my calculations, your odds of victory is less than 1%.#rYou will soon find that I am not boasting."
    .asciz "Humph, you call me out and that was the best you could do?#rNext time you challenge me, make sure to optimize your Deck.  "
    .byte 0x00
    .asciz "Ergh...#kMy calculations did decree that the power of $L was unlimited."
    .asciz "Heh, I lost.#nI learned a lot in this duel.#k#>0_041I'll have to recalculate my equations."
    .byte 0x00
    .asciz "I lost.#nWe make good rivals, $p00."
    .asciz "How's that!  I knew I would win!#rThere was no error in my calculations!"
    .byte 0x00
    .asciz "My formulas dictate that your chances of victory is nil.#rMy equations are never wrong."
    .asciz "Victory is mine.#kI formulated all my strategies in advance."
    .byte 0x00
    .asciz "Too bad for you, but this Deck was not perfect to begin with.#rAnd when it is, I assure you that it will surpass that of $L!"
    .byte 0x00
    .asciz "Interesting.#kBut if you think this is the limit to my computational powers, you are incorrect."
    .asciz "I don't get it...#kHow could you be $L?"
    .asciz "I honed this Deck to defeat $L's key cards!#rI already have the advantage!"
    .byte 0x00
    .asciz "I perfected the strategic equations to defeat $p00.#rI'll use them to defeat you!"
    .asciz "I'm sorry, but you cannot defeat me.#rI already know all your strategies.  Your mind is like an open book!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "$L wants to duel me?#rSounds like fun.#nWhat brought this around?"
    .asciz "Hey you, want to duel?#rThere's something interesting about your style."
    .asciz "Duel you?#kMaybe some other time.#r#>0_052I don't want people to think that I pick on the weak."
    .asciz "Oh, that's too bad.#nAnd I was looking forward to dueling $L."
    .asciz "...Oh, so you're not in the mood.#rFine, don't worry about me."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "$L constructed a Deck just for me?#r#>0_052Interesting.#nBut flattery will get you nowhere!"
    .asciz "You came, $p00.#rLearned any new skills since last time?"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "#r"
    .byte 0x00
    .asciz "The world of Duel Monsters has so many cards that I've never seen.#k#>0_051That's what makes this game special."
    .asciz "You won!#rSeems like you have what it takes to make it."
    .byte 0x00, 0x00
    .asciz "I thought you'd be depressed after losing to me, but I see that's not that case.#k#>0_052I like your spirit."
    .byte 0x00
    .asciz "Cheer up!#kAll of us lose sometime."
    .byte 0x00, 0x00
    .asciz "It's a draw.#nIf that's the best you can do,#r#>0_053I'll make you pay next time!"
    .asciz "I thought I beat you, but you pulled out a draw.#kNot bad.  Not bad at all."
    .byte 0x00, 0x00
    .asciz "$L...#kA real duelist accepts all challenges!#nLet's duel!"
    .byte 0x00
    .asciz "Thanks.#nYou better not take me lightly because I'm a girl."
    .byte 0x00, 0x00
    .asciz "Be quiet!#kYou're embarrassing me."
    .byte 0x00
    .asciz "So you're $L.#rBut don't think you're the big man on campus!#kDuel Academy doesn't need two $L!"
    .asciz "What?  Me duel a chump like you?#rDo you know who I am?  I'm $P06!"
    .byte 0x00
    .asciz "Do I hear a fly buzzing?  Oh, it's you!  You're $L and you want to duel me?#r#>0_063Get outta here!#nKnow your role!"
    .byte 0x00
    .asciz "Ooh, is the baby running away to mommy?#r$L is nothing but a coward!"
    .byte 0x00
    .asciz "Wise move, $p00!#rDon't show your face again!"
    .byte 0x00, 0x00
    .asciz "Bring it, $p00!#rI'll prove that you only got that rank by luck!"
    .byte 0x00
    .asciz "So you actually showed up.  I thought you ran away for a sec!#rSince YOU called ME out, you better have the skills to back it up!"
    .byte 0x00, 0x00
    .asciz "#n"
    .byte 0x00
    .asciz "Humph, I don't need your pity!#rYou have no clue how hard it is to be a Princeton!"
    .byte 0x00
    .asciz "Ahhhhh!#n#>1_1503#rI lost?  Me?  Lose?#k#>0_064I'll get you next time, $p00!  You better believe it!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "#>0_061Aww, poor baby.  What's wrong?#kFound out how powerful a real $L is?#r#>0_062You're nothing but a phony!  Get outta here!"
    .byte 0x00
    .asciz "Ha ha ha...#nMwa ha ha ha ha ha ha!#rAnd you call yourself a $L?#nDon't make me laugh!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "That's enough.#nI've seen the best you could do.#rIt's just luck that you're $L."
    .byte 0x00
    .asciz "Tsk, a draw...#kBut it only makes my impending win that much more rewarding."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "You really don't know who the great $p06 is?#rWe may be the same year, but he's the ace!  The man!  The cream of the crop!"
    .byte 0x00
    .asciz "Yeah! $P06 is the \"future $l01!\""
    .byte 0x00
    .asciz "$p00!!#kThis semester, the title of $L will be mine!  Let's duel, slacker!"
    .byte 0x00
    .asciz "C'mon, $p00!#nWhat are you scared of?  Getting humiliated?"
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "A duel with $L.#kThis may be the first interesting duel I've had in months."
    .asciz "Duel you?#k...Fine.#nShow me your stuff, $p00."
    .byte 0x00
    .asciz "Sorry.#kYou don't have the skills to call yourself a duelist.#r#>0_072But maybe someday, you will."
    .byte 0x00
    .asciz "I see.#nYour choice."
    .byte 0x00
    .asciz "You're running away?#kThat's probably the smart move."
    .byte 0x00, 0x00
    .asciz "I didn't think you'd become $L, much less challenge me to a duel.#rOr maybe I did.  I sensed something unique about you."
    .byte 0x00
    .asciz "The road of a duelist is long and treacherous.#rLet's see if you have the determination to see it through."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "#r"
    .byte 0x00
    .asciz "I see why you're $L.  That was a fine duel - thank you."
    .asciz "I knew you tried your best,#kso I did my best in return.#rI'm keeping my eye on you."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "There are heights that $L can never reach.#rThe world of dueling knows no bounds."
    .asciz "That was a fine duel.#rI admire your skill as a true duelist."
    .byte 0x00, 0x00
    .asciz "It's been a long time since someone managed to tie me.#rI see your title is not just for show."
    .byte 0x00
    .asciz "It was an epic battle, one of the greatest duels in history."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Heh.  I'll personally test your skill as a $L."
    .byte 0x00
    .asciz "$p00...#nShow me if you're really a true duelist."
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "Greetings!#rA $L would be worthy of dueling me, unlike those other ungrateful slackers."
    .asciz "Excuse me?#rA $L wants to duel me?#kWhat nonsense is running through your head?"
    .asciz "You can't be serious!#kA dropout has no right to duel me, much less speak to me!#rYou got some nerve!  Scoot, scoot!"
    .byte 0x00
    .asciz "That's the right move.#rYou are on the path to elitehood."
    .asciz "#>0_082Ha ha ha ha ha!#nThere's no need to duel.#r#>0_081Someone as lame as $L has no chance against me!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Excellent!#kMore than excellent!#nAn A +++!#rYou're a $L Duel Academy can be proud of!"
    .byte 0x00
    .asciz "I lost to a $L?#kImpossible!#rUnbelievable!#nUnthinkable!#nImbeli-thinkable!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "What!  $L lost?#k#>0_082I guess I'm just too good.#rOr maybe you should stay awake in class!#kTa ta."
    .byte 0x00
    .asciz "Exactly how I predicted.#rCome back and challenge me later.  You'll be ready in about, oh, a million years.#rDon't show yourself until then."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Superb!#kYou fought me to a draw!#rOh $L, you're too kind."
    .byte 0x00
    .asciz "Inconceivable!#kA draw against $L?  How embarrassing!#rI'll have nightmares about this for months.#nAbsolutely horrible!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Fine!#rI'll teach you a lesson you'll never forget!"
    .asciz "#>0_082You may be the big fish in your hometown.#nBut this is Duel Academy!#r#>0_081You'll find out that you're nothing more than a guppy!"
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "My my.  You've achieved the rank of $L, but you still want to duel your professor?"
    .byte 0x00
    .asciz "It's a good habit to duel a $L student.#kIt keeps my skills sharp."
    .byte 0x00
    .asciz "I can tell you're working hard.#kWant me to test your abilities?"
    .byte 0x00
    .asciz "Yes, you are an exemplary student.#rBut you should duel other students, not your professors.#kYou may learn a thing or two that classes can never teach."
    .byte 0x00
    .asciz "Oh, you don't want to?#nThat is unfortunate.#rDon't you agree, $C4Pharaoh$C1?"
    .asciz "To become a top-class duelist,#kyou must compete against different types of people#kand witness their various strategies and combos.#kThat is the only way to improve.#r#>0_094So it saddens me that you don't want to duel.#nHow unfortunate."
    .byte 0x00
    .asciz "A fabulous duel worthy of your $L rank.#rRight, $C4Pharaoh$C1?"
    .byte 0x00
    .asciz "$L students these days work so hard.#rIt makes me proud."
    .byte 0x00
    .asciz "Ah, you are the great hope for $y0.#rI look forward to your growth."
    .asciz "Hmm, if you lose to me, you fail as a $L.#rYou need more training."
    .byte 0x00
    .asciz "You can't beat your professor that easily.#rHone your skills and come back later."
    .asciz "You're quite skilled for a student of mine.#rYou may be a perfect opponent for $C4Pharaoh$C1."
    .asciz "This is what happens when you overestimate the power of your Deck.#rI hope you learn from this."
    .asciz "Hmm.  Even a teacher like me must keep up with my studies#kif all I can manage is a draw against $L.#rThis is most distressing, $C4Pharaoh$C1."
    .byte 0x00
    .asciz "Ha ha, you're improving more and more every day.#nKeep this momentum up."
    .byte 0x00
    .asciz "Fine.#rIf I'm dueling $L, then I must not let my guard down even for a moment!"
    .byte 0x00
    .asciz "Fine!  Make sure you leave nothing to chance!"
    .asciz "Just because you're my student doesn't mean I'll show you any mercy.#kPrepare yourself!"
    .asciz "Hi there!  Isn't today super?#nI'm your PE teacher $P10.#r#>0_102I'm sooo thrilled to meet you, $P00!"
    .asciz "Hmm... I have nothing left to teach you, pumpkin.#kDo you still want to duel?"
    .asciz "You look like you really want to duel.#rDo you want a sample of my lesson plan?"
    .asciz "I heard you're really shaking things up!#kLet teacher give you an assessment!"
    .asciz "Nice.  You are $L, after all.#r#>0_102My little bird has left the nest..."
    .asciz "#>0_103Oh, I'm not good enough for you?!?#r#>0_102...Hee hee, just kidding.#nGo duel somebody else and make a name for yourself."
    .byte 0x00
    .asciz "You're so silly.#k#>0_101Shoo now, shoo!"
    .byte 0x00
    .asciz "That's why you're $L.#rI am so super psyched that you're a student here."
    .byte 0x00
    .asciz "Cooly cool!#nI am sooo impressed.#rGo out there and keep your winning streak alive!"
    .asciz "You've improved, $p00!#rAt this rate, you'll be $l01 in no time!"
    .byte 0x00
    .asciz "Did you let your guard down?#r#>0_104Maybe you're not ready to be $L.#kIt must be a lot of pressure on you."
    .asciz "Very nice dueling, honey!#nMy heart was beating a mile a minute!"
    .byte 0x00
    .asciz "You did really well.#nI love how you didn't give up, even when you were behind."
    .asciz "You only tied me so that I wouldn't feel bad, huh?#r#>0_102That's sweet, $P00.#nVery nice."
    .byte 0x00
    .asciz "Aww, you were so close to beating your teacher.#r#>0_102Just try a morsel harder next time."
    .asciz "Eh, so you didn't win.#nA duel isn't just about the results.#rIt's also about gaining experience so that you can reach the tippity-top."
    .asciz "Actually, I wanted to see how strong you are now.#rI hope you surprise me!"
    .byte 0x00
    .asciz "#>0_101Okay then, maybe I'll take off the kiddie gloves."
    .byte 0x00
    .asciz "You need to relax!#r#>0_102Just because I'm your teacher doesn't mean I'll flunk you."
    .asciz "Ahem!  Good tidings.#kI am the headmaster of $y1, $p11.#r#>0_112Don't let my aura of vigor intimidate you."
    .byte 0x00
    .asciz "Why, it's $p00!#nYou've grown a couple inches since I've last seen you.#r#>0_114...Do you remember me?"
    .byte 0x00
    .asciz "Ah!  You must be the one clamoring to learn about duel theory.#r#>0_112Now now, no need to be embarrassed.  I have plenty of lesson plans planned."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "If you ever want to meet me, come anytime.#rIf you ever want to meet me, come anytime.#r...I will not stop saying this."
    .asciz "#>0_111Oh, I see.#nI guess it cannot be helped.#r#>0_114...Don't forget about me..."
    .byte 0x00, 0x00
    .asciz "That was a glorious duel.#rA duel worthy of a duel theory scholar!#kNow if you want to study with me privately...#r#>0_114...Umm, I'm still talking.#nWhere are you going?"
    .byte 0x00
    .asciz "Well done.  Perfect tactics and strategies.#kI feel like making you my assistant!#r#>0_114...Why are you making that face?"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Ho ho ho, surprised?#rThis is a special combo that only masters of duel theory know.#kI hope you remember it."
    .asciz "Umm, what comforting words can I give you...#kOh yes, this is the \"in\" phrase among you kids.#r#>0_112\"Sweet!  That's game!\""
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "What you just witnessed was one of the deepest, most secret arts of duel theory,#kthe \"Draw of Destiny.\"#rI hope you wrote that down in your notebook."
    .byte 0x00
    .asciz "I drew the right cards at the right time through sheer luck?#rYou are incorrect!  It was through countless experiments with duel theory.#r#>0_114...I'm serious!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Come to think of it, it's been days since I've dueled someone."
    .byte 0x00
    .asciz "No, you cannot win on theory alone.  You must physically compete.#r#>0_112Very well.#nI will face you!"
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "So you're $L.#rYou better not think you're better than me!  I'll prove that I can crush ya in a duel!"
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "#>0_123Jeez, you have an attitude problem.#rJust because you're $L doesn't mean your sweat smells like roses!"
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "$L, huh?#k#>0_122Not bad."
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "Haven't you heard?  Luck is part of skill.#nSo I must have tons of skill."
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "It's a draw.#kYou should watch $p05 duel and get a few pointers."
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "Alright! Now's the time to test the combo I learned from $p05!"
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "What?  $L wants to duel me?  ME?#r#>0_132I'm in heaven!"
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "#>0_135Oh, bummer..."
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "#>0_132That is so why you're the $L!#kI mean, the cards, the skill, the strategy!#rYou're so perfect!  I wanna duel you again!"
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "#>0_135Oh.  You're $L, but that didn't really mean anything, did it...#rHow disappointing."
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "#>0_135Oh, it's a draw.#n$p12 is gonna make fun of me...#r#>0_132Oh well.  Hee hee!"
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "My cards will come face-to-face with $L's cards?#r#>0_132That is just sooo like a dream!"
    .byte 0x00, 0x00,  0x00, 0x00
    .byte 0x00
    .asciz "I-I'm... $P14... Hi...#rS-Sorry.#nI'm not really a people person."
    .asciz "........................#rPleaseduelme!"
    .asciz "...So I...#n...duel...#n...Let's duel...!"
    .byte 0x00, 0x00
    .asciz "...Ya big jerk!#kYou think you're so cool just because you're $L!"
    .asciz "Stop dissing me because I'm tiny!#kYou'll pay for that!"
    .byte 0x00, 0x00
    .asciz "............#n............#n............#rHuh?#nI lost?"
    .asciz "No!#nIf I wasn't so nervous, I wouldn't have lost!#rI wouldn't have!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "...I won?#nAgainst $L?#rI don't believe it..."
    .asciz "Y-Yeah!#nNow you know that I'm good!#r#>0_141And now, so will all the people who made fun of me!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "...I tied $L...#n...I tied $L...#n...I tied $L...#r#>0_143...I what?#nI tied $L?!?"
    .byte 0x00
    .asciz "...I know I'm better than this..."
    .byte 0x00, 0x00
    .asciz "...T-T-Th-Th-Th-Tha-#nTHANK YOU!"
    .byte 0x00
    .asciz "Deep breaths, cleansing breaths...#r#>0_143Okay, I'm ready!  Let's do this!"
    .byte 0x00, 0x00
    .asciz "I'm $p15.#kI rather be a game designer than a duelist."
    .byte 0x00
    .asciz "Duel $L?#kT-There's no way I'll win!"
    .byte 0x00
    .asciz "A duel?#kI'm not very good, so I don't think I'll be much of an opponent."
    .byte 0x00, 0x00
    .asciz "Phew, don't scare me like that.#nThat wasn't very nice."
    .asciz "That's for the best."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "I knew this would happen.#kI can't beat $L."
    .asciz "I already told you.#nI don't really want to duel."
    .byte 0x00, 0x00
    .asciz "It was luck.  All luck!#r#>0_153So don't be sad... Please?"
    .byte 0x00
    .asciz "That was fun.#nThanks!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "A draw against $L...#rHee hee, I wish I coulda shown Brier."
    .asciz "It's a draw.#nBut it was still fun.#r#>0_152I hope the game I'm designing will be just as cool!"
    .byte 0x00, 0x00
    .asciz "W-What should I do?#nBrier?#nHelp me, Brier!"
    .byte 0x00
    .asciz "#>0_152What, you're not scared of me even though I'm big as Frankenstein?  You're so nice!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "My name is $p16.#kI don't mean to brag, but I studied all the best Decks ever made.#rYou really think you can win against the best strategies in history?"
    .asciz "This is perfect!#kIf my opponent is $L, the pressure's on!#kI'll be motivated to use this Deck with 100% efficiency!"
    .byte 0x00
    .asciz "Humph.  You think all I have is book smarts.#rI'll prove that I have street smarts too!"
    .byte 0x00, 0x00
    .asciz "Uhh, whatever.#nI shouldn't have gotten my hopes up."
    .byte 0x00
    .asciz "Seems like you became frightened after seeing my Deck.#kNothing to be ashamed about.  I'd be scared too if I was in your shoes!"
    .byte 0x00, 0x00
    .asciz "Argh... Don't talk to me!#kHow can a $L know how I feel!"
    .byte 0x00
    .asciz "I...lost?#kI can't win even with this powerful Deck?"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "That's right!#nI won't lose!#rEven if you are $L, I still won't lose!"
    .asciz "That's the end?#rYou still have a lot to learn to duel a champion like me!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "...Why can't I win?#r#>0_162Oh, I know!#nMy impersonation wasn't good enough!"
    .asciz "A draw?#nWhy can't I win?#rI studied all the legendary duels a million times!#nWhat am I missing?"
    .byte 0x00, 0x00
    .asciz "I'll show you, $p00.#r#>0_162This Deck is more powerful than you can even imagine!"
    .byte 0x00
    .asciz "Do you seriously think you can beat me?#rI'll show how foolish you are!"
    .byte 0x00, 0x00
    .asciz "Me got it!#nMe \"$c4842!\"#r#>0_171...Oh, me sorry.#nMe name is $P17.#kMe practice drawing.#rDrawing important in duel."
    .asciz "You no think me get card right?#rMe know!  Me know how to!"
    .byte 0x00
    .asciz "You want know power of draw?#rMe show you in duel."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "You no then bother me.#rMe need train."
    .byte 0x00
    .asciz "Oh, you go away.#nAway now.#rLeave. Stop bother me."
    .byte 0x00, 0x00
    .asciz "You good.#nThat why you $L.#rKnow you power of draw."
    .byte 0x00
    .asciz "Argh! Me no draw key card!#rMe need know how draw!#nMe need power!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Me beat $L!#kMe training pay off!#rAhhh ah ahhh ahhhhh!"
    .asciz "Me win!#kMe draw good!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "A tie...#kA tie...#kTie...#r#>0_172Oh, me doze off."
    .asciz "Draw... draw...#r#>0_172Me like sound of that."
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Good.#rMe want know power of $L."
    .byte 0x00
    .asciz "You believe draw too.#rBut me better than you!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "I'm $p18, the leader of the $p18 Seance Crew.#rI'm researching card spirits.  History says they're the foundation of all duels.#rDo you believe in spirits?"
    .asciz "Thank you!#rIf a $L joins the Seance Crew, others would surely follow, and...#r#>0_183What?#nYou're not joining?"
    .byte 0x00
    .asciz "Would you like to research duel spirits with us?"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "If you want to join the $p18 Seance Crew, you're welcome anytime."
    .asciz "#>0_183You don't think I'm serious, do you."
    .byte 0x00, 0x00
    .asciz "I lose.  Like I promised, you're the new member of the Seance Crew.#r#>0_183...I'm only kidding.#nThere's no need for you to be so angry."
    .asciz "You're a great duelist!#rI'll let you join the $p18 Seance Crew anytime!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "#>0_182I defeated $L!#r$p18 of the Seance Crew defeated $L!#kThis is the greatest day in our club's history!"
    .byte 0x00
    .asciz "#>0_182Thank you, my guardian \"$C2Jinzo$C1!\"#r#>0_181Did you feel it?#nDid you feel the power of the beyond?"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Ha ha ha.  It seems your Deck and my Seance Deck are evenly matched."
    .byte 0x00
    .asciz "That was close.#rWould you like to include my mystic cards in your Deck?#rYou saw what it does for me.  Imagine what it can do for you."
    .byte 0x00, 0x00
    .asciz "If I defeat $L, it'll be great publicity for my club...#r#>0_182Fine!#nI accept your challenge!"
    .asciz "Alright, I'll show you what I learned through my mystic studies.#r\"$C2Jinzo$C1!\"#nI call for your assistance!"
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "What's wrong, $p00?#kOh my!  Are you going to ask me out on a date?#r#>0_192My darling!"
    .asciz "Hi, $p00!#nLet's duel each other!"
    .asciz "Oh, it's just you, $p00.#nWhat do you want?"
    .asciz "Nooooo?#nWhy nooooot?#r#>0_191Don't tell me you're in love with someone else!"
    .asciz "You're blushing!#nYou don't have to embarrassed to duel me."
    .asciz "If all you wanted was a duel, I was willing to hang out..."
    .byte 0x00
    .asciz "I lost the duel...#rBut I won't lose in winning your heart, $L!"
    .asciz "Shucks, I lost.#rBut I haven't lost the war in capturing your heart!"
    .byte 0x00
    .asciz "Heh, you did well.#r#>0_191I-I don't care that I lost at all!"
    .asciz "I win!#rBut you, $L,#nhave won my heart!"
    .byte 0x00
    .asciz "I'm not giving up on you!#rThere isn't anything I can't do!"
    .asciz "That's game! #kHa ha ha, sweet!#nLet's duel again sometime!"
    .asciz "You only tied me so that you wouldn't hurt my feelings.#k*blush*"
    .byte 0x00
    .asciz "Hee hee, a draw.#r#>0_192Even $p00 couldn't withstand the power of my love!"
    .asciz "Soooo lame, I got a tie against $L?#rYou better not tell anybody!"
    .asciz "Oh, all you want to do is duel...?#r#>0_192N-No!  That's fine!#nUh, let's start!"
    .byte 0x00
    .asciz "Thanks!#r#>0_191But you better not think I can't duel because I'm a girl or you'll be sorry!"
    .byte 0x00
    .asciz "Sure!#kSince YOU'RE asking me, $p00,#nI accept!"
    .asciz "I'm $P20.#rI transferred here to $y0.  Nice to meet ya."
    .asciz "Huh?#nYou want to duel me?#r#>0_203Well, I guess I got some time to spare."
    .byte 0x00
    .asciz "Hey, why you staring at me...#rYou got a problem?"
    .asciz "Don't get it wrong.#kI'm not in $y0 because I can't cut it in class.#rAll transfer students are first placed in this dorm."
    .byte 0x00
    .asciz "No duel?#nAnd I was being nice!"
    .asciz "If you don't want anything, go away.#nEveryone's watching..."
    .byte 0x00
    .asciz "Yeah, a $y0 loser like you is no match for me."
    .byte 0x00
    .asciz "I lost.#rNow face the consequences - you owe me lunch for a month!#n$P00!"
    .asciz "You duel better than you look.#nI had more fun than I thought I would!"
    .byte 0x00
    .asciz "Not bad for a $y0.#rSo your name's $p00.#k#>0_203I'll remember it!"
    .byte 0x00
    .asciz "And I win.#kI thought it'd be a real duel, but I overestimated ya."
    .byte 0x00
    .asciz "I won, it's over.#rJeez, thanks a lot!  Now I drew everyone's attention!"
    .byte 0x00
    .asciz "That's how I do it!#kEven the lovely $p07...I mean...#nEven that punk $p07 is scared of me!"
    .asciz "Too bad, $P00.#nTry winning next time!"
    .byte 0x00
    .asciz "A draw?#nThat's not cool!"
    .asciz "Huh?#nA draw?#r#>0_203Atchoo!#nI only lost because I have a cold!"
    .asciz "Fine, but if you beat me...#kYou better face the consequences!"
    .byte 0x00
    .asciz "Fine fine fine.#nLet's just get this over with!"
    .asciz "I'm not like any of the other $y0 wimps."
    .byte 0x00
    .asciz "Old man?#kI'm not THAT old!#nCall me $P21!#r#>0_211Anyway, you're a student here, right? I got something to ask you."
    .byte 0x00
    .asciz "You're $L...#kThat means you know the ins and outs of this school."
    .byte 0x00
    .asciz "A duel?#r#>0_213You're such a child.#nI don't have time to mess with kids."
    .byte 0x00
    .asciz "I don't like dueling!#r#>0_212I mean... I don't like to lose.  Yeah."
    .byte 0x00
    .asciz "Why?#nWhy does everyone brush me off?"
    .asciz "That's right.  Giving up is an important life lesson to learn."
    .byte 0x00
    .asciz "Ah!  Good, you know your role."
    .byte 0x00
    .asciz "Hey, not bad!#k#>0_213...Wait, I don't have time for this!"
    .byte 0x00
    .asciz "Tsk, why am I getting so excited over a simple card game.#nI have to chill."
    .asciz "Yes yes, congrats and well done and whatever.#kArgh, I remember why I quit dueling!"
    .asciz "\"$L Loses to High School Dropout\"#rThat would make a great headline!"
    .byte 0x00
    .asciz "Alright! I won!#nWoohoo!#r#>0_213...Umm, I mean, whatever.  It's just a duel - nothing important."
    .asciz "You don't have the experience I do!  Experience!#r#>0_213...Oops.#nI don't know why I got so fired up."
    .byte 0x00
    .asciz "What?  It's a draw?#nThat's not normal!#rI better research why this happened."
    .asciz "It's a draw.  There's nothing you can do.#nJust give up."
    .byte 0x00
    .asciz "A tie?#rUh $p00, want to go another round?  Huh?  C'mon!"
    .byte 0x00
    .asciz "If I defeat $L, fame and glory will be mine!#rSorry to benefit over your misery, but oh well."
    .asciz "...What am I doing?  I have more important things to do!"
    .byte 0x00
    .asciz "Fine fine, a duel.#nWhat a pain.#rUmm, what were the rules again?"
    .asciz "I'm the $p25.#nI harness the energies of darkness to power my cards!#rWelcome to the Shadow Realm!"
    .byte 0x00
    .asciz "This area is off-limits for outsiders.#r#>0_253I punish those who break this rule!"
    .byte 0x00
    .asciz "Ha ha ha, quaking in your boots?#rOf course you are.#kFor whoever loses a Shadow Game will be trapped in darkness forever!"
    .byte 0x00
    .asciz "Once a Shadow Game begins...#rNeither of us can escape until the duel is complete!"
    .byte 0x00
    .asciz "Argh!#kIf my tricks don't work, then there's no point for me to duel!#rFarewell!"
    .byte 0x00
    .asciz "Ha ha ha!  You've fallen into the shadows, $p00!#rI laugh as the darkness devours you limb after limb!"
    .byte 0x00
    .asciz "Grr, a draw...#rBut I am a professional.#nI never turn my back on my opponent!#rI will not forget what you've done!"
    .space 16
    .asciz "Hey you!#nWhat are you doing there!"
    .asciz "(!?  Who is that?)"
    .space 25
    .asciz "Oh, it's you $p00.#r#>0_104I heard through the grapevine that you're now $L.#r#>0_103Not to add pressure, but if your grades are too low, no one wants to talk to you.#kThat makes it hard to improve your dueling skills.#rI would force you to take make-up classes, but...#r#>0_101How's this.  I'll give you a special opportunity.#rNow don't tell Chancellor Sheppard,#kbut if you win this duel, I'll secretly raise your rank.#rPlus if you have any remaining LP left over, I'll give that to you as money.#r#>0_102Let's start!"
    .asciz "#>0_102I knew you could do it if you put your mind to it!#kAs a reward, I'll change your title.#r#>0_101Don't waste this opportunity.  Study hard for your next exam and score at the top of your class!#k#>0_102Good luck!"
    .asciz "That's not how you get ahead.#r#>0_101You have good cards, so that's not the problem.#rMaybe you're not choosing the right cards for your Deck.  You oughta look into that.#rStudy hard for your next exam and score at the top of your class!#k#>0_102Good luck!"
    .asciz "Oh, you were close!#rI said you had to win the duel, so I can't change your title.#r#>0_101You have good cards, so that's not the problem.#rMaybe you're not choosing the right cards for your Deck.  You oughta look into that.#rStudy hard for your next exam and score at the top of your class!#k#>0_102Good luck!"
    .byte 0x00
    .asciz "Hey there $p00.#nAnything I can help you with?#r............I see.#kEveryone wants a change now and then.#rYou might be due for one.#rIf you defeat me in a duel, I'll let you change your name.#rLet's begin!"
    .byte 0x00
    .asciz "Impressive, $p00.#nLike I promised, I'll change your name."
    .byte 0x00
    .asciz "Is the name $p00 OK?"
    .byte 0x00
    .asciz "Alright then, $p00.  Good luck!"
    .asciz "Hmm...  Sorry, but your skills aren't good enough.#rKeep trying and you'll make it, $p00!"
    .asciz "Do you want to keep the name $p00?"
    .byte 0x00
    .asciz "Welcome, elite duelists!#kMy name is $p31, the chancellor of Duel Academy.#rI know many of you are nervous, but you were all accepted based on your merits.#r#>0_312Study hard, duel hard and play hard to become the next $l01!"
    .byte 0x00
    .asciz "Congratulations on your acceptance to Duel Academy.#rTo make things official, write your name on this document."
    .asciz "So you're $p00.#kStudent, your dorm is...#n$y0.#r$S19 is next to the bridge leading to the harbor. Your orientation continues there.#rGood luck!"
    .byte 0x00
    .asciz "Welcome to $y0!#nI'm the headmaster of $y0, $p09."
    .asciz "And this little buddy is $C4Pharaoh$C1."
    .asciz "I'm $P01.#nNice to meet ya!"
    .asciz "Hi there.#nI'm $P02, $p01's roommate."
    .asciz "I'm $P03.#nI'm like the oldest one here.#r#>0_034Mainly because I've been flunking my classes..."
    .byte 0x00
    .asciz "Duel Academy has#n$y0,#n$y1#kand $y2.  They're three different $C3dorms$C1.#rYou're assigned to a level depending on your entrance exam score.  #rLooks like you're here in $y0 with us.#rHowever, there's a test every month to change dorms, so depending on your grade,#kyou may go to a different dorm.#rIf you score really well, you can choose whatever dorm you want.#rOther than your dorm, you also get a duelist $C3title$C1.#rThe title has different ranks.  \"$l12,\" \"$l11,\" \"$l10\"...#rThe top rank is \"$l01!\"#nOnly one person in the entire school can get that rank!"
    .asciz "Yeah, we don't need two kings in one school."
    .byte 0x00
    .asciz "I'm gonna be $l01 like tomorrow!"
    .byte 0x00
    .asciz "Yeah, if anyone can become $l01, I think it'll be you."
    .byte 0x00
    .asciz "I don't \"think.\"  I \"know!\" I KNOW I'll be $l01!"
    .byte 0x00
    .asciz "I guess so.#nHa ha ha..."
    .byte 0x00
    .asciz "But to become $l01, there's more to it than winning lots of duels.#kThere are a bunch of other requirements."
    .byte 0x00
    .asciz "Hundreds and thousands of duelists have tried to become the $l01, but it's like impossible."
    .asciz "Hey, I already said I'm gonna be $l01!  Didn't you hear me?"
    .asciz "Becoming $l01 doesn't depend on what dorm you're in.#kIt's all about fulfilling the requirements.#r#>0_094In all the years I've been here, no one from this dorm has ever become $l01.#r#>0_092But I sense something special about you.#nYes indeed."
    .byte 0x00
    .asciz "Why don't you walk around the school and duel with the other students and collect cards.#rBut in order to do that, you'll have to master the controls.#rIf you don't know the controls, select \"$C3Tutorial$C1\" from the menu before you go to sleep.#rSelect it to learn the controls.#rYou can learn how to construct a Deck and learn the controls during a duel.#rIf you want, I can explain them to you.  What do you say?"
    .asciz "What will you do?"
    .asciz "Listen"
    .byte 0x00
    .asciz "Don't listen"
    .byte 0x00
    .asciz "If you don't know the controls, select \"$C3Tutorial$C1.\"  You ought to remember that.#r#>0_022I'll see you tomorrow!"
    .byte 0x00
    .asciz "It's time for today's lesson.#rLet's begin with Field Spells.#r$p05, can you explain it to the class?"
    .asciz "Unlike Normal Spells, Field Spells are placed on the \"Field Spell Zone.\""
    .byte 0x00
    .asciz "That's $P05.#rShe's one of the best duelists in $y2.  Make that the entire school!"
    .byte 0x00
    .asciz "Lot of $y2 students come from the best middle school dueling academies.#rThey get the top grades in everything.  Man, I wish I was that smart...#rAnyway, it doesn't matter what dorm we're in.  We all take classes together.#rI already told you yesterday, but there's a test once a month to change dorms, and -"
    .byte 0x00
    .asciz "You there!#k#>0_083What are you whispering about?  Care to share with the entire class?"
    .asciz "Oh oh..."
    .byte 0x00
    .asciz "You and that pipsqueak!#nIf you don't care to learn, I suggest you leave!"
    .asciz "I'm sorry sir.  Won't happen again sir..."
    .asciz "Aww man, that was the worst."
    .byte 0x00
    .asciz "Oh yeah.#nI forgot to tell you something yesterday.#rI got some time before the next class, so I'll teach you how to use your $C3PDA$C1.#rYou can use your PDA in your room at night or when you're going somewhere.#rWhile moving, use your PDA $C3by pressing Start.$C1#rWith your PDA, you can $C3edit your Deck$C1 or $C3trade your cards$C1.#kYou can also $C3check your schedule or your grades$C1.#rYou test dates are on the schedule, so you better not miss that.#rOh, one more thing.#kYou can use your PDA $C3to send mail$C1 to people you meet in Duel Academy.#rTo request a duel via mail,#kall you have to do is select your opponent and date on the Mail Screen.#rOh oh oh oh!  I forgot another important thing!  Man, what's with my brain?#kIf you want to stop playing, make sure you \"$C3save$C1.\"#rSelect \"Save\" on your PDA to record your progress.#r\"Save\" before switching the power off!#kRemember remember REMEMBER that!  You don't know how panicked I was when I forgot my first time!#r#>0_022Ah, look at the time!  Let's get to our next class!"
    .byte 0x00
    .asciz "Hello hello.#n$p00, if I'm not mistaken.#rYour family sent you some money.  I've been holding it for you.#r#>0_092Don't worry - I didn't steal any of it.  Here you go.  All 3000 DP of it."
    .asciz "$C3DP$C1 are Duel Points.  Use them to buy card packs at $s06.#rYou can $C3gain DP by defeating opponents$C1 in a duel.#kYou'll find people to challenge all around campus.#rWhen you're ready, duel many opponents and gain lots of DP.#rHowever!#nDon't waste your DP.  Use them wisely."
    .byte 0x00
    .asciz "Ah, $p00!  I've been looking for you.#kYour family sent you money again this month.#r#>0_092Here's 1000 DP."
    .asciz "Don't waste your DP.  Use them wisely."
    .byte 0x00
    .asciz "Welcome to $s06! $t"
    .asciz "Here at $s06, you can $C3buy packs with the DP$C1 you acquired in your duels.#rYou can also $C3input passwords to get cards$C1."
    .asciz "We don't always sell the same packs.#rIt all depends on the time of year, your rank, the cards you own and a bunch of other factors. $t"
    .asciz "$C3We get new packs every Tuesday$C1,#nso make sure you get here before we sell out!  "
    .byte 0x00
    .asciz "$s06 is $C3closed on Sundays$C1.$t#nTherefore, if you want cards, make sure to come on $C3Saturday$C1. $t"
    .asciz "$s06 will have our grand opening this weekend, so come back then."
    .asciz "See you then! $t"
    .byte 0x00
    .asciz "That's game!  I win again!"
    .byte 0x00
    .asciz "#>0_024Aww man, I lost.#nYou're too tough, Jaden."
    .asciz "#>0_012Thanks!#nI am the future $l01, you know."
    .asciz "Well, it would be nice if you take it easy on me..."
    .asciz "#>0_011You don't mean that, do ya?  You always gotta go all-out in a duel!"
    .byte 0x00
    .asciz "#>0_021Oh hey, $p00!"
    .byte 0x00
    .asciz "#>0_011$p00!#nYou're just in time.#r#>0_012I was testing my new Deck against $p02, but the duel was over in thirty seconds."
    .asciz "#>0_024C'mon, it lasted longer than that."
    .asciz "#>0_011I want to duel against everybody so that I know my Deck's the best.#r#>0_015So let's duel right now, $p00!"
    .asciz "#>0_021Yeah, I'd love to see that!#n#>0_021$p00 versus Jaden!  That'll be cool!"
    .asciz "#>0_012Get your game on!"
    .byte 0x00
    .asciz "Whoa, I lost.#kI guess I have a lot of fixin' to do."
    .byte 0x00
    .asciz "You're awesome, $p00!#k#>0_021Jaden, back to the drawing board!"
    .asciz "You're better than I thought!#nThanks for the duel!#r#>0_012Here, I'll give you this as a gift!"
    .asciz "And that's game!#kI win, $p00!"
    .byte 0x00
    .asciz "You did it, Jaden!"
    .byte 0x00
    .asciz "That decides it.  I'm using this Deck for the next duel exam!"
    .asciz "Uh, Jaden?#rThe theme changes for every practical exam, so you can't use that Deck.#kYou'll have to make a special one for the test."
    .byte 0x00
    .asciz "Oh really?#n#>1_1003#rWho made up that rule?"
    .byte 0x00
    .asciz "Well, you still managed to make a great Deck, so I wouldn't be worried."
    .asciz "You're right.#k#>0_015$p00!#nThat was great!"
    .byte 0x00
    .asciz "Thanks for the help!#nSee ya later!"
    .asciz "Oh man.#nThere's nothing I hate more than ties.#r#>0_013It's like a book without the last chapter."
    .byte 0x00
    .asciz "But Jaden...#k#>0_021It was such a close duel.#nI could barely breathe!"
    .asciz "I really thought I had it this time.  "
    .byte 0x00
    .asciz "You can always reconstruct your Deck."
    .asciz "That's true.#rAnyway, $p00!  We'll get a real winner next time!"
    .asciz "Thanks for the help!#nSee ya later!"
    .asciz "Hey you!  Stop!"
    .asciz "You came up to me and you don't even say hi?#rThese $Y slackers are the worst!#kWhat a loser!"
    .asciz "Yeah!  $p00, you think you're better than us?#nKnow your place!"
    .asciz "$p06!#rYou don't need to get your hands dirty with the likes of him, $p06.#kLet me handle it!"
    .asciz "No, I'll do it!#nLet me go first!"
    .asciz "Heh, do what you like.#kBut I'll warn ya.#nIt won't be as easy as you think..."
    .byte 0x00
    .asciz "Ahhhh!#kMy \"$c5031!\""
    .byte 0x00
    .asciz "Dude, you're good for nuthin'!#rI'll show ya how it's done!#nWatch this!"
    .byte 0x00
    .asciz "Alright!#kYou saw the true power of my \"$c5031!\""
    .byte 0x00
    .asciz "What a pathetic duel.#rMaybe you should take on someone at your skill level.#rLike a preschooler!"
    .asciz "See ya, loser!#kDon't show your face around here again!"
    .asciz "No way!#kHow could my \"18 Deck\" lose?"
    .asciz "Hey, you lost too!  After you made fun of me!  Now who's really good for nothing?"
    .asciz "What!  Say that to my face again!"
    .asciz "Silence!#kIt's pathetic watching you two!#nBack off!#r#>0_061I'll handle this!#rDon't think you're all that because you beat these two weaklings.#r#>0_062It's time to face your worst nightmare!#rAnd that nightmare is me!  $P06!"
    .asciz "How's that!#kNobody beats my \"18 Deck!\""
    .asciz "What a pathetic duel.#rMaybe you should take on someone at your skill level.#rLike a preschooler!"
    .asciz "$p00, you're nothing!"
    .asciz "This is... impossible..."
    .byte 0x00
    .asciz "$p06 lost to a dropout?"
    .asciz "$p00...How dare you...#rYou two!  Snap out of it!#nWe're leaving!"
    .asciz "Ah!  Y-Yes sir!"
    .asciz "(They dropped something.)"
    .asciz "Acquired %CARD%, %CARD% and %CARD%!"
    .asciz "Ha ha ha!#rWhat's wrong, $p00?#nSo scared that you can't even talk?#rIf you don't want to lose again, all you have to do is remember this:#rDon't duel me!#k#>0_062Don't duel $p06!#rMwa ha ha ha ha ha!"
    .byte 0x00
    .asciz "That's why you're $p06!#nThat's why you're champ!#k#>0_242See ya, you dropout!"
    .byte 0x00
    .asciz "$p00, you're nothing!"
    .asciz "\"Power Bond!\"#k#>0_021I can use \"Power Bond\" the same way I use \"Polymerization,\"#r#>0_021but the Machine-Type monster I Fusion Summon has double the attack points.#r#>0_021However, my brother won't let me use this card.#n#>0_021#r#>0_021--When I was a kid, I tried using \"Power Bond\" against this bully.#r#>0_021But it backfired.  Luckily...or unluckily...my brother jumped in right when I was about to lose.#r#>0_021That's why my brother says that I'm not good enough to use this card.#r#>0_021#n#>0_023...Argh!#k#>0_021I activate my Spell Card \"Polymerization!\""
    .byte 0x00
    .asciz "Ahhhh!#n#>1_2003#r#>0_024I'm just not good enough...#kI'll never become $l01!  It's impossible!#rI'm leaving this island!"
    .asciz "($p02 dropped something.)"
    .asciz "$p02..."
    .asciz "I should've told you.#r#>0_051$p02 has an older brother.#nAnd he goes to this school.#rHe's the best student in $y2,#n\"$p07.\"#rNot only is he tops in his dorm... but the entire school."
    .byte 0x00
    .asciz "It looks like you want to know why $p02 won't let him use \"$c6398.\"#rIf you want, I'll talk to $p07.#rCome to $s23 tonight.#nMake sure to bring $p02 also."
    .byte 0x00
    .asciz "So you're $p00.#k$p05 told me what happened."
    .byte 0x00
    .asciz "Zane..."
    .asciz "Looks like you want to drop out of school, $p02."
    .byte 0x00
    .asciz "Big brother, I-"
    .asciz "Fine, you should.#kGo ahead and leave."
    .byte 0x00
    .asciz "But $p00, I heard rumors about you.#rYour duels are causing a storm.#rI'm curious how good you are.#rLet's duel right here, right now."
    .byte 0x00
    .asciz "#>0_023My brother wants to duel $p00?"
    .asciz "...Nice.#nThanks.#r#>0_071$p02, we'll talk after this duel.#nWait there."
    .byte 0x00
    .asciz "...That was a good duel.#rA good duelist is ready for anything.#rAnd that means not just knowing how to use all of your cards but knowing how to play them as well.#r#>0_072And you play you cards well, Jaden."
    .asciz "Of course!#rKnowing how to USE a card and knowing how to PLAY it #kare two totally different things!#r#>0_024I knew which card to use#rbut I wasn't paying attention to my opponent, so I didn't know how to play it!#r#>0_023It really has nothing to do with \"$c6398!\"#kThat's what Zane was trying to tell me all those years ago!#rI get it now!"
    .byte 0x00
    .asciz "So $p02.#kYou wanted to talk to me about something?"
    .asciz "No, not anymore!#r#>0_021But I think you should go back to your dorm.  Everyone's probably worried about you.#r#>0_022Good night, Zane!"
    .asciz "Heh...#kYou have good friends."
    .byte 0x00
    .asciz "Zane, I'm not giving up anymore!#rI will master using \"$c6398!\"#rWatch out Zane...#nI'm coming for you!"
    .asciz "Hi $p.#nCongratulations on your victory the other day.#nI haven't had a competitive duel in awhile.#nThe first one in months.#nTo change the subject, there's someone who wants to watch us duel.#nLet's duel again in front of him.#nI'll wait for you at $m."
    .byte 0x00
    .asciz "You're $p00, the one who defeated the king of Duel Academy?  YOU defeated $p07?#rI won't believe it until I see it!#r#>0_083The only way you'd ever beat him is if you were cheating!#kAnd I'll catch you with my own eyes!"
    .asciz "Sorry.#r#>0_071I tried explaining the truth to Dr. Crowler.#rBut he doesn't believe me."
    .asciz "Here's the deal:#rI am the top academic proctor in all of Duel Academy.#kI order you two to duel, and I'll be the judge!"
    .byte 0x00
    .asciz "Such a hassle.  Sorry to get you involved in this."
    .byte 0x00
    .asciz "What?!?!?!?#k$p07 lost to $p00?#rI don't believe it!#nInconceivable!"
    .byte 0x00
    .asciz "Heh...#kNot only did you beat me once, you beat me twice.#r#>0_072You're now the new top duelist in Duel Academy.#kCongratulations, $p00.  Or shall I call you \"champion\" instead."
    .byte 0x00
    .asciz "Why?  How?#kWhy?  Why?  Why?!?#nWHYYYYYY?"
    .asciz "Hee hee hee hee hee!#rI knew $p00 only beat $p07 by luck!#r#>0_081Nothing more to see here.#r#>0_082I'll see you in class, young slacker.#nBye!"
    .asciz "Whatever he says, you did defeat me once.  That's something to be proud about.#r#>0_072Let's duel again sometime, $p00."
    .asciz "Out for the count again!  Don't you ever get tired of losing?#rA loser like you could never be $l01!"
    .byte 0x00
    .asciz "Yeah, go back to dueling middle school!"
    .asciz "Ha ha ha ha ha ha ha!"
    .asciz "Argh!  I can't stand them busting my chops!#k$p15, I hope you're ready!"
    .asciz "We're gonna do it again tonight?#n$p14..."
    .asciz "Of course!#r$C3I'll crush them like the roaches they are$C1!"
    .byte 0x00
    .asciz "Who's there!"
    .byte 0x00
    .asciz "!!#kHey, it's $p00!#nHow long have you been there?"
    .byte 0x00
    .asciz "You...#nYou were eavesdropping!"
    .asciz "What should we do, $p14?"
    .byte 0x00
    .asciz "Grr!#nI lost..."
    .asciz "W-Wait, $p00!#kIt's my turn to duel you!"
    .byte 0x00
    .asciz "$p15?#kBut you have no shot at winning!"
    .asciz "It's okay, $p14.#nI've seen you duel, so I know what to do.#r#>0_151C'mon, $p00!#nTry me out for size!"
    .byte 0x00
    .asciz "Argh!#k#>0_141I didn't think it would end in a draw."
    .byte 0x00
    .asciz "W-Wait, $p00!#n#>0_151It's my turn to duel you!"
    .asciz "$p15?#kBut you have no shot at winning!"
    .asciz "It's okay, $p14.#nI've seen you duel, so I know what to do.#r#>0_151C'mon, $p00!#nTry me out for size!"
    .byte 0x00
    .asciz "R-Right!#n#>0_151"
    .asciz "Hello?#n#>0_001Anyone there?#n#>0_001"
    .asciz "Oh oh!#k#>0_141We're breaking school rules by using the arena after curfew!#k#>0_141Let's make tracks, $p15!"
    .byte 0x00
    .asciz "Okay.#n#>0_151Night, $p00!"
    .byte 0x00
    .asciz "???#k#>0_081Not a single person here.#k#>0_081But I heard voices...  It must be ghosts!#k#>0_084Eeeeek!#k#>0_081I'm going home!"
    .asciz "Sorry, $p14.#kI knew I wasn't good enough."
    .byte 0x00
    .asciz "You're wrong.  You did great, $p15.#r...Here, $p00.#nHere's the card I promised."
    .byte 0x00
    .asciz "Sorry, $p14.#kI thought I had it..."
    .asciz "You're wrong.  You did great, $p15.#kAnyway...#nYou heard correctly.#rWe're $C3going to eat them$C1.#r#>0_143......Huh?#k$C3Going to beat them$C1...#k$C3Going to eat them$C1...#r#>0_142T-That's right.#nWe're going to eat them.  Eat the doughnuts in our room.#r#>0_141So that's why we're walking around here.  For exercise.#rTo get our appetites going.  So we can eat.  Eat the doughnuts.  Yeah.#k#>0_142Right, Beauregard?"
    .asciz "Snap out of it, Avian!  Sparkman!#rC'mon you guys, act like real heroes!"
    .byte 0x00
    .asciz "Heh heh!  How's that!#nThey can't beat up a cute girl!#rThat's not heroic!"
    .byte 0x00
    .asciz "Your heroes aren't working for you.  They're obeying me, $p01!"
    .byte 0x00
    .asciz "Aiyaiyai!"
    .asciz "Don't worry.  I'll break them out of their spell.#rHowever...#kYou have to promise not to tell anyone my secret!"
    .byte 0x00
    .asciz "What will you do?"
    .asciz "Call out to Jaden"
    .asciz "Talk to Jaden"
    .asciz "What is it, $p00?#nI'm kinda busy.  Can you wait 'til later?"
    .byte 0x00
    .asciz "What will you do?"
    .asciz "Continue to call out to Jaden"
    .asciz "Jeez.#nThat wasn't cool.#rMy heroes acted like zeroes."
    .byte 0x00
    .asciz "I'm starting to feel sorry for what I did.#rSorry, $p01!#nI didn't mean to upset you."
    .asciz "What's going on, Jaden?"
    .asciz "Yeah, what are you doing here?#nHuh?"
    .byte 0x00
    .asciz "Argh!#rLook what happened!#nYou were so noisy that you attracted attention!"
    .asciz "Dude, what is $p20 and $p00 doing here?"
    .asciz "#>0_022What were you three doing?"
    .asciz "...You were going to find out anyway.#k#>0_201Don't tell anyone about this."
    .asciz "What?!?!?!?#nAww man, you were a girl, $p19?"
    .byte 0x00
    .asciz "That's totally weird!"
    .asciz "Stop staring.#kYou're embarrassing me.#r#>0_191There's no point in hiding my identity any longer.#kHere, $p01, I'll give you back your hero cards."
    .byte 0x00
    .asciz "I wasn't planning to tell anyone, you know.#r#>0_011You should chill out next time."
    .asciz "Hee hee, yeah."
    .byte 0x00
    .asciz "And $p00, you're to blame too.#rYou made things all weird and confusing!"
    .byte 0x00
    .asciz "#>0_011Oh well, no biggie.  What's done is done.#rThanks for dueling.  It cleared things up.#kTake this.  Thanks!"
    .asciz "Let's all go home!"
    .byte 0x00
    .asciz "???#kYou're not going to ask me why I was in disguise?"
    .byte 0x00
    .asciz "I'm pretty sure there's a reason.  Why else would you dress like a guy?#rBut it's none of my business."
    .byte 0x00
    .asciz "$p01..."
    .asciz "#>0_015Besides, I kinda figured out why you came here during our duel.#rDueling solves a lot of mysteries.#r#>0_012Now if you don't hurry up, I'm gonna ditch you!"
    .byte 0x00
    .asciz "Wait up, Jaden!"
    .asciz "I totally have no clue what's going on."
    .asciz "Heh, that was cool.#r#>0_191Let's go home too!#n$p00!"
    .asciz "Hey you!  $p00!#kWait up!"
    .asciz "Sorry to trouble you, but will you show me your Deck?#r!#k#>0_182You do have it!#k\"$c4758!\"#r#>0_181Excuse me for frightening you.#r\"$C2Jinzo$C1\" told me that you had this card in your Deck.#rThe \"$p18 Seance Crew\" meet once a week to communicate with the beyond.#rIt allows us to speak with the spirits.#rI'm serious!  This is how ordinary people are able to talk with the spirits.#r#>0_182My long exposition is over. Let me get to the point.#rWould you like to join the \"$p18 Seance Crew?\"#r#>0_181The entrance exam is simple.#nAll you have to do is duel me.#rHowever, $C3you must use the Seance Deck I prepared$C1.#rThe cards will inform me if you are worthy of joining our crew.#rWhat do you say?"
    .byte 0x00
    .asciz "What will you do?"
    .asciz "Excellent.#k#>0_181We'll start the test right now.#rAre you ready?#kThen let the duel begin!"
    .byte 0x00
    .asciz "...You say that, but you already have a Deck in your hand...#rYou're totally into it!#r#>0_181We'll start the test right now.#rAre you ready?#kThen let the duel begin!"
    .asciz "That was an exciting duel!  I can't believe that was an entrance test!#r#>0_181The spirits have determined that you...#r#>0_182...pass!  Congrats!#kStarting from today, you're also a \"$C3Seance Duelist$C1!\"#r#>0_181To commemorate this event, I'll give you this card as a present!"
    .byte 0x00, 0x00
    .asciz "#>0_213Ahem!#r#>0_212Hey, $p00!#kI have some things I want to ask you.  Will you help me?#r#>0_211All you have to do is answer my questions.#kHere I go."
    .byte 0x00
    .asciz "Ha ha, that's all I need to know.#r#>0_212Thanks, $p00.#n#>0_211I appreciate it."
    .byte 0x00
    .asciz "See ya!"
    .asciz "See ya!"
    .asciz "Everyone, take your seats.#kI have an important announcement.#r#>0_081$p00!#nAnd $p06!#rToday, you two are going to duel for dorm rooms!  You may be switching dorms!"
    .asciz "What?  Switch dorms with $p00!#r#>0_064What's this all about, $p08!#nWhy do I have to duel this slacker!"
    .byte 0x00
    .asciz "It's because you've lost so many times against $p00."
    .byte 0x00
    .asciz "So if I lose, I go down in rank?"
    .byte 0x00
    .asciz "At least your hearing still works.#nThat's exactly what I'm saying."
    .asciz "...I fall in rank if I lose!"
    .byte 0x00
    .asciz "$p06 and $p00.#kAre you two ready?#r#>0_082We'll now start the duel to see if you two change dorms!"
    .asciz "Bring it, $p00!#rYour Deck is nothing but a joke, and I got the punchline!"
    .byte 0x00
    .asciz "Mwa ha ha ha ha ha ha ha!#kHow's that, $p00!#r#>0_061A slacker like you never had a chance!"
    .asciz "Oh, dear me.#rSeems like all your wins were through luck, $p00.#r#>0_083Uh, what?#k#>0_082O-Of course I believed in $p06.  Never doubted him for a second.#rHe just had a streak of bad luck.#rSo welcome back, #n$p06."
    .asciz "You heard him!#kWhen your luck runs out, $p00, so does your prestige!#rHa ha ha ha!"
    .asciz "Ahhhhh!#rYou just lucked out again!#kOne more duel!"
    .asciz "There's no need for another duel."
    .asciz "Congrats, $p00.#kI permit your transfer to $y2.#r#>0_081Here's your beautiful new blue uniform."
    .asciz "$p00...#kI'll get you for this!"
    .asciz "(2 hours later...)"
    .byte 0x00
    .asciz "Ah, there you are, $p00.#rChancellor Sheppard needs to speak with you ASAP.#rCome with me to $s07 right now."
    .byte 0x00
    .asciz "Argh!#kAhhhhh!#n#>1_1503#rGwaaaaaaaaa!#n#>1_3003#r#>0_064Ergh...#nI'm sorry, my brothers."
    .asciz "Hee hee hee...#k#>0_062Ha ha ha ha ha ha ha!#rI win, $p00!"
    .byte 0x00
    .asciz "$p06 Thunder!#nYou did it!#n#>1_5003"
    .byte 0x00
    .asciz "Thunder!#nThunder!#n#>1_8003"
    .byte 0x00
    .asciz "Wonderful!#r#>0_311That was a fabulous duel worthy of the school representatives.#n$p00.#rAnd you too--#k#>0_312$p06!"
    .asciz "......Chancellor.#kI still have some unfinished business here.#rWill you take me back?"
    .byte 0x00
    .asciz "Of course!#r#>0_311$p06, you were always welcome."
    .asciz "That means you're part of our group now, $p06!"
    .byte 0x00
    .asciz "Wait a sec!#rI didn't agree to that!"
    .byte 0x00
    .asciz "To welcome $p06 to our crew-"
    .byte 0x00
    .asciz "Hey! I didn't agree!"
    .byte 0x00
    .asciz "The man!"
    .byte 0x00
    .asciz "The champ!"
    .byte 0x00
    .asciz "The dude!"
    .asciz "For you!"
    .byte 0x00
    .asciz "$p06 Thunder!#r#>0_063...I can't believe it!#kHow can I be friends with these slackers!"
    .asciz "$p06...Thunder!!!#n#>1_9003"
    .asciz "$p06!"
    .asciz "Thunder!"
    .byte 0x00
    .asciz "Here I come, $p00!#k#>0_061I promise I won't lose this duel!#n#>0_061"
    .asciz "What?#kA draw?#rAnd I was only one step away from victory!"
    .byte 0x00
    .asciz "$p06 Thunder!#nYou did it!#n#>1_5003"
    .byte 0x00
    .asciz "Thunder!#nThunder!#n#>1_8003"
    .byte 0x00
    .asciz "Quiet, everyone!#kNow's the time for the award ceremony!#r#>0_082The Chancellor would like to present some words to both competitors!"
    .asciz "Congratulations, $p00!"
    .byte 0x00
    .asciz "That was a fabulous duel worthy of the school representatives.#kAnd you too--"
    .asciz " $p06!"
    .byte 0x00
    .asciz "......Chancellor.#kI still have some unfinished business here.#rWill you take me back?"
    .byte 0x00
    .asciz "Of course!#r#>0_311$p06, you were always welcome."
    .asciz "That means you're part of our group now, $p06!"
    .byte 0x00
    .asciz "Wait a sec!#rI didn't agree to that!"
    .byte 0x00
    .asciz "To welcome $p06 to our crew-"
    .byte 0x00
    .asciz "Hey! I didn't agree!"
    .byte 0x00
    .asciz "The man!"
    .byte 0x00
    .asciz "The champ!"
    .byte 0x00
    .asciz "The dude!"
    .asciz "For you!"
    .byte 0x00
    .asciz "$p06 Thunder!#r#>0_063...I can't believe it!#kHow can I be friends with these slackers!"
    .asciz "$p06...Thunder!!!#n#>1_9003"
    .asciz "Hee hee hee... Ha ha ha ha ha ha ha!#r#>0_061I win, $p00!"
    .asciz "Chazz Thunder!  You did it!#r#>0_001That's why you're The Thunder! Chazz Thunder!"
    .asciz "Wonderful!#k#>0_311That was a fabulous duel worthy of the school representatives.#n#>0_311$p00.#k#>0_311And you too--#r#>0_312Even you, Chazz!"
    .byte 0x00
    .asciz "......Chancellor.#r#>0_061I still have some unfinished business here.#n#>0_061Will you take me back?"
    .byte 0x00
    .asciz "Of course!#k#>0_311Chazz, you were always welcome.#n#>0_311"
    .asciz "That means you're part of our group now, Chazz!"
    .asciz "Wait a sec!#r#>0_061I didn't agree to that!"
    .asciz "To welcome Chazz to our crew-"
    .asciz "Hey! I didn't agree!"
    .byte 0x00
    .asciz "The man!"
    .byte 0x00
    .asciz "The champ!"
    .byte 0x00
    .asciz "The dude!"
    .asciz "For you!"
    .byte 0x00
    .asciz "Chazz Thunder!#r#>0_064...I can't believe it!#k#>0_061How can I be friends with these slackers!"
    .asciz "Thunder!  Thunder!#r#>0_001Chazz Thunder!#n#>0_001"
    .byte 0x00
    .asciz "I heard he showed up again last night!"
    .byte 0x00
    .asciz "Yeah, me too!  And he stole some rare cards!#k#>0_241Huh?"
    .asciz "I think I know what they were talking about.#rThere are rumors that someone in school is dueling using the ante rule.#rIf you lose, you gotta give up your rare card.#kAnd that breaks school rule number one: no stealing!#rHe's said to be a giant that's big as a mountain.#rAnd he only appears at night.#r#>0_033A giant duelist of the night... Brrrr!"
    .byte 0x00
    .asciz "This is horrible!#rMy elite students are losing to some no-name stranger?#rAnd with the ante rule?  So many violations!#r#>0_084I won't have it!#kNot because I care about the kids, but it looks bad on me since I'm the headmaster!#kHuh?"
    .asciz "#>0_082Oh yes.#nI'll have them do my dirty work.#r#>0_081Hello!#kHello children!"
    .byte 0x00
    .asciz "Ahh!#nDoctor $p08!"
    .byte 0x00
    .asciz "I have an extra special assignment for you."
    .asciz "Coming from you, it sounds bogus."
    .asciz "Shut your lip!  If you accept this extra special assignment, I'll let you skip homework for a week."
    .asciz "Really?  That does sound lishus."
    .byte 0x00
    .asciz "I promise.#nLook into my eyes.#r#>0_082Do you see any lies?"
    .asciz "You're making us uncomfortable...#nSo what's the assignment?"
    .byte 0x00
    .asciz "There's someone dueling using the ante rule and stealing rare cards.#rI want you to capture him and find out who he is!"
    .asciz "What?#kThe giant duelist of the night?  You have to be kidding!"
    .asciz "Well.#r#>0_082You have your task.  Ta taa.#kBye bye!"
    .byte 0x00
    .asciz "You think he'll really show up?"
    .asciz "Ahhhhh!#n#>1_5003"
    .asciz "Did you hear that?#kIt came from over there!"
    .byte 0x00
    .asciz "Ahh!  Oh..."
    .asciz "Y-You're $p15 from $y1!"
    .asciz "W-What should I do..."
    .asciz "Stay back, $p15!#nI'll handle the rest!"
    .asciz "You too, $p14?#kWhy are you doing this?#rYou were totally lishus in this duel.  You should just duel normally."
    .byte 0x00
    .asciz "Ahhhhh!"
    .asciz "You did it, $p00!#kThat was lishus!#nWhat an attack!"
    .byte 0x00
    .asciz "We lost...#kDo what you want with us."
    .asciz "$p14...#kPlease let $p14 go."
    .byte 0x00
    .asciz "!?#k#>0_141$p15..."
    .byte 0x00
    .asciz "You're the only one in Duel Academy who's looked out for me.#rBut I couldn't do anything for you."
    .asciz "......"
    .byte 0x00
    .asciz "So now I have my chance to repay you.  I know you'll be a great duelist."
    .byte 0x00
    .asciz "But if you get expelled, you can't become a game designer!"
    .byte 0x00
    .asciz "#>0_152Don't worry about me."
    .byte 0x00
    .asciz "$p15..."
    .asciz "Dude.#nI feel bad now.#nDude...#r$p00, we gotta let them go."
    .byte 0x00
    .asciz "What?"
    .asciz "Thank you, $p00.#r#>0_142No more tricks.  I'll make sure to duel fair and square!#r#>0_141So I hope you'll duel me again!"
    .asciz "#>0_152Awesome."
    .asciz "I'll give you this.#k#>0_142See ya!"
    .asciz "Be quiet!  QUIET!#k#>0_141I'll do whatever it takes to win!"
    .asciz "$p14..."
    .asciz "Here I come, $p00!  You're next on my hit list!"
    .asciz "This is what I can do when I'm not nervous!#r#>0_141Now fork over your rare card!"
    .asciz "Outta my way, $p15!  Move!"
    .byte 0x00
    .asciz "......Let's stop doing this, $p14.#kYou're plenty tough without having to resort to scare tactics."
    .byte 0x00
    .asciz "......"
    .byte 0x00
    .asciz "#>0_151Guys, take me to the Chancellor.#rTurn me in for stealing the rare cards."
    .byte 0x00
    .asciz "#>0_143W-What are you saying, $p15?"
    .asciz "$p14..."
    .asciz "You're the only one in Duel Academy who's looked out for me.#rBut I couldn't do anything for you."
    .asciz "......"
    .byte 0x00
    .asciz "So now I have my chance to repay you.  I know you'll be a great duelist."
    .byte 0x00
    .asciz "But if you get expelled, you can't become a game designer!"
    .byte 0x00
    .asciz "#>0_152Don't worry about me."
    .byte 0x00
    .asciz "$p15......"
    .byte 0x00
    .asciz "Dude.#nI feel bad now.#nDude...#r$p00, we gotta let them go."
    .byte 0x00
    .asciz "What?"
    .asciz "Thank you, $p00.#r#>0_142No more tricks.  I'll make sure to duel fair and square!#r#>0_141So I hope you'll duel me again!"
    .asciz "(Later...)"
    .byte 0x00
    .asciz "Alright!#kI got my \"$c5031\" back!"
    .asciz "How did he-?#rWhat the-?#kWhat's going on?!?"
    .byte 0x00
    .asciz "......"
    .byte 0x00
    .asciz "Guys, take me to the Chancellor.#r#>0_151Turn me in for stealing the rare cards."
    .byte 0x00
    .asciz "W-What are you saying, $p15?"
    .byte 0x00
    .asciz "$p14..."
    .asciz "#>0_151You're the only one in Duel Academy who's looked out for me.#r#>0_151But I couldn't do anything for you."
    .asciz "#>0_141......"
    .asciz "#>0_151So now I have my chance to repay you.  I know you'll be a great duelist."
    .asciz "#>0_141But if you get expelled, you can't become a game designer!"
    .asciz "#>0_152Don't worry about me."
    .byte 0x00
    .asciz "#>0_141Beauregard..."
    .byte 0x00
    .asciz "Dude, I feel bad now.#r#>0_031$p00, we gotta let them go."
    .asciz "#>0_141What?"
    .byte 0x00
    .asciz "............#k#>0_141Thank you, $p00.#r#>0_142No more tricks.  I'll make sure to duel fair and square!#r#>0_141So I hope you'll duel me again!"
    .byte 0x00
    .asciz "#>0_152Awesome."
    .asciz "Alright!#n#>0_231I got my \"$c5031\" back!"
    .byte 0x00
    .asciz "How did he-?  What the-?#k#>0_081What's going on?!?"
    .asciz "Knock knock..."
    .byte 0x00
    .asciz "No way...#kI...#rI can't win even when I use $l01's Deck!#rI have no talent!"
    .byte 0x00
    .asciz "Ha ha ha...#kAwesome!  I am the greatest!#rHa ha ha ha ha ha!#kNo one can beat me now!#rNot $p08, not even Zane!  No one!"
    .asciz "Oh, you think so."
    .asciz "!?"
    .byte 0x00
    .asciz "Zane?!?#kWhat are you doing here?"
    .asciz "$p08 asked me to look into you.#rHe didn't think $p00 could handle it by himself."
    .asciz "He was right!  And you're next to go down!#rI'll beat you quick and take the top spot as the champion of Duel Academy!"
    .byte 0x00
    .asciz "Fine, I'll face you."
    .byte 0x00
    .asciz "Everyone...#k#>0_161Even Professor Sartyr!"
    .byte 0x00
    .asciz "It's unforgivable that you stole the Deck.#r#>0_071However, all of us wanted to see the power of the King of Games $C4Yugi Muto$C1.#r#>0_071And we witnessed it firsthand.  We'll forgive you."
    .byte 0x00
    .asciz "I can't believe you were able to use $C4Yugi Muto's$C1 Deck!  I mean, he's the King of Games!"
    .asciz "That was incredible, Dimitri!"
    .asciz "Sniff, you mastered all my lessons."
    .asciz "...But I lost.#k#>0_161How did you beat me?"
    .asciz "Simple!#k#>0_011We have something you don't!"
    .byte 0x00
    .asciz "What's that?"
    .byte 0x00
    .asciz "The ability to believe in our cards.#r#>0_011That Deck is sweet.  We all know that.#k#>0_011But you didn't create it.#k#>0_011How can you win a duel if don't have any connection with your Deck?#r#>0_011The only one who can truly use that Deck is $C4Yugi$C1."
    .asciz "...I understand, Jaden.#r#>0_161Sorry, $p00.  I promise to return the Deck.#r#>0_161And I'll also give you this.#n#>0_161"
    .asciz "#n#>0_001"
    .asciz "To commemorate the duel.  Take it."
    .byte 0x00
    .asciz "I heard the entire story.#k#>0_081As a reward, I'll let you skip the next practical exam!#k#>0_081I'm so kind!#r#>0_081Bye bye, $p00!#n#>0_081"
    .byte 0x00
    .asciz "What...No way...#k#>0_161I can't even with the King of Games' Deck...#r#>0_161I have no talent!"
    .asciz "You're wrong."
    .asciz "!?"
    .byte 0x00
    .asciz "$p08 asked me to look into you.#r#>0_071He didn't think $p00 could handle it by himself.#r#>0_072I thought about stopping the duel, but it was too entertaining.#r#>0_071And it seems like I wasn't the only one watching."
    .byte 0x00
    .asciz "That was an awesome duel!"
    .asciz "You were amazing, Dimitri!"
    .byte 0x00
    .asciz "Ha ha ha...#k#>0_161Awesome!  I am the greatest!#r#>0_161Ha ha ha ha ha ha!#k#>0_161No one can beat me now!#r#>0_161Not Crowler, not even Zane!  No one!"
    .byte 0x00
    .asciz "Oh, you think so."
    .asciz "!?"
    .byte 0x00
    .asciz "$p08 asked me to look into you.#r#>0_071He didn't think $p00 could handle it by himself."
    .byte 0x00
    .asciz "He was right!  And you're next to go down!#r#>0_161I'll beat you quick and take the top spot as the champion of Duel Academy!"
    .asciz "I go first!  I draw!#r#>0_161Tsk, not a very good hand... I end my turn!"
    .byte 0x00
    .asciz "Is that all?#r#>0_071I activate my Spell Card \"Power Bond!\"#r#>0_071I fuse my three \"Cyber Dragons\" together!#r#>0_073To form... \"Cyber End Dragon!\""
    .byte 0x00
    .asciz "You already have a monster with 8000 ATK?#k#>0_162B-But \"Power Bond\" is a dangerous card to use.#r#>0_161All I have to do is survive this turn, and I win!"
    .byte 0x00
    .asciz "You won't last a second, much less the turn.#r#>0_073\"Cyber End Dragon\" attacks you directly!#r#>0_071Super Strident Blaze!"
    .asciz "Ahhhhhhhh!"
    .byte 0x00
    .asciz "You handled yourself pretty well, Dimitri!"
    .byte 0x00
    .asciz "I'm glad I saw this battle.#n#>0_111I learned a lot."
    .byte 0x00
    .asciz "Everyone...#k#>0_161Even Professor Sartyr!"
    .byte 0x00
    .asciz "It's unforgivable that you stole the Deck.#r#>0_011However, all of us wanted to see the power of the King of Games $C4Yugi Muto$C1.#r#>0_011And we witnessed it firsthand.  We'll forgive you."
    .byte 0x00
    .asciz "I can't believe you were able to use $C4Yugi Muto's$C1 Deck!  I mean, he's the King of Games!"
    .asciz "That was incredible, Dimitri!"
    .asciz "Sniff, you mastered all my lessons."
    .asciz "...But I lost.#k#>0_161How did you beat me?"
    .asciz "You can't form a bond with your cards unless you spend the time to construct your own personal Deck.#r#>0_071That's what separates victory from defeat.#r#>0_071If the real $C4Yugi Muto$C1 was using that Deck, I may have lost.  Maybe."
    .asciz "...I understand, Zane.#r#>0_161Sorry, $p00.  I promise to return the Deck.#n#>0_161"
    .asciz "Erghhh, heavy!#kPhew, I'm so tired.#r#>0_322Hi, good morning.#n$p00.#r#>0_321Oh, this?#k#>0_323The truck broke down while I was shipping the new card packs.#r#>0_321So I have to carry it by hand.  Sigh..."
    .byte 0x00
    .asciz "(What will you do?)"
    .asciz "That's kind of you, but you'll be late for class.#kDon't you have a test today?"
    .asciz "(Oh yeah...)"
    .byte 0x00
    .asciz "$p00...#k#>0_322Thank you."
    .byte 0x00
    .asciz "Oh, it's you, $p00!#r#>0_322Thanks for the hand earlier.#kI almost threw my back out.#r#>0_321Come over here.#r#>0_322Hee hee hee...#kI have something special for you!"
    .asciz "#>0_321I saved this for you.#k#>0_322Consider it a little gift for the help."
    .byte 0x00
    .asciz "This is a special pack that contains cards you've never seen before, $p00.#r#>0_322Don't tell anyone, okay?#nYou scratch my back and I scratch yours!"
    .asciz "Ha ha ha.#kDon't worry about me.#r#>0_321Good luck on your test!"
    .byte 0x00
    .asciz "(I'll follow him.)"
    .byte 0x00
    .asciz "You're just here to close the window?#kLike we're going to believe that!"
    .byte 0x00
    .asciz "Do I look stupid?"
    .asciz "Let's take him to the teachers' lounge!"
    .asciz "Yeah!  He'll be expelled for sure!"
    .byte 0x00
    .asciz "...Let him go.#k$p00, if you want to kill time, do it somewhere else.#rThe exit is that way."
    .byte 0x00
    .asciz "???#kAre you sure, Zane?"
    .byte 0x00
    .asciz "............"
    .byte 0x00
    .asciz "This is Zane's Deck!#k#>0_171You're a spy from a rival dueling school!#r#>0_171You're in big trouble now!  Spill the beans!#n#>0_171"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "I see.#kIf that's how you feel, then I have an idea of my own.#rDuel me!#n$p00!#r$p01 told me something interesting.#kHe said that no one can lie in a duel.#r#>0_192So I'll learn what's really going on!#r#>0_191We're starting whether you like it or not!#nDuel!"
    .byte 0x00
    .asciz "Let's take him to the teachers' lounge!"
    .asciz "Yeah!  He'll be expelled for sure!"
    .byte 0x00
    .asciz "???#k#>0_361Are you sure, Zane?"
    .asciz "............#n#>0_071"
    .asciz "Cough cough!#k#>0_191$p01, you liar!#rI don't know how you feel at all!"
    .asciz "But $p00 now knows the tough times you've been having, $p19."
    .byte 0x00
    .asciz "$p01!?"
    .byte 0x00
    .asciz "You're up,#nZane!"
    .asciz "Hmm..."
    .byte 0x00
    .asciz "Cough cough!#k#>0_191$p01, you liar!#rI don't know how you feel at all!"
    .asciz "Cough cough!#k#>0_191$p01, you liar!#r#>0_191I don't know how you feel at all!"
    .byte 0x00
    .asciz "But $p00 now knows the tough times you've been having, $p19."
    .byte 0x00
    .asciz "Jaden?"
    .byte 0x00
    .asciz "You're up,#n#>0_011Zane!"
    .byte 0x00
    .asciz "Hmm..."
    .byte 0x00
    .asciz "$p07!"
    .asciz "I'm sorry.#k#>0_191I was the one who snuck into your dorm this afternoon.#r#>0_191$p00 was only trying to stop me."
    .byte 0x00
    .asciz "I know."
    .asciz "$p07, ever since you left to enter Duel Academy, I missed you sooooo much and really wanted to see you.#r#>0_191So I came all the way here!"
    .asciz "Whoa!"
    .asciz "I lost in a duel against $p00, but my love for you won't lose to anyone, $p07!#r#>0_191Please say that you love me back!"
    .byte 0x00
    .asciz "Ah!"
    .asciz "Even Zane's nervous when it comes to love!#r#>0_011This is intense!  As intense as a duel!"
    .byte 0x00
    .asciz "This is not a duel!"
    .asciz "Blair!#k#>0_071I understand how you feel, but there's only one love in my life: dueling."
    .byte 0x00
    .asciz "$p07..."
    .asciz "Blair, go home."
    .asciz "............"
    .byte 0x00
    .asciz "She doesn't have to leave.#r#>0_011She can stay in Obelisk Blue.  There's a girls' dorm there."
    .byte 0x00
    .asciz "No.  Blair is still in elementary school."
    .asciz "Whaaaaaaat?"
    .asciz "Tee hee..."
    .byte 0x00
    .asciz "What!#k#>0_011I was struggling against a kid ten years younger than me?"
    .asciz "Sorry to trick you!#k#>0_191But that's game!"
    .byte 0x00
    .asciz "Received \"Undying Love\" Deck!#n#>0_001"
    .byte 0x00
    .asciz "#>0_193...I'll get you someday!#n#>0_191"
    .byte 0x00
    .asciz "Cough cough!#k#>0_191$p01, you liar!#r#>0_191I don't know how you feel at all!"
    .byte 0x00
    .asciz "But $p00 now knows the tough times you've been having, $p19."
    .byte 0x00
    .asciz "Jaden?"
    .byte 0x00
    .asciz "You're up,#n#>0_011Zane!"
    .byte 0x00
    .asciz "Hmm..."
    .byte 0x00
    .asciz "$p07!"
    .asciz "I'm sorry.#k#>0_191I was the one who snuck into your dorm this afternoon.#r#>0_191$p00 was only trying to stop me."
    .byte 0x00
    .asciz "I know."
    .asciz "$p07, ever since you left to enter Duel Academy, I missed you sooooo much and really wanted to see you.#r#>0_191So I came all the way here!"
    .asciz "Whoa!"
    .asciz "I lost in a duel against $p00, but my love for you won't lose to anyone, $p07!#r#>0_191Please say that you love me back!"
    .byte 0x00
    .asciz "Ah!"
    .asciz "Even Zane's nervous when it comes to love!#r#>0_011This is intense!  As intense as a duel!"
    .byte 0x00
    .asciz "This is not a duel!"
    .asciz "Blair!#k#>0_071I understand how you feel, but there's only one love in my life: dueling."
    .byte 0x00
    .asciz "$p07..."
    .asciz "Blair, go home."
    .asciz "............"
    .byte 0x00
    .asciz "She doesn't have to leave.#r#>0_011She can stay in Obelisk Blue.  There's a girls' dorm there."
    .byte 0x00
    .asciz "No.  Blair is still in elementary school."
    .asciz "Whaaaaaaat?"
    .asciz "Tee hee..."
    .byte 0x00
    .asciz "What!#k#>0_011I was struggling against a kid ten years younger than me?"
    .asciz "Sorry to trick you!#k#>0_191But that's game!#n#>0_191"
    .asciz "$p00, you have to listen to me!#kTrouble!  Big big trouble!#rDo you remember $p17 in $y2?#rHe's been missing since yesterday.#rEven the professors are looking for him, but he's nowhere to be found.#kI'm so worried...#rCome to think of it, he's been muttering the past few days about having trouble dueling.#k$p00, do you know where he could be?"
    .byte 0x00
    .asciz "#>0_173Who there is?#r#>0_171It be you, $p00.  No see long time.#r#>0_173Where I be all this time?#r#>0_172Me tell you.#k#>0_171But be long story.#r#>0_171Me lose to you.  Me depressed.  Me wish for power to draw cards good.#rMe look at waves and realize.#r#>0_171Waves like duel and draw.#kSource power of draw in nature!#rMe become one with nature.  Me come to mountains.#r#>0_172Got ultimate power of draw!#r#>0_171Now good time.#nMe have copy of Deck.#rWe both use same Deck.  We see who draw better.#r$p00, we duel.  Me test if me skills improve."
    .asciz "Me not good yet.#kMe no know power of duel."
    .asciz "Don't you get it?#kYour training's not the problem."
    .asciz "!!#kWho you be?#nWhy you there?"
    .asciz "That was one sweet duel.#r#>0_012Sorry I followed you, $p00.#kBut you were acting kinda weird, so I wanted to know what's up."
    .asciz "Me no notice you at all.#r#>0_171But why you say me training fine?"
    .byte 0x00
    .asciz "#>0_011You were saying something about nature and drawing...  I have no clue what you're talking about.#r#>0_015What I do know is that you were excited when you drew a card.#nWeren't you?"
    .asciz "...!?"
    .asciz "You like to duel because you like to draw, right?#r#>0_012So as long as you're having fun, that's all that matters.#kYou were so focused on winning that you forgot to have fun.#r#>0_011That's why you lost."
    .asciz "You say nonsense!#k#>0_171Draw more important than that!"
    .byte 0x00
    .asciz "Exactly!#k#>0_011Think back to this duel.#rYou drew the right card when you were having fun, but you drew the wrong one when you stopped."
    .asciz "............"
    .byte 0x00
    .asciz "Let's go back to the dorms."
    .asciz "Me no can't.#kMe training not done."
    .asciz "...$p17."
    .byte 0x00
    .asciz "$P32!?"
    .byte 0x00
    .asciz "$p17, haven't you had enough?#k#>0_322Let's all go back to the school together."
    .asciz "...Sniff!#kWhaa!#rMe actually sad in mountains alone!  Me actually want go home!"
    .byte 0x00
    .asciz "$p17..."
    .asciz "Well, that's settled.#k#>0_012Let's go."
    .asciz "And I don't know why I was talking so weird, $p00.  I must have contracted mountain fever.#r#>0_172As a thank you, please take this."
    .byte 0x00
    .asciz "You see now!#nMe power of draw!#r#>0_171Me training complete!"
    .asciz "Don't you get it?#kYour training's not the problem."
    .asciz "!!#kWho you be?#nWhy you there?"
    .asciz "That was one sweet duel.#r#>0_012Sorry I followed you, $p00.#kBut you were acting kinda weird, so I wanted to know what's up."
    .asciz "Me no notice you at all.#r#>0_171But why you say me training fine?"
    .byte 0x00
    .asciz "You were saying something about nature and drawing...  I have no clue what you're talking about.#r#>0_015What I do know is that you were excited when you drew a card.#nWeren't you?"
    .byte 0x00
    .asciz "...!?"
    .asciz "You like to duel because you like to draw, right?#r#>0_012So as long as you're having fun, that's all that matters.#kYou were so focused on winning that you forgot to have fun."
    .byte 0x00
    .asciz "You say nonsense!#kDraw more important than that!"
    .asciz "Exactly!#k#>0_011Think back to this duel.#rYou drew the right card when you were having fun, but you drew the wrong one when you stopped."
    .asciz "............"
    .byte 0x00
    .asciz "$p17..."
    .asciz "$P32!?"
    .byte 0x00
    .asciz "$p17, haven't you had enough?#k#>0_322Let's all go back to the school together."
    .asciz "...Sniff!#kWhaa!#rMe actually sad in mountains alone!  Me actually want go home!"
    .byte 0x00
    .asciz "#>0_323$p17..."
    .byte 0x00
    .asciz "Well, that's settled.#k#>0_011Let's go."
    .asciz "POUND POUND POUND!"
    .byte 0x00
    .asciz "Pant pant...#kI-It's horrible, $p00!#nHelp me!#rIt's J-J-\"$C2Jinzo$C1!\""
    .asciz "(!?)"
    .byte 0x00
    .asciz "We couldn't wait, so we started the seance without you.#rWe called forth \"$C2Jinzo$C1,\" and he asked us for an offering.  So we agreed, thinking nothing of it. "
    .byte 0x00
    .asciz "(!?!?)"
    .byte 0x00
    .asciz "We thought he wanted us to offer a card, but I was wrong!#rAll of a sudden, my shadow disappeared.  How can my shadow disappear?!?#rI got scared and ran all the way here!"
    .byte 0x00
    .asciz "...It is impossible to escape..."
    .byte 0x00
    .asciz "Eek!#nH-He's here!"
    .byte 0x00
    .asciz "I will overtake your body and resurrect back to this world!#rHmm!#kYou there.#kYes, you!#rYou intrigue me.#kI sense waves of scintillating energy emanating from your body.#rYou will make the perfect offering for my resurrection!#rHow's this.#nIf you defeat me in a duel, I will give you four-eyes' shadow back.#rBut if you lose, you will offer yourself to me, and I will be summoned to Earth!#rIf it ends in a draw... it still counts as my win!#rWhat do you say?#nI believe it's more than fair."
    .byte 0x00
    .asciz "Will you duel?"
    .byte 0x00
    .asciz "Ha ha ha, that's the spirit!#kFour-eyes!#rYou will obey my commands and duel as I tell you!"
    .asciz "Y-Yes sir!#nYes, Master \"$C2Jinzo$C1!\"#r$p00!#nS-Sorry about this!"
    .byte 0x00
    .asciz "Your actions betray your words.  If you don't want to duel, why did you take out your Deck?#rYou will compete.#kFour-eyes!#rYou will obey my commands and duel as I tell you!"
    .asciz "Y-Yes sir!#nYes, Master \"$C2Jinzo$C1!\"#r$p00!#nS-Sorry about this!"
    .byte 0x00
    .asciz "What!?#n#>1_1503#rNoooo!#n#>1_1503#rAhhhhh!#n#>1_6004"
    .asciz "(There's something at $p18's shadow...)"
    .asciz "$p00!  Are you okay?"
    .byte 0x00
    .asciz "#>0_182Thank you, $p00!#r#>0_181Because of you, my shadow is back to normal!#kSee, look!"
    .byte 0x00
    .asciz "#>0_183...So you're leaving the Seance Crew.#r#>0_181I can't blame you.  It's all my fault.#rThe chaos, the mayhem, the shadow stealing...#rI don't think you'll ever understand, but...#r\"$C2Jinzo$C1\" means everything to me.#rHow can he not?#r#>0_182After all, I am the number one-ranked \"$C2Seance Duelist$C1\" in all of Duel Academy!#r\"$C2Jinzo$C1,\"#nhip hip hooray!#r\"$C2Jinzo$C1,\"#nnumber one!"
    .asciz "...So you're leaving the Seance Crew.#r#>0_181I can't blame you.  It's all my fault.#r#>0_181The chaos, the mayhem, the shadow stealing...#r#>0_181#n#>0_181I don't think you'll ever understand, but... \"$C2Jinzo$C1\" means everything to me.#r#>0_181How can he not?#k#>0_182After all, I am the number one-ranked \"$C2Seance Duelist$C1\" in all of Duel Academy!#r#>0_181\"$C2Jinzo$C1,\" hip hip hooray!#r#>0_181\"$C2Jinzo$C1,\" number one!"
    .asciz "Mwa ha ha ha ha!#kToo bad, kid!  I win!#rNow $p00, I will send you to the Shadow Realm to complete my resurrection!"
    .asciz "$C2Cock-a-doodle-doo!"
    .asciz "$C1 What!  Oh no!#n#>1_1503#r#>0_221The duel took so long that nighttime is ending!#r#>0_221You won't hear the last of me...#kI will resurrect...#kYou can't stop me!!!"
    .asciz "$p00!  Are you okay?"
    .byte 0x00
    .asciz "#>0_182Thank you, $p00!#r#>0_181Because of you, my shadow is back to normal!#kSee, look!"
    .byte 0x00
    .asciz "#>0_183...So you're leaving the Seance Crew.#r#>0_181I can't blame you.  It's all my fault.#rThe chaos, the mayhem, the shadow stealing...#rI don't think you'll ever understand, but...#r\"$C2Jinzo$C1\" means everything to me.#rHow can he not?#r#>0_182After all, I am the number one-ranked \"$C2Seance Duelist$C1\" in all of Duel Academy!#r\"$C2Jinzo$C1,\"#nhip hip hooray!#r\"$C2Jinzo$C1,\"#nnumber one!"
    .asciz "How can the $y2 students lose to a dropout like $p00!#rI'm so angry!  Furious!#rThat's why I phoned that man.#k#>0_081He should be here soon."
    .asciz "#>0_082OH!#rSo you're the one they call the \"Shadow Duelist.\""
    .asciz "My opponents call me many things.#rMost of which, however, are hard to discern through their shrieks of sheer terror.#r#>0_253But enough chit-chat, goldilocks, what's the job? "
    .byte 0x00
    .asciz "#>0_081I want you to frighten someone so intensely that he leaves this Academy#k#>0_082and never comes back.#r#>0_081Up to the challenge?"
    .asciz "#>0_251Of course.#nI never turn my back on a challenge."
    .asciz "Oh?"
    .asciz "My my..."
    .byte 0x00
    .asciz "You ARE good."
    .asciz "I'm better than good.#rAnd I'll prove it.  Not just by scaring this someone.  But by banishing him to the Shadow Realm!"
    .asciz "#>0_084Well alright.#k#>0_082If you insist!"
    .asciz "Gwaaaaaa!#n#>1_3003#rImpossible!#nHow could I lose to a kid!#r#>0_251Grr, I'll let you go for today.#r#>0_252But you will never have a moment of peace!  I never turn my back on a challenge!#rNever turn my back...#k#>0_253But the ocean is behind me!#rAhhhhh!#n#>1_4002"
    .asciz "(?  He dropped something...)"
    .byte 0x00
    .asciz "Hey, it's $p00!"
    .asciz "Where have you been?#nWe've been looking all over for you.#r...Huh?#nA shadow version of $s23?#k#>0_013What are you talking about.#rIt's the same ol' $s23.#r#>0_011Let's get you home - I'll help you chill out.#nC'mon!"
    .asciz "Ha ha ha!#n$p00 must be beaten and paralyzed with fear by now!"
    .byte 0x00
    .asciz "Ha ha ha...huh?#k#>0_081No one's here!#r#>0_083That guy failed!#kI knew I shouldn't have trusted him... Huh?#r\"Bill for $P08\"#r#>0_081Since he's not around, I'll pretend I never received this.#kIt's not like he succeeded."
    .asciz "This place is spooky.#n#>0_031The sooner we leave, the better."
    .byte 0x00
    .asciz "$p00, you don't have any homework to do, right?#kCome with us!#n#>0_012Let's go!"
    .byte 0x00
    .asciz "Aww man, wait up!"
    .asciz "Not cool!"
    .asciz "........................"
    .byte 0x00
    .asciz "Ha ha ha!#k#>0_081Laugh it up for now.#r#>0_081Because you're in for a horrible treat!#r#>0_082Ha ha ha ha!#n#>0_081"
    .byte 0x00
    .asciz "Mwa ha ha ha ha!#kIt's obvious that I won, kid!#rAnd now, you will be punished!#r#>0_251Ahem, ahem.#kThis is $p25, I repeat $p25.#r#>0_251Mission accomplished.#nOver.#r#>0_252Ha ha.#nFarewell...forever!"
    .byte 0x00
    .asciz "Hey, it's $p00!"
    .asciz "Where have you been?#nWe've been looking all over for you.#r...Huh?#nA shadow version of $s23?#k#>0_013What are you talking about.#rIt's the same ol' $s23.#r#>0_011Let's get you home - I'll help you chill out.#nC'mon!"
    .asciz "You over there!"
    .asciz "Oh no!  It's $p08!"
    .byte 0x00
    .asciz "What are you doing out past curfew?#rI don't think I need to explain the numerous violations you're breaking.#r#>0_083As punishment...#kI'll decrease your ranks!"
    .asciz "You can't do that!"
    .byte 0x00
    .asciz "I can do anything!#rI think the rank \"$l13\" suits you perfectly!#rDone and done!"
    .byte 0x00
    .asciz "No way..."
    .asciz "...Still, this wasn't worth what I had to pay that duelist.  It was three months' worth of paychecks!"
    .asciz "C'mon, Syrus!#n#>0_011Don't make us leave you behind!"
    .asciz "Aww man, wait up!"
    .asciz "Ha ha ha ha...#n#>0_251Wake up, sleepy eyes.#r#>0_251I am the Shadow Duelist, but you can call me your worst nightmare!#r#>0_251Furthermore...#k#>0_251Let me welcome you to the Shadow Realm, $p00!#r#>0_251You may think you're next to the ocean, but you're actually next to the ocean of shadows!#r#>0_251You've set foot into the dark abyss of oblivion!#r#>0_251Mwa ha ha.  What's wrong, $p00?  I see you trembling.#n#>0_251Aww, miss your nice and warm bed?#r#>0_251Fine.  If you can defeat me in a duel, I'll lead you back to your own world.#r#>0_251But if you lose... you will be punished like you've never been punished before!#r#>0_251Your end is near!"
    .byte 0x00
    .asciz "Gwaaaaaa!#k#>0_251Impossible!#n#>0_251How could I lose to a kid!#r#>0_251Grr, I'll let you go for today.#r#>0_251But you will never have a moment of peace!  I never turn my back on a challenge!#r#>0_251Never turn my back... but the ocean is behind me!#k#>0_251Ahhhhh!"
    .asciz "There's something on the ground where the Shadow Duelist used to be.#k#>0_001Will you pick it up?#n#>0_001"
    .byte 0x00
    .asciz "#n#>0_001"
    .asciz "Hey, it's $p00!"
    .asciz "Where have you been?#n#>0_011We've been looking all over for you.#r#>0_011...Huh?  A sea of shadows?#k#>0_011What are you talking about.#r#>0_011It's the same ol' ocean.#r#>0_011Look, we better get home before we get in trouble.  Let's go!"
    .asciz "Ha ha ha!  $p00 must be beaten and paralyzed with fear by now!"
    .byte 0x00
    .asciz "Ha ha ha...huh?#k#>0_081No one's here!#r#>0_083That guy failed!  I knew I shouldn't have trusted him... Huh?#r#>0_081\"Bill for Dr. Vellian Crowler\"#r#>0_081Since he's not around, I'll pretend I never received this.#r#>0_081It's not like he succeeded."
    .byte 0x00
    .asciz "Mwa ha ha ha ha!#k#>0_251It's obvious that I won, kid!#r#>0_251And now, you will be punished!#r#>0_251Ahem, ahem.#k#>0_251This is Shadow Duelist, I repeat Shadow Duelist.#r#>0_251Mission accomplished.#r#>0_252Farewell...forever!"
    .byte 0x00
    .asciz "Hey, it's $p00!"
    .asciz "Where have you been?#n#>0_011We've been looking all over for you.#r#>0_011...Huh?  A sea of shadows?#k#>0_011What are you talking about.#r#>0_011It's the same ol' ocean.#r#>0_011Look, we better get home before we get in trouble.  Let's go!"
    .asciz "#>0_001You over there!"
    .byte 0x00
    .asciz "Oh no!  It's Dr. Crowler!"
    .asciz "What are you doing out past curfew?#kI don't think I need to explain the numerous violations you're breaking.#r#>0_083As punishment... I'll decrease your ranks!"
    .byte 0x00
    .asciz "You can't do that!"
    .byte 0x00
    .asciz "I can do anything!#k#>0_081I think the rank \"Dropout Boy\" suits you perfectly!!#r#>0_081Done and done!"
    .byte 0x00
    .asciz "No way..."
    .asciz "...Still, this wasn't worth what I had to pay that duelist.#kIt was three months' worth of paychecks!#n#>0_081"
    .byte 0x00
    .asciz "$p00!!"
    .byte 0x00
    .asciz "#>0_044This Deck wasn't at 100% of its potential.#rI only finished making it yesterday.  I never had a chance to test it out.#rI haven't analyzed the strategies needed to optimize my skills yet.#r#>0_041Therefore, I would like to duel you and test the capabilities of my Deck.#rOf course, there will be something in it for you.#kWill you accept?"
    .asciz "What will you do?"
    .asciz "Accept"
    .byte 0x00
    .asciz "Decline"
    .asciz "Thank you!#k#>0_041I knew I could count on you."
    .asciz "Heh, you need to calm down a bit.#rI know you're excited, but I don't want you to burst a vessel."
    .asciz "Let's start the test before you pass out!"
    .asciz "Received \"Mispolymerization!\"#n#>0_001"
    .byte 0x00
    .asciz "Get ready for my new Deck, Jaden!#n#>0_041"
    .byte 0x00
    .asciz "I hate that $P01!#kThat $y0 should know his place!"
    .byte 0x00
    .asciz "Looks like you lost to $p01 again.#nDid you?  Huh, did you?  DID YOU?"
    .asciz "Be quiet!#rYou've never defeated $p01 either!#kHave you?  Huh, have you?  HAVE YOU?"
    .asciz "I dare you say that again!"
    .byte 0x00
    .asciz "Look, no matter what, we're not good enough to beat him."
    .byte 0x00
    .asciz "If only $p06 was here..."
    .byte 0x00
    .asciz "Silence!#kI forbid you to talk about that loser!  He abandoned us!"
    .byte 0x00
    .asciz "But then we'll never stop $p01."
    .asciz "!!#kHey, what are you looking at!#nWe're not putting on a show!"
    .asciz "Wait, Topher.#k$p00 beat $p06 couple times before."
    .byte 0x00
    .asciz "You're a genius!#k$p00 can beat $p01 for us!"
    .byte 0x00
    .asciz "Hee hee hee.#rHi, $p00.  You great, awesome spectacular $p00!#kHow are you feeling today?  Can I get you a soda?  Or some snacks?"
    .asciz "Go beat $p01 for us!"
    .byte 0x00
    .asciz "Conklin!  Shh!  That's no way to ask!#kI mean, uh, we're not asking you to defeat him for free.#r#>0_232We'll give you a rare card if you do."
    .asciz "You accept... right?"
    .byte 0x00
    .asciz "............"
    .byte 0x00
    .asciz "#>0_242Thanks dude!#kSince you didn't say no, it means you agree to do it!"
    .byte 0x00
    .asciz "#>0_232Yes!#kNice!#kSuperb!#kYou're the champ!#kThe genius!  "
    .asciz "#>0_241Let's send $p01 mail!"
    .byte 0x00
    .asciz "What is it, $p00?#k#>0_011Why did you mail me?"
    .byte 0x00
    .asciz "It's not $p00!"
    .byte 0x00
    .asciz "Oh, you guys again.#rSure, I'll give you more tips.#r\"$c5031\" is a good card to use,#kbut if you don't improve the other cards in your Deck-"
    .byte 0x00
    .asciz "Silence!  This isn't about us!#r#>0_231Have we got a surprise for you.#k#>0_231This person's much higher rank than you!#r#>0_232If you're Jaden, this guy's Super Jaden!"
    .byte 0x00
    .asciz "That sounds cool!  Yeah, Super Jaden!#k$p01, take him down!"
    .asciz "Huh.#kI don't get it, but sounds like fun!#r#>0_012Let's duel!#nSuper Jaden!"
    .byte 0x00
    .asciz "Oh, I lost?#r#>0_011I guess you ARE Super Jaden.#nThat's game!"
    .byte 0x00
    .asciz "Yeah!  How does defeat taste?#kGo home to mommy!"
    .byte 0x00
    .asciz "That's right!#kStop crying!"
    .asciz "...But I'm not crying."
    .byte 0x00
    .asciz "Thank you,#nSuper Jaden!#rNow we can sleep soundly tonight."
    .asciz "Here's our gift!#kTake it!"
    .byte 0x00
    .asciz "Super Jaden!  Congratulations!"
    .byte 0x00
    .asciz "Super Jaden is the greatest duelist in the world!"
    .asciz "Super Jaden is the greatest duelist in the world!#n#>0_241"
    .byte 0x00
    .asciz "Sweet!#kSorry, Super Jaden!#rThat's game!"
    .asciz "Dude, what was that?#kAfter we hyped you up!"
    .byte 0x00
    .asciz "Yeah, how pathetic."
    .asciz "I'm depressed."
    .byte 0x00
    .asciz "Now I really feel like a loser."
    .asciz "You can go home.#nJust... go home."
    .byte 0x00
    .asciz "Sigh...#nIsn't there anyone good around?"
    .byte 0x00
    .asciz "Yeah, really."
    .asciz "#>0_011$p00...#nYou gotta choose your friends more carefully."
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Yo, $p00.#r#>0_031What's wrong?#nYou've been hibernating in your room for days."
    .asciz "Heh, lishus.#nYou look a lot better.#rIt was totally worth it to come here.#r#>0_031I bet this will cheer you up even more.#r$p01 gave me the same card awhile back to get me outta my funk."
    .byte 0x00
    .asciz "See ya, $p00!#kWe'll duel in school tomorrow!"
    .asciz "See ya, $p00!#kWe'll duel in school tomorrow!"
    .asciz "Heh, lishus.#nYou look a lot better.#rIt was totally worth it to come here.#r#>0_031I bet this will cheer you up even more.#r$p02 gave me the same card awhile back to get me outta my funk."
    .byte 0x00
    .asciz "See ya, $p00!#kWe'll duel in school tomorrow!"
    .asciz "See ya, $p00!#kWe'll duel in school tomorrow!#n#>0_031"
    .byte 0x00
    .asciz "Watching you duel in the school festivities brought back memories.#r#>0_212Long time ago, I also wanted to be the $l01.#r#>0_213However, I lost against the world's best and gave up on my dream.#rNow I'm a journalist, but not much of one.#kI'll write any gossip as long as I get a paycheck in the end.#r#>0_211You may not know this, but I snuck into this school because I was about to break a case wide!#kI would give you the inside scoop, but a journalist never reveals his sources!"
    .byte 0x00
    .asciz "Good luck, $p00.#k#>0_211I know you, among all others, can become \"$l01!\"#r#>0_211And when you do, I'll come interview you!"
    .asciz "Good luck, $p00.#n#>0_211I know you, among all others, can become \"King of Games!\"#r#>0_211And when you do, I'll come interview you!"
    .byte 0x00
    .asciz "Hey, it's $p00!"
    .asciz "You're heading back to the dorm, right?#r#>0_012Then let's go together!"
    .asciz "(What should I do...)"
    .asciz "Alright.#rWhatever floats your boat.#nSee ya!"
    .asciz "Sweet!#kLet's vamoose!"
    .byte 0x00
    .asciz "Huh?#n#>0_011We're already here.  That was mysteriously fast.#r#>0_012See ya, $p00.#kCatch ya later!"
    .byte 0x00
    .asciz "Sweet, I win!"
    .asciz "I won the coin toss for the tenth time!#k#>0_015Too bad, but you're carrying our bags again."
    .byte 0x00
    .asciz "Look!#nIt's already really late.#r#>0_012See ya, $p00.#kI had a great time!"
    .asciz "Before I forget, I'll give you this.#kLast time I bought a card pack, I got doubles."
    .byte 0x00
    .asciz "If you don't take it, I'll just put in my binder.  I rather have you use it.#r#>0_011...Whoa!#k#>0_014Gotta hurry or we'll miss dinner!"
    .asciz "Wait up, $p00!"
    .byte 0x00
    .asciz "Pant pant...#r#>0_021$p01 and $p03 both have detention.  Again.#kI don't like going home alone.#r#>0_021Want to go together?"
    .byte 0x00
    .asciz "(What should I do...)"
    .asciz "Oh, alright then.#rIt's not like I was forcing you.#kBye bye."
    .asciz "Aww man...#n#>0_001"
    .asciz "Thanks, $p00.#r#>0_021Jaden, Chumley and me usually go home together, so it felt weird heading back alone.#r#>0_021Let's go!"
    .byte 0x00
    .asciz "And we're here!#r#>0_022Thanks, $p00.#kBye!"
    .asciz "Wow!#kLook at that sunset!  It's so pretty!#r#>0_021......Umm, $p00?#rYou know that my brother is $P07 in $y2, right?#r#>0_022He's the top duelist in the school.  I want to be like him, but...#r#>0_024Compared to him, I should live in the basement of $y0.#rI bet Zane's embarrassed that his little brother is such a chump.#rI just have no talent."
    .byte 0x00
    .asciz "Phew, we're finally here."
    .asciz "Aww, it's pitch dark out!  The duel took forever.#r#>0_022...But it cheered me up, so I'm not complaining.#rI promise to believe in myself!#r#>0_021Oh yeah, I'll give you this card.#rI got doubles when I bought a pack yesterday."
    .byte 0x00
    .asciz "See ya, $p00.#kBye bye!"
    .asciz "Whoa!#kIt's you, $p00."
    .byte 0x00
    .asciz "Today was bogus.#kProfessor $p11 cornered me and talked my ear off about dueling this and dueling that.#r#>0_031$p00, why are you here?#r...Were you waiting for me?"
    .byte 0x00
    .asciz "(Umm...)"
    .byte 0x00
    .asciz "Heh.#k#>0_034Of course you weren't.#rCatch you later, $p00."
    .asciz "Thanks, $p00!  That's the nicest thing anyone said to me all day!#r#>0_032Let's go home!"
    .byte 0x00
    .asciz "Thanks, $p00!#kIt was lishus hanging out with you.  We should do it more often."
    .asciz "Pant pant pant pant... Wait up... Pant...#n#>0_001$p00..."
    .asciz "S...Slow...down......"
    .asciz "Pant pant... We're finally here.#r#>0_031...So $p00.#kI decided that I won't give up.#rAnd I'll tell my dad that my dream's to become a duelist!#rHere, I'll give you this.#rI bought a pack a few days ago.  I don't need it for my Deck, but it could be lishus for you."
    .byte 0x00
    .asciz "Man, I'm starving.  I hope it's grilled cheese sandwich night!"
    .byte 0x00
    .asciz "Hello, $p00."
    .byte 0x00
    .asciz "I see you're about to go home.#r#>0_044???#rWhat's with the long face?"
    .byte 0x00
    .asciz "(............)"
    .byte 0x00
    .asciz "I see...#r#>0_041Well, if you need to talk, I'm here.#n#>0_041We are friends, after all.#r#>0_041I'm going ahead, $p00."
    .asciz "What?#kYou forgot your way home?#r#>0_044Unbelievable...#r#>0_041But you're fine now.#nI know the way.  I made the trip a million times.#rFollow me, $p00."
    .byte 0x00
    .asciz "You should know how to make it back from here.#k#>0_041Don't forget the path next time.#r#>0_042Good bye."
    .asciz "It's the ocean...#rTo speak poetic, no matter how many advancements we make in science,#kthe ocean still hides many mysteries within its depths.#rJust like the world of Duel Monsters,#kfor the cards and strategies are as wide open as the seas.#rSince arriving here, I've learned that I can't win all duels through calculations alone.#r#>0_043...But watch, $p00!#rMy equations are improving every day, and I will discover a unified dueling theory!#rThere is no problem that I cannot solve!#r#>0_041Heh, there's much to learn from nature.#r#>0_042Okay.  Let us duel!#n$p00!#r#>0_041This is a great location to duel."
    .asciz "Forgive me.#rSince I forced you to duel, I wasted your entire day.#r#>0_041Take this as a sign of forgiveness."
    .byte 0x00
    .asciz "Good bye, $p00.#kDon't forget the path next time."
    .asciz "$p00...!?"
    .asciz "I usually don't see you at school so late.#rDid you want to see me about something?"
    .asciz "(What should I say...)"
    .byte 0x00
    .asciz "Sorry...#kThanks for the invite, but I have to go somewhere.#r#>0_052Good bye, $p00."
    .byte 0x00
    .asciz "How dare you ask me that!#kIt's none of your business!#rHurry up and go home to your dorm!#r#>0_054Hey, there's no need to get depressed just because I yelled at you a little bit.#kOkay, it was more than a little bit, but still...#r#>0_051Here, stand up.#kI'll walk with you, so cheer up."
    .byte 0x00
    .asciz "This is as far as I can go with you.#r#>0_054You're not a kid anymore, so you can handle walking home on your own next time."
    .byte 0x00
    .asciz "Sigh, what a beautiful sunset."
    .byte 0x00
    .asciz "This is as far as I can go with you.#r#>0_054You know, you're not a kid anymore, so you can handle walking home on your own next time."
    .byte 0x00
    .asciz "I-It's nothing special.#kThere were several of these in the same pack, so I figured you could use one.#rDon't get any weird ideas!#r#>0_051Now I really have to get home.#r#>0_052Bye, $p00."
    .byte 0x00
    .asciz "?$p00!?"
    .asciz "Humph, you've got a goofy look on your face.  Like usual.#kWhat are you doing here?"
    .asciz "(What should I say...)"
    .byte 0x00
    .asciz "Humph, scared to go home on your own?#rWant me to call  your mommy?#r#>0_062Ha ha ha ha ha ha!"
    .byte 0x00
    .asciz "Go back to the dorms together?#k#>0_063Whatever!#rWhy do I have to go with you!#rEnough with your foolishness!"
    .byte 0x00
    .asciz "Hey, stop following me!#nYou're annoying me!#n#>1_2003"
    .byte 0x00
    .asciz "Hey!  Leave, $p00!#nEnough of this!  Go back to your own dorm!#r#>0_064I can't believe I had to hang out with you!  What if someone saw me?#rI get shivers just thinking about it!"
    .byte 0x00
    .asciz "Look, step off!  I don't want people thinking we're friends!#kStay at least ten feet away when we're walking!"
    .asciz "#>0_061Heh, you're lucky.  You have no problems in your life whatsoever.#r#>0_064Me, on the other hand...#r#>0_063My brothers hold high posts in business and government.#kI have to live up to those standards!#rEvery second, every day!#nToday, tomorrow and yesterday!#rI have to keep winning!  And winning!  AND WINNING!#r#>0_064No one can understand the weight on my shoulders!"
    .asciz "Hey, snap to it!#kGet walking!"
    .byte 0x00
    .asciz "End of the road, $p00!#rAbout time we're heading our separate ways."
    .asciz "Alright...#kSee ya, $p00."
    .asciz "Alright...#kSee ya, $p00."
    .asciz "$p00."
    .asciz "What business do you have here?#kClasses were over a long time ago.#rAre you waiting for someone?"
    .asciz "(What was I waiting for again...?)"
    .byte 0x00
    .asciz "Heh, poetic.#r#>0_071But if you stay here all night, you'll catch a cold.#rGo home."
    .asciz "Fine.#r#>0_071It's been awhile since I've spoken with another duelist.#rLet's go."
    .asciz "This is as far as I'm going.#r...There's no need to be so nervous.#r#>0_072You invited me, not the other way around.#rGoodbye, $p00."
    .byte 0x00
    .asciz "I have a younger brother.#r$P02 in $y0.#nYou've met him before, haven't you?#rHe has little faith in himself, always trying to live up to my impossible standards.#rBut his dueling skills have improved greatly.#rCompared to his old self, he's an entirely new person.#r#>0_074If only he had more faith in himself...#r#>0_072...Why am I talking to you about this?#rIt doesn't concern you.#nPretend this conversation never happened.#r#>0_071What?#kYou want to duel me?#r#>0_072...What a coincidence.#nI was thinking the same thing."
    .asciz "This is as far as I'm going.#r...There's no need to be so nervous.#r#>0_072You invited me, not the other way around.#r#>0_071I'll give you this.#rI already have three copies.  I don't need another.#rEither I give it to you or it rots in my collection."
    .asciz "Goodbye, $p00.#nWe will meet again."
    .asciz "Goodbye, $p00.#nWe will meet again."
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Hello, $p00!#nOr should I say Merry Christmas!#r#>0_092How nice of you to visit your housemaster on such a glorious day!#rOr are you just here for your Christmas present?  I knew it!  Here's your present anyway!"
    .asciz "Ha ha ha.  Or should I say ho ho ho!#kIt brings a tear to my eye to see a smiling face during the holidays.  I can't help it!"
    .asciz "You've gone through a lot this year, but it's good to remember the good times.#r#>0_091Good memories lead to good duels!#n#>0_091"
    .asciz "Oh, how unexpected.#kYou never visit me, $p00.#r#>0_112What's the matter?"
    .asciz "I wanted to give you the comic book I wrote on duel theory...#rbut I already gave that away.#r#>0_112You'll have to settle for this."
    .byte 0x00
    .asciz "We all become busy near the end of the year.#r#>0_111So if there are still things you need to do before the year is done,#kyou should get started right away.#kMake sure you have everything accounted for with every person.#r#>0_112Sounds like a lot, but I promise you, this is for the best."
    .asciz "We all become busy near the end of the year.#r#>0_111So if there are still things you need to do before the year is done,#kyou should get started right away.#rMake sure you have everything accounted for with every person.#r#>0_112Sounds like a lot, but I promise you, this is for the best.#n#>0_111"
    .byte 0x00
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Happy Holidays!#k$p00!#r#>0_081It's time for a celebration!#r#>0_082And not to play favorites, but you bring a smile to my cheeks!#r#>0_081That's why you're my $y2 student!#rAnd you came to say hi!  How thoughtful!#r#>0_082Excellent!#nVery excellent!#r#>0_081As a reward, I'll give you a present!"
    .byte 0x00
    .asciz "Huh?#kYou don't look so happy.#r#>0_083Is there something wrong with my gift?#kYou ungrateful ingrate!"
    .byte 0x00
    .asciz "There's very little time remaining in the year.#r#>0_081The days between Christmas and New Year's fly by in the blink of an eye.#r#>0_082These are important days at Duel Academy.  Spend them wisely.#n#>0_081"
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Hey!#n#>0_011Here's to a sweet new year, $p00!#k#>0_011Twelve new months of dueling!#r#>0_011Enough with the formalities!#n#>0_011Let's get our game on!#k#>0_012It's our first duel of the new year!#n#>0_011"
    .byte 0x00
    .asciz "Sweet!#n#>0_011Nothing kicks off a year like a duel!#r#>0_011And it's only the first of many!#n#>0_011$p00!!#n#>0_011"
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Hey!#kHere's to a sweet new year, $p00!#n#>0_011Twelve new months of dueling!#r#>0_011Enough with the formalities!#nLet's get our game on!#r#>0_012It's our first duel of the new year!"
    .asciz "Sweet!#nNothing kicks off a year like a duel!#r#>0_015And it's the only the first of many, $p00!"
    .byte 0x00
    .asciz "Hi, $p00!  Happy New Year!#n#>0_031Make any resolutions?#r#>0_031#n#>0_034I resolve to... Yaaaawn!#k#>0_032Sorry, me, Jaden and Chumley checked out the first sunrise of the new year.  I'm sooo sleepy.#k#>0_031I haven't gone to bed yet.#k#>0_031So I'm really really really exhausted...#r#>0_031What?  You want to duel right now?#n#>0_034Aww man, c'mon $p00!"
    .byte 0x00
    .asciz "Yaaaaaaaaaaaaawn!#n#>0_031I'm off to bed, $p00.#r#>0_031I might even hibernate.#n#>0_031"
    .byte 0x00
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "......$p00?#k#>0_022Ah, there you are!#r#>0_024Listen.#n$p01 was asking to duel.#kIt's barely the new year, but there's no stopping him!#rI had to run away.  It's not like I have any chance of beating him anyway.#r#>0_022Besides, can't I just chill out on the first day of the new year?#r#>0_024Wait a sec, the fact that you're wearing a Duel Disk means... Aww, man."
    .byte 0x00
    .asciz "I made my resolution.#n#>0_041I resolve to become a great duelist!"
    .byte 0x00
    .asciz "Aww man.#kThe first day and I'm already dueling.#rI'm not gonna get a day of rest the whole year.#nSigh..."
    .byte 0x00
    .asciz "Happy New Year, $p00!#k#>0_051A new year, new opportunities, new adven-#r#>0_054Eeek!  What's wrong with you!#k#>0_053Get yourself together!#r#>0_051Put those on!  Now!#k#>0_051Look, I'll let you duel me, so shape up!#n#>0_051"
    .byte 0x00
    .asciz "Sheesh.#k#>0_051This is not how I wanted my year to start.#n#>0_051"
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Hey, $p00.#nHappy New Year!#kI hope it'll be lishus for ya!#r#>0_034Yaaawn...#k#>0_031I went to see the sunrise with $p01.  #rSince I was in the neighborhood, I wanted to check out how you were doing.#k#>0_034But now I'm totally tired.#r#>0_033What, you want to duel right now?#k#>0_034C'mon, $p00!"
    .byte 0x00
    .asciz "Ha ha ha...#k#>0_061This is my year!#n#>0_062Awesome, $p00!#r#>0_061Ha ha ha ha ha ha!#n#>0_061"
    .asciz "Yaaaaaaaaaaaaawn!#k#>0_031I'm off to bed, $p00.#r#>0_032Gotta catch my z's."
    .asciz "Wake up, $p00!#n#>0_041This is not the time to sleep!#r#>0_042Look!#n#>0_041I pulled an all-nighter constructing this Deck!#k#>0_041I want to test it immediately!  As in, right now!#r#>0_041#n#>0_043Hey, don't fall asleep again, $p00!#k#>0_041Didn't you hear how much work I put into this?#n#>0_042We are dueling RIGHT NOW!"
    .asciz "This tension, the excitement...#k#>0_072Thanks for another interesting duel so early in the year,#k$p00.#n#>0_071"
    .asciz "(He talked longer than the duel... but he gave me a card, so I'll forgive him.)"
    .asciz "(Thank goodness nothing horrible happened...#kBut anteing is against school rules.)#r(I better get back to my room before anyone finds out.)"
    .byte 0x00
    .asciz "Grr, a draw.#nHow pathetic.#r#>0_251As per the rules of this Shadow Game, neither of us will be punished.#rYou gain nothing, you lose nothing.#k#>0_252Meaning you keep your soul.  You're lucky, squirt!#r#>0_251The hour of darkness is at an end.#nBut our battles are not.#rUntil our paths cross again, farewell..."
    .byte 0x00
    .asciz "Congratulations!#rGood for you!#n$p00!#r#>0_081The best dorm in all of Duel Academy has been chosen!#rThe dorm is...#k#>0_082$Y!!!#>2_035#r#e"
    .asciz "C'mon, guys.#nYou have to pay attention in class."
    .asciz "Whoa, it's $p05."
    .byte 0x00
    .asciz "Hang out after class, not during.  Or even better, the weekends.#kThat way, you can chill in different places on the island.#kThat's much more interesting than the classroom.#r$C3Since there's no class on Saturday or Sunday, you can go anywhere on the island$C1.#rYou should find opponents to duel during the weekend, too.#rIt's smart to buy card packs at $s06 to strengthen your Deck.#r#>0_052All I'm saying is the weekend is the time to play, not class."
    .asciz "Swoon!#n$p05 talked to me!#r#>0_024...But I think she talked to you more than to me...#r#>0_021Anyway, to buy card packs at $s06, you need $C3Duel Points (DP)$C1.#rYou have Duel Points right, $p00?#k#>0_024What?  You don't?#rAww man, that's not good.#kYou won't be able to improve your Deck.  All I see are black clouds ahead...#r#>0_021Oh, I know!  You should go see Professor $p09!  I bet he can help you out!"
    .asciz "Hi, $p00!#k#>0_112Are you doing well?#r#>0_111I'm doing...umm...let me put it this way.#kTo make a long story short, students don't talk to me anymore.#r#>0_113Impossible!  Inconceivable!#kHow else can you young scholars learn the basics and foundations of duel theory?#r#>0_114No one wants to duel me.  No one wants to learn.#rHow can you compete without a solid foundation of theory?#kIt is a sad state of affairs.#r#>0_112But who am I to complain.#rYou're here right now!  A student who has come seeking my advice!#r#>0_111Let's start your first lesson in my hundred-part thesis."
    .byte 0x00
    .asciz "Ho ho ho!  Excellent!#nYou have talent!#r#>0_111Let me give you a quick summary of duel theory.#kFirst, you must learn to utilize various types of Decks.#rFor example..."
    .asciz "(If this is the quick version, I don't want to hear the long#none...)"
    .asciz "#>0_112......and that's about it.#r#>0_111Now you know how simple and complicated duel theory is."
    .asciz "(...It's finally over...)"
    .asciz "#>0_112I'm so happy to find someone so interested in duel theory!#r#>0_114You're the first student ever to listen to my entire lecture!#r#>0_112I got carried away, but it was wonderful!"
    .asciz "(I didn't know Professor $p11 was so lonely.)"
    .asciz "#>0_111For completing my special lesson, I'll give you this card."
    .asciz "According to my treatise \"Duel Theory: The Left Hand of Knowledge,\"#rthis card will help you in a pinch.#r#>0_111Take my lessons to heart and become a champion!"
    .byte 0x00
    .asciz "(He talked longer than the duel... but he gave me a card, so I'll forgive him.)"
    .asciz "Ho ho ho!  Give up?#kMy duel theory is perfect.  Invincible.#r#>0_111However, you did give it your best shot.#kLet me give you a quick summary of duel theory.#kFirst, you must learn to utilize various types of Decks.#rFor example..."
    .byte 0x00
    .asciz "(If this is the quick version, I don't want to hear the long#none...)"
    .asciz "#>0_112......and that's about it.#r#>0_111Now you know how simple and complicated duel theory is."
    .asciz "(...It's finally over...)"
    .asciz "#>0_112I'm so happy to find someone so interested in duel theory!#r#>0_114You're the first student ever to listen to my entire lecture!#r#>0_112I got carried away, but it was wonderful!"
    .asciz "(I didn't know Professor $p11 was so lonely.)"
    .asciz "#>0_111For completing my special lesson, I'll give you this card."
    .asciz "According to my treatise \"Duel Theory: The Left Hand of Knowledge,\"#rthis card will help you in a pinch.#r#>0_111Take my lessons to heart and become a champion!"
    .byte 0x00
    .asciz "(He talked longer than the duel... but he gave me a card, so I'll forgive him.)"
    .asciz "No no no, not good.#nAccording to duel theory, this should not have ended in a draw.#r#>0_111But mysteries always arise.#kLet me give you a quick summary of duel theory.#kFirst, you must learn to utilize various types of Decks.#rFor example..."
    .asciz "(If this is the quick version, I don't want to hear the long#none...)"
    .asciz "#>0_112......and that's about it.#r#>0_111Now you know how simple and complicated duel theory is."
    .asciz "(...It's finally over...)"
    .asciz "#>0_112I'm so happy to find someone so interested in duel theory!#r#>0_114You're the first student ever to listen to my entire lecture!#r#>0_112I got carried away, but it was wonderful!"
    .asciz "(I didn't know Professor $p11 was so lonely.)"
    .asciz "#>0_111For completing my special lesson, I'll give you this card."
    .asciz "According to my treatise \"Duel Theory: The Left Hand of Knowledge,\"#rthis card will help you in a pinch.#r#>0_111Take my lessons to heart and become a champion!"
    .byte 0x00
    .asciz "You heard correctly.#rWe're $C3going to eat them$C1.#r#>0_143......Huh?#k$C3Going to beat them$C1...#k$C3Going to eat them$C1...#r#>0_142T-That's right.#nWe're going to eat them.  Eat the doughnuts in our room.#r#>0_141So that's why we're walking around here.  For exercise.#rTo get our appetites going.  So we can eat.  Eat the doughnuts.  Yeah.#k#>0_142Right, $p15?"
    .asciz "Y-Yeah!"
    .asciz "Hello?#kAnyone there?"
    .asciz "Oh oh!#r#>0_141We're breaking school rules by using the $s02 after curfew!#rLet's make tracks, $p15!"
    .byte 0x00
    .asciz "Okay.#k#>0_152Night, $p00!"
    .byte 0x00
    .asciz "???#kNot a single person here.#rBut I heard voices...  It must be ghosts!#r#>0_084Eeeeek!#nI'm going home!"
    .byte 0x00
    .asciz "???#kNot a single person here.#rBut I heard voices...  It must be ghosts!#r#>0_084Eeeeek!#kI'm going home!"
    .byte 0x00
    .asciz "Y-Yeah!"
    .asciz "Hello?#kAnyone there?"
    .asciz "Oh oh!#r#>0_141We're breaking school rules by using the $s02 after curfew!#rLet's make tracks, $p15!"
    .byte 0x00
    .asciz "Okay.#k#>0_152Night, $p00!"
    .byte 0x00
    .asciz "???#kNot a single person here.#rBut I heard voices...  It must be ghosts!#r#>0_084Eeeeek!#kI'm going home!"
    .byte 0x00
    .asciz "Ha!  I won!#r#>0_141You promised to keep your mouth shut, so you better live up to your word!#r#>0_143Let's go!#n$p15!"
    .byte 0x00
    .asciz "O-Okay."
    .asciz "...I win.#kDon't tell anyone what you heard.#rLet's go, $p14."
    .asciz "Nicely done, $p15!#nI see you in a whole new light!#r#>0_141Alright!#nSee ya, $p00!"
    .asciz "Oh my, it's you, $p00.#n#>0_091You want to duel me?"
    .asciz "Sorry, but I must prepare my lesson plan for next week.#r#>0_091Huh?#kYes, go on...#rIt seems $C4Pharaoh$C1 wants to duel you.#r#>0_094He may be a cat, but that doesn't mean he's not a duelist.#r#>0_091Since you've come all this way to visit me, why don't you take him on."
    .byte 0x00
    .asciz "The duel is over.#r#>0_092Ooh, so you defeated $C4Pharaoh$C1.  Nicely done.#r#>0_092So what did you think?#nOf what?  Of $C4Pharaoh's$C1 skill.#rLook at $C4Pharaoh's$C1 twitching whiskers.  He had fun too.#r#>0_091Hmm?#k$C4Pharaoh$C1 is telling me to give you this card."
    .byte 0x00
    .asciz "I promise to duel you next time, but not today."
    .asciz "The duel is over.#r#>0_094Ooh, $C4Pharaoh$C1 won.#nHow unfortunate, $p00.#r#>0_092So what did you think?#nOf what?  Of $C4Pharaoh's$C1 skill.#rLook at $C4Pharaoh's$C1 twitching whiskers.  He had fun too.#r#>0_091Hmm?#k$C4Pharaoh$C1 is telling me to give you this card."
    .byte 0x00
    .asciz "I promise to duel you next time, but not today."
    .asciz "The duel is over.#rOoh, it's a draw.#nYour skill is on par with $C4Pharaoh's$C1.#r#>0_092So what did you think?#nOf what?  Of $C4Pharaoh's$C1 skill.#rLook at $C4Pharaoh's$C1 twitching whiskers.  He had fun too.#r#>0_091Hmm?#k$C4Pharaoh$C1 is telling me to give you this card."
    .asciz "I promise to duel you next time, but not today."
    .asciz "The night has its own rules.#rThe rules of the shadow.#rAnd within this darkness lies the Shadow Games!#kScared?#r#>0_252Since we've met in the shadows, we will duel within the shadows!#nThat is your fate as a duelist.#r#>0_251You have no choice but to accept this Shadow Game.#rAnd in this Shadow Game...#kWe will use the ante rule!  You must risk one of your cards!#rThe winner takes the loser's card!#kThe Shadow Games are more dangerous than you can even fathom!#r#>0_253Ready or not, prepare to duel!"
    .asciz "No!#kHow could I...#rBut I live in the shadows.#nSo I must obey the rules of the shadows."
    .asciz "The hour of darkness is at an end.#nBut our battles are not.#rFarewell, for now..."
    .byte 0x00
    .asciz "(Thank goodness nothing horrible happened, but anteing is against school rules.)#r(I better get back to my room before anyone finds out.)"
    .asciz "Ahh!#nThe shadows are giving me strength!#r#>0_251As I told you in the beginning, we are using the rules of the Shadow Game!#kI will take your card!"
    .byte 0x00
    .asciz "The hour of darkness is at an end.#nBut our battles are not.#r#>0_252Farewell, for now..."
    .asciz "(No!  My precious card!#nEven worse, anteing is against school rules.#kI don't want to be expelled!)#r(I better get back to my room before anyone finds out.)"
    .asciz "Congratulations!#kThe new $l01 has arrived!#r#>0_311Oh, but did you know?#rThere's a ritual for promotion to $l01.#rIf you really are $l01,#kyou must defeat all duelists in the school to be recognized as the true $l01.#kThose are the rules.#r#>0_313That means you must defeat me too.#nNo, it's no joke.#r#>0_312Now $p00.#kEnough talk.  Let's begin the \"$l01 Promotion Duel!\""
    .byte 0x00
    .asciz "Congratulations!#k#>0_311Or did I say that already?#rFirst, that story about \"$l01 Promotion.\"#rI was only kidding.#r#>0_312Yes, I'm a joker.  I just wanted to duel.#kHow I could I not duel the new $l01?#r#>0_311You should keep dueling and polishing your skills, $p00.#rSet an example as a great $l01 that everyone can look up to.#r#>0_312I expect great things from you."
    .byte 0x00
    .asciz "No!  Not a draw!#r#>0_064And I was only one step away from victory!"
    .asciz "Chazz Thunder!  You did it!#r#>0_001That's why you're The Thunder!  Chazz Thunder!"
    .byte 0x00
    .asciz "Quiet, everyone!#k#>0_081Now's the time for the award ceremony!#r#>0_081The Chancellor would like to present some words to both competitors!"
    .byte 0x00
    .asciz "Congratulations, $p00!"
    .byte 0x00
    .asciz "That was a fabulous duel worthy of the school representatives.#k#>0_311And you too--"
    .byte 0x00
    .asciz "Chazz!"
    .byte 0x00
    .asciz "......Chancellor.#r#>0_061I still have some unfinished business here.#n#>0_061Will you take me back?"
    .byte 0x00
    .asciz "Of course!#k#>0_311Chazz, you were always welcome.#n#>0_311"
    .asciz "That means you're part of our group now, Chazz!"
    .asciz "Wait a sec!#r#>0_061I didn't agree to that!"
    .asciz "To welcome Chazz to our crew-"
    .asciz "Hey! I didn't agree!"
    .byte 0x00
    .asciz "The man!"
    .byte 0x00
    .asciz "The champ!"
    .byte 0x00
    .asciz "The dude!"
    .asciz "For you!"
    .byte 0x00
    .asciz "Chazz Thunder!#r#>0_064...I can't believe it!#k#>0_061How can I be friends with these slackers!"
    .asciz "Thunder!  Thunder!#r#>0_001Chazz Thunder!#n#>0_001"
    .byte 0x00
    .asciz "Good morning, Duel Academy students.#rToday is the day you've all been waiting for.#nIt's \"Duel Academy Festival\" Day!#rFor your enjoyment, our main event will be the \"Interdorm Duel!\"#r#>0_312Everyone will have a chance to showcase the skills and lessons they learned throughout the year!"
    .asciz "Students, separate yourselves by dorm.#kYou'll compete within your dorm to see who would be its champion.#r#>0_092Do you have any questions?"
    .byte 0x00
    .asciz "What will you do?"
    .asciz "Yes, you there.  Do you have a question?"
    .byte 0x00
    .asciz "What will you ask?"
    .byte 0x00
    .asciz "I'll explain the \"Interdorm Duel,\" so listen carefully.#r#>0_091In this tournament, the representative from each dorm will compete against each other.#rThe students within each dorm will choose their representative by dueling each other.#rAfterwards, the representatives from each dorm compete against each other.#rThe dorm that wins will be designated as the elite dorm of the year!#r#>0_091One important note: In this tournament, $C2a draw is treated as a loss$C1.#rUnderstand, everyone?"
    .asciz "What will you do?"
    .asciz "#>0_094Oh, I forgot one important thing!#r#>0_092This tournament is the main event of the Duel Academy Festival,#kso the top prize is the granddaddy of all prizes!#rEvery student in the winning dorm gets... wait for it... $C315,000 DP$C1!#rI get dizzy just thinking about it.#r#>0_094However, the dorm that loses receives... absolutely nothing.#r#>0_091Understand, everyone?"
    .byte 0x00
    .asciz "What will you do?"
    .asciz "It's ????????BA !#r#>0_094Young whippersnappers these days don't know anything about this.  It saddens me.#r#>0_091After the ending, if you input this code in the Principal's Office,#ksomething interesting may happen.#r#>0_091Understand, everyone?"
    .asciz "What will you do?"
    .asciz "$y0 students, are you all present?#rThen let us select the representative of our dorm."
    .byte 0x00
    .asciz "#n#>0_001"
    .asciz "First, let us have $P02 and $p00 compete.#rAre you ready?"
    .asciz "If I become the dorm's representative, I may get to duel my big brother!#rI gotta win this!"
    .asciz "Well done.  $p00 is the winner!#k#>0_091You were close, $p02."
    .asciz "$p00, how unfortunate.#k#>0_091Try again next year."
    .asciz "First, let us have $P21 and $p00 compete.#rAre you ready?"
    .asciz "Me?  The representative?#r#>0_213Sheesh...#nI don't have time for this!"
    .asciz "Well done.  $p00 is the winner!#k#>0_091You were close, $p21."
    .asciz "#n#>0_001"
    .asciz "You two had a fabulous duel!#r#>0_111Unfortunately, only one person can be our dorm's representative.#r#>0_111#n#>0_111Well then, $p00!#r#>0_111You are this year's Ra Yellow representative!#r#>0_111Win the tournament and bring glory to our dorm!#r#>0_111#n#>0_111Everyone, let's go to the arena."
    .asciz "Next, $P01 will face off against $p00.#rThe winner of this duel will be the representative for $y0!#n#>0_092Good luck to you both!"
    .byte 0x00
    .asciz "Next, $P03 will face off against $p00.#rThe winner of this duel will be the representative for $y0!#n#>0_092Good luck to you both!"
    .byte 0x00
    .asciz "I...I really love this dorm.#r#>0_033That's why I want to be the one to win it all!"
    .asciz "Excellent duel, both of you!#r#>0_094I wish both of you could be our representative...#kBut we must follow the rules.#r#>0_091$p00!#kYou are the representative for $y0 this year!#rThe fate of this dorm#nrests on your shoulders.#nBut I know you can handle it!#r#>0_092We believe in you!#kDo not put pressure on yourself.  This is a festival.  Have a good time, that is all I ask for.#r#>0_091Ah, look at the time!#kEveryone, off to the arena!"
    .asciz "#n#>0_001"
    .asciz "$y1 students, I am $p11, headmaster of this dorm.#r#>0_112Why did I just introduce myself? You already know who I am!#r#>0_111Forget about that.  Let's select our representative!"
    .byte 0x00
    .asciz "The first duel will be between $P15 and $p00.#r#>0_371Are you ready?"
    .byte 0x00
    .asciz "Congratulations, $p00!  You're the winner!#k#>0_111You almost had it, $p15."
    .asciz "A long long year...#k#>0_081You scholars have studied long and hard for this very day.#r#>0_081Obelisk Blue.#k#>0_081Ra Yellow.#k#>0_081Slifer Red.#r#>0_081Which is the best dorm in Duel Academy?#r#>0_082Ladies and gentlemen, it's time to find out!#nNo more waiting!#rThe first round of the \"Interdorm Duel\" will begin!"
    .asciz "#r#>0_081"
    .asciz "#n#>0_001"
    .asciz "Too bad, $p00.  I really am sorry.#k#>0_112Try again next year."
    .asciz "#k#>0_081#r#>0_081#r#>0_081#n#>0_082#r#>0_081"
    .byte 0x00, 0x00,  0x00, 0x00
    .asciz "Duelists, don't give up until your final card!  Let's get it on!#n#>0_081"
    .asciz "The first duel will be between $P14 and $p00.#r#>0_371Are you ready?"
    .byte 0x00
    .asciz "I-I-I-I...#r#>0_143I'm gonna be the representative!"
    .asciz "It's time for the awards ceremony!#r#>0_081Presented to you by Chancellor Sheppard!"
    .asciz "#r#>0_311#r#>0_311#r#>0_311"
    .asciz "That's right!#n#>0_081Exactly!  No mistake!#r#>0_081To all you slackers who failed to win this year, try to be more like this scholar!#r#>0_081#n#>0_082This ends the \"Duel Academy Festival: Interdorm Duel!\"#r#>0_081Goodbye until next year!#n#>0_081"
    .byte 0x00
    .asciz "Congrats, $p00!  You won!#k#>0_111$p14, you almost had it."
    .byte 0x00
    .asciz "The first duel will be between $P16 and $p00.#r#>0_371Are you ready?"
    .byte 0x00
    .asciz "How unfortunate for you.#kI've thoroughly studied the dueling habits of all the students in this school!#rI will lead this dorm to glory!"
    .asciz "Now $p00 will duel $P04.#r#>0_112Keep it clean, but keep it tough!"
    .byte 0x00
    .asciz "You two had a fabulous duel!#r#>0_114Unfortunately, only one person can be our dorm's representative.#r#>0_111Well then, $p00!#nYou are this year's $y1 representative!#rWin the next duels and bring glory to our dorm!#r#>0_112Everyone, let's go to the arena."
    .asciz "$y2 scholars, are you all here?#r#>0_081We must show that $y2 is the elite of the elite at Duel Academy.#rWe must win this tournament!  I won't accept anything less than first place!#r$P18 and $p00!#rYou're the first two up!#nFailure is not an option!"
    .asciz "Nicely done!#n$p00 has come out ahead!#r#>0_081$p18, scoot.  Don't show your face again."
    .byte 0x00
    .asciz "What?#n$p00 lost?#rYou're done for the year.#rNo ifs, ands or buts.#nShoo.  Shoo."
    .asciz "Next up is $p00 versus $P07!#r#>0_082The winner of this duel will represent $y2 to victory!"
    .asciz "Excellent, $p00!#rExquisitely excellent!#rThe other slacker dorms won't stand a chance!#r#>0_081$P07, you can leave now, loser."
    .asciz "Next up is $p00 versus $P06!#r#>0_082The winner of this duel will represent $y2 to victory!"
    .asciz "Excellent, $p00!#rExquisitely excellent!#rThe other slacker dorms won't stand a chance!#r#>0_081$p06, you can leave now, loser."
    .asciz "#>0_082Ha ha ha ha!#kGo forth!#nGo, $p00!#rWe will show everyone that we elite are a rare breed!#rHa ha ha ha!#k#>0_081...Oh, all of you come too."
    .byte 0x00
    .asciz "This is the main event of the Duel Academy Festival!#rCommence the \"Interdorm Duel!\"#r#>0_311Doctor $p08, introduce the competitors!"
    .byte 0x00
    .asciz "The first duelist...#rrepresenting $y1, $p04!#>2_035#r#e"
    .byte 0x00
    .asciz "The winner is $p00!#>2_035#r#e"
    .byte 0x00
    .asciz "I'll see if $Y is a true duelist.#rI want a duel for the ages.  I expect nothing less."
    .byte 0x00
    .asciz "I won't lose next time!  See ya!"
    .byte 0x00
    .asciz "Heh heh..."
    .byte 0x00
    .asciz "Let's go home and eat!  My treat!"
    .asciz "Oh, it's you, $p00.#r#>0_104I heard the news.#nHow could you be $L?#r#>0_103That's no good!#kIf your grades are in the toilet, no one will talk to you.#rThen you'll never improve!#rUsually, you have to take a remedial exam, but...#r#>0_101But I'm nice!#nI'll give you a super special opportunity!#rDon't say I didn't do anything for you.  $C3If you can win this duel, I'll secretly raise your rank$C1. #rPlus $C3if you have any remaining LP left over, I'll give you that as money$C1.#r#>0_102Let's begin!"
    .byte 0x00
    .asciz "I knew you could do it when you put your mind to it!#kAs a treat, I'll raise your level.  Don't tell anyone!"
    .byte 0x00
    .asciz "What?#nThat's not super!#r#>0_101I know you have good cards, but you have to master using them together in combos.#rRecheck your Deck.  Seriously.#r#>0_102Good luck on your next test.  I expect good grades!"
    .byte 0x00
    .asciz "Aww, so close.#r#>0_104But you had to win the duel to raise your rank.  The rules are the rules.#r#>0_101I know you have good cards, but you have to master using them together in combos.#rRecheck your Deck.  Seriously.#r#>0_102Good luck on your next test.  I expect good grades!"
    .byte 0x00
    .asciz "Oh no oh no oh no!#kAww man, it's all my fault this happened!#rYou're good $p00, but not as good as my brother!"
    .asciz "Talk to Jaden anyway"
    .byte 0x00
    .asciz "You want to duel me?#rDon't you see what's going on?#nNow's not the best time!#nMy superheroes are super lame!"
    .byte 0x00
    .asciz "What will you do?"
    .asciz "Don't back down - Call out to Jaden"
    .asciz "Don't back down - Talk to Jaden"
    .asciz "Dude, don't you ever back down?#r#>0_011Fine!  All I have to do is duel you, right?#kJeez...#r#>0_013Wait there a sec, $p20!#nI'll get back to you!"
    .asciz "Join"
    .byte 0x00
    .asciz "Don't Join"
    .byte 0x00
    .asciz "Good luck on your next test.  I expect good grades!#r#>0_102Promise me!"
    .asciz "!?#kI wondered who it was.  It's just you, $p00."
    .byte 0x00
    .asciz "Eeeeek!  It's a boy!#nHow suspicious!"
    .asciz "I heard a weirdo was out and about at night, so I came to check it out.#rBut what are you doing out so late at $S13?"
    .byte 0x00
    .asciz "I saw him sneaking around here for like hours!"
    .byte 0x00
    .asciz "That is suspicious...#nWe should inform Professor $p10."
    .asciz "(Oh no... All I was doing was looking for someone to duel...)"
    .asciz "$p05!#n#>0_123He has something in his hand!"
    .asciz "Isn't that a Deck?#kHe must've stole it!"
    .byte 0x00
    .asciz "Oh, that Deck Case...#kThat's not the Deck Case us $y2 girls use."
    .asciz "So that means you didn't come here to steal our Decks.#rThen why were you here?  Seriously!#rIf you're just looking for someone to duel, I'll take you on.#rBut once the duel's over, I expect you to go back to your room!"
    .asciz "You don't have to sully your hands with him, $p05.#kLet me handle this!"
    .asciz "No way!#nTotally no way!#kYour Deck is freakish!"
    .byte 0x00
    .asciz "Hmm, not bad."
    .asciz "Sure.#rI know you're not the creep everyone's talking about, $p00.#r#>0_053However, I don't appreciate you sneaking around my dorm!"
    .asciz "Hmm...#nDid you see that Deck?#k#>0_131It's like weird.  It's full of holes, like a Swiss cheese sandwich.#r#>0_132$p05?#nLet me take him down.#kPlease?  Pretty please?  PRETTY PRETTY PLEASE?"
    .asciz "#>0_054$p13...#nHow can I say no."
    .asciz "After your duel with $p12, I like totally know how your Deck works.#r#>0_133You'll learn that $y2 girls are nothing to mess with!"
    .asciz "I, like, lost.#kThat's, like, weird..."
    .byte 0x00
    .asciz "Sheesh.#r#>0_053Had your fill?#nThen get back to your room!"
    .asciz "(Oh well... I'll go home...)"
    .byte 0x00
    .asciz "Stop!#kIf you leave now, the $y2 girls will be the laughingstock of the school.#r$p00, weren't you looking for someone to duel?#rIf that's why you came to $S13, you got guts.  I'll give you that.#rThen why don't you duel me before leaving!"
    .asciz "(She's weird... She tells me to go home, then she wants to duel...)"
    .asciz "Ha ha, I was only pretending to be angry.#rIn all honesty, I'm curious about your Deck.#r#>0_052You've spent all this time looking for an opponent.  You could spend a little more."
    .asciz "(Sheesh...)"
    .asciz "#>0_052Let's duel!"
    .byte 0x00
    .asciz "Whew...#k#>0_051I lost."
    .asciz "No way!#nI don't believe it!#r$p05 loses to this loser!?"
    .byte 0x00
    .asciz "$p05 lost...?#kI've seen $p05 duel like 573 times, and this is the first time she's lost!"
    .asciz "#>0_054$p13...#nYou counted the number of times I dueled?"
    .asciz "$p00...#kYou're better than I thought.  I'm impressed.#r#>0_053But I'm not impressed that you sneak around the girls' dorm at night.#r#>0_052Maybe you should come here in the afternoon instead."
    .asciz "I can't believe $p05 gave him her mail address."
    .asciz "#>0_132$p05 probably recognized that he's a true duelist.#n$p00 is stunning!"
    .byte 0x00
    .asciz "#>0_123What?  $p00 is... stunning?#k$p13!?#nIs this love at first sight again?#k#>0_125Well, I don't care.#r#>0_122Whatever you do is none of my business."
    .byte 0x00
    .asciz "#>0_131Hey!  $p05 already left!"
    .asciz "Yeah!#nWait up!"
    .asciz "(What was up with those three?)#r(Well, I can now send mail to $p05 and ask for a duel, so it wasn't a total waste of time.)"
    .byte 0x00
    .asciz "Yay!#nI win!#kIt was sooooo easy!"
    .asciz "Oh, was that the best you could do, $p00?"
    .asciz "#>0_123$p05!  He was sooo weak!  There's no way he's a Duel Academy student!  Let's turn him in!"
    .byte 0x00
    .asciz "No, I don't think so.#kHe's a student at this school.  It's just...#r#>0_052He's just not $y2 material."
    .asciz "C'mon, stand up $p00.#nI'll let you go this time.#r#>0_053But if you're looking for someone to duel, go find students at your skill level, okay?#rAnd if you have time to sneak around the girls' dorm...#rYou should spend it rechecking over your Deck in your room.  How else will you improve?#r#>0_051If you raise your skills, I'll take you on.#r#>0_052Until then, study hard.#nGot it, $L of $Y?"
    .asciz "(...I have to improve...)"
    .asciz "What!#nI thought I would win easy, #nbut it's a draw!  No way!"
    .byte 0x00
    .asciz "Hmm, not bad."
    .asciz "$p05!  This guy's Deck!#nIt's definitely strange!#nI think he's cheating!#rLet's tell Professor $p10!"
    .asciz "Now now.#nCalm down, $p12.#rHe didn't have any Forbidden Cards in his Deck.#rAnd he followed the rules.  He didn't do anything wrong.#r$p12, you should recheck your Deck so that you don't stain the reputation of $y2."
    .byte 0x00
    .asciz "Okay, $p05!"
    .asciz "I'll let you go this time, $p00.#r#>0_053But if you're looking for someone to duel, go find students at your skill level, okay?#rAnd if you have time to sneak around the girls' dorm...#rYou should spend it rechecking over your Deck in your room.  How else will you improve?#r#>0_051If you raise your skills, I'll take you on.#r#>0_052Until then, study hard.#nGot it, $L of $Y?"
    .byte 0x00
    .asciz "(...I was close to winning...)"
    .byte 0x00
    .asciz "The duel is over!#k#>0_132And I win, as predicted!  Bonus points for me!"
    .byte 0x00
    .asciz "(Ha ha, she's strangely perky.)"
    .asciz "Why are you smirking?"
    .asciz "#>0_133He lost, but he's laughing...#nHe's scaring me..."
    .byte 0x00
    .asciz "After you defeated $p12, I thought you might have potential...#r#>0_051But you still have ways to go.#r#>0_053C'mon, stand up $p00.#kBy the way, stop sneaking around the girls' dorm at night!#kOf course we'd think you're up to no good!#r#>0_051I'll let you go this time, so go back to your room.#rAfter a good night's sleep, maybe you'll figure out how to defeat $p13."
    .byte 0x00
    .asciz "(Yeah, she's right.)"
    .byte 0x00
    .asciz "If there IS a next time, that is.#r#>0_053Hey, snap to it!#kHurry up and go back to your room!"
    .byte 0x00
    .asciz "(Oh well... I'll go home...)"
    .byte 0x00
    .asciz "The duel's done...#nAnd it's a draw...#kTotally unexpected... Not what I expected... Crazy outcome!"
    .asciz "(Ha ha, she's strangely perky.)"
    .asciz "Why are you smirking?"
    .asciz "How weird...#nA draw?!?!?"
    .asciz "After you defeated $p12, I thought you might have potential...#r#>0_051But you still have ways to go.#r#>0_053Hey, stop smirking!#kBy the way, stop sneaking around the girls' dorm at night!#kOf course we'd think you're up to no good!#r#>0_051I'll let you go this time, so go back to your room.#rAfter a good night's sleep, maybe you'll figure out how to defeat $p13."
    .byte 0x00
    .asciz "(Yeah, she's right.)"
    .byte 0x00
    .asciz "If there IS a next time, that is.#r#>0_053Hey, snap to it!#kHurry up and go back to your room!"
    .byte 0x00
    .asciz "(Oh well... I'll go home...)"
    .byte 0x00
    .asciz "I thought you had potential after beating both $p12 and $p13.  You let me down.#r#>0_051But I hope you learned how $y2 duels."
    .asciz "You're soooo lucky!#rYou got to duel $p05!#nYou should feel honored, even if you lost!"
    .byte 0x00
    .asciz "That's right!#r$p05 dueled a $Y boy at this time of the night?#r#>0_132That's rarer than the rarest rare card!"
    .byte 0x00
    .asciz "$p13, that's a lot of rares in one sentence."
    .byte 0x00
    .asciz "That was an interesting Deck.#r#>0_053But you should stick to dueling opponents around the $y2 dorm.#rIt'll be better for your reputation than sneaking around the girls' dorm.#r#>0_051I'll let you go this time.#rYou don't want to be expelled, right?#rI'll turn a blind eye, so hurry up and go home."
    .byte 0x00
    .asciz "(Oh well... I'll go home...)"
    .byte 0x00
    .asciz "That was unsatisfying.#kBut rules are the rules...#rI can't sleep if there's no clear-cut decision!"
    .asciz "But but but not sleeping is bad for you skin!"
    .asciz "$p13..."
    .asciz "That's right!#k$p05, I can't believe you couldn't beat him.  Only a draw?#rTotally unbelievable!#kCan't be true!#kNot in a million years!"
    .asciz "(She's fired up...)"
    .asciz "I need closure!  We're starting over!#r#>0_052This time, we'll get a winner for sure!"
    .asciz "(Alright!  I'll win this time!)"
    .asciz "#>0_141Don't freak out, Beauregard!#rHey, $p00!#nDuel me right here, right now!#rIf you win, I'll give you this card.#r#>0_141But if you lose...#k#>0_143You can't tell anyone what I said!"
    .asciz "Oh my, what's wrong?#r$p00, did you let your guard down because I was your opponent?#r#>0_311I heard there was a new $l01, so I wanted to face you.#r#>0_313However, I see it's still too early to declare you \"$l01.\"#r#>0_311Try again on your next test."
    .asciz "Hey, $p00!  Comin' in!#k#>0_011Huh?  Were you playing a video game?#rKaraoke Rev... What is this?#nI never heard of it.#r#>0_012Pause the game because you're coming with us!#r#>0_011There's a special exhibit of $C4Yugi's$C1 Deck tomorrow.#rDo you know who he is?  $C4Yugi Muto$C1 was the first $l01!#r#>0_012And his Deck has the rarest of the rare cards!#nWe have to check it out!#r#>0_011But I can't wait until tomorrow.#r#>0_015We're gonna sneak in right now and get a good look.#rIf we go tomorrow, there's going to be a crowd, and they'll be like,#k\"Keep the line moving.  Keep it moving.\""
    .asciz "Jaden!#kWe gotta go now or never!"
    .asciz "Yeah, you're right.#r#>0_011Got it?#nLet's go, $p00!"
    .byte 0x00
    .asciz "You're wrong."
    .asciz "!?"
    .byte 0x00
    .asciz "Zane?!?#kWhat are you doing here?"
    .asciz "$p08 asked me to look into you.#rHe didn't think $p00 could handle it by himself.#r#>0_072I thought about stopping the duel, but it was too entertaining.#rAnd it seems like I wasn't the only one watching."
    .byte 0x00
    .asciz "That was an awesome duel!"
    .asciz "You were amazing, $p16!"
    .asciz "I'm glad I saw this battle.#kI learned a lot."
    .asciz "Everyone...#kEven you're here, Professor $p11..."
    .byte 0x00
    .asciz "It's unforgivable that you stole the Deck.#rHowever, all of us wanted to see the power#rof the King of Games $C4Yugi Muto$C1.#r#>0_072And we witnessed it firsthand.  We'll forgive you."
    .byte 0x00
    .asciz "I can't believe you were able to use $C4Yugi Muto's$C1 Deck!  I mean, he's the King of Games!"
    .asciz "You're incredible, $p16!"
    .byte 0x00
    .asciz "He has mastered my lessons in duel theory."
    .byte 0x00
    .asciz "I'm glad I saw this battle.#n#>0_111I learned a lot."
    .byte 0x00
    .asciz "Everyone...#k#>0_161Even Professor Sartyr!"
    .byte 0x00
    .asciz "It's unforgivable that you stole the Deck.#rHowever, all of us wanted to see the power#rof the King of Games $C4Yugi Muto$C1.#r#>0_072And we witnessed it firsthand.  We'll forgive you."
    .byte 0x00
    .asciz "I can't believe you were able to use $C4Yugi Muto's$C1 Deck!  I mean, he's the King of Games!"
    .asciz "You're incredible, $p16!"
    .byte 0x00
    .asciz "Sniff, you mastered all my lessons."
    .asciz "...But I lost.#k#>0_161How did you beat me?"
    .asciz "Simple!#k#>0_011We have something you don't!"
    .byte 0x00
    .asciz "What's that?"
    .byte 0x00
    .asciz "The ability to believe in our cards.#r#>0_011That Deck is sweet.  We all know that.#k#>0_011But you didn't create it.#k#>0_011How can you win a duel if don't have any connection with your Deck?#r#>0_011The only one who can truly use that Deck is $C4Yugi$C1."
    .asciz "...I understand, Jaden.#r#>0_161Sorry, $p00.  I promise to return the Deck.#r#>0_161And I'll also give you this.#n#>0_161"
    .asciz "#n#>0_001"
    .asciz "This is to commemorate our duel.  Take it.#n#>0_161"
    .asciz "Ha ha ha ha!#n#>0_001I heard everything."
    .byte 0x00
    .asciz "Well done, $p00!#r#>0_081As a reward, I'll let you skip the next practical exam!#k#>0_081I am soooo kind!#n#>0_081"
    .byte 0x00
    .asciz "#n#>0_071"
    .asciz "I...lost?#rI can't win even with the $l01's Deck.#rI have no talent!"
    .byte 0x00
    .asciz "You're wrong."
    .asciz "!?"
    .byte 0x00
    .asciz "$p01!?"
    .byte 0x00
    .asciz "I thought about stepping in, but the duel was way too cool to stop!#r#>0_015And I'm not the only one who thinks so!"
    .asciz "That was an awesome duel!"
    .asciz "Hey, not bad at all!  You too, $p16!"
    .byte 0x00
    .asciz "I'm glad I saw this battle.#kI learned a lot."
    .asciz "Everyone...#kEven you're here, Professor $p11..."
    .byte 0x00
    .asciz "It's unforgivable that you stole the Deck.#rHowever, all of us wanted to see the power#rof the King of Games $C4Yugi Muto$C1.#r#>0_012And we witnessed it firsthand.  We'll forgive you."
    .byte 0x00
    .asciz "I can't believe you were able to use $C4Yugi Muto's$C1 Deck!  I mean, he's the King of Games!"
    .asciz "You're incredible, $p16!"
    .byte 0x00
    .asciz "He has mastered my lessons in duel theory."
    .byte 0x00
    .asciz "...But I lost.#kHow did you beat me?"
    .byte 0x00
    .asciz "You can't form a bond with your cards unless you spend the time to construct your own personal Deck.#rThe trust you form is the essence of being a duelist.#rThat's what separates victory from defeat.#r#>0_072If the real $C4Yugi Muto$C1 was using that Deck, I may have lost.  Maybe."
    .asciz "Ah, I've been waiting for you.#nListen, $p00.#r#>0_311Our rival school challenged us to a duel.#kOf course I'd have $P06 represent Duel Academy, but I can't find him.#r#>0_311But as $L, you're on par with his skills.#rI want you to represent Duel Academy in his place.#r#>0_312I know this is all of a sudden, but I know you can handle it, $p00!"
    .byte 0x00
    .asciz "The Interschool Duel Tournament will now commence!#r#>0_311Doctor $p08, introduce the competitors!"
    .byte 0x00
    .asciz "Yes yes.  We shall begin the Interschool Duel Tournament!#rFirst...#k#>0_082Representing Duel Academy...#n$p00!#r#>0_081Versus..."
    .asciz "Silence!#kI'll introduce myself!"
    .byte 0x00
    .asciz "Huh?"
    .byte 0x00
    .asciz "I said not another word,#nmushroom head!"
    .byte 0x00
    .asciz "T-This isn't a mushroom haircut!#r...Ahh!#kMy feet are tangled up on the microphone cord!"
    .asciz "Timber!!!#n#>1_1503#rOuch..."
    .byte 0x00
    .asciz "...You slackers!#kI know you remember me!#rFor all those who were jealous of my skills!#rFor all those who thought I deserved to be expelled!#r#>0_061Your worst nightmare has returned!#k#>0_062So clean out the wax in your ears and listen up!#rLike the phoenix, I resurrect from the depths of demise!  I AM..."
    .byte 0x00
    .asciz "The man!"
    .byte 0x00
    .asciz "The champ!"
    .byte 0x00
    .asciz "The dude!"
    .asciz "For you!"
    .byte 0x00
    .asciz "$p06 Thunder!!!!!"
    .asciz "$p06 Thunder!#n#>1_9003"
    .asciz "Who am I?"
    .asciz "The Thunder!#n#>1_5003"
    .byte 0x00
    .asciz "$p06!"
    .asciz "Thunder!#nThunder!#n#>1_6003"
    .byte 0x00
    .asciz "Here I come, $p00!#k#>0_063I promise I won't lose this duel!"
    .byte 0x00
    .asciz "That's why you're The Thunder!#n$p06 Thunder!#n#>1_6003"
    .asciz "Thunder!#nThunder!#n#>1_8003"
    .byte 0x00
    .asciz "Quiet, everyone!#kNow's the time for the award ceremony!#r#>0_082The Chancellor will present the grand prize to the winner $p00!"
    .byte 0x00
    .asciz "Congratulations, $p00!"
    .byte 0x00
    .asciz "That was a fabulous duel worthy of the school representatives.#n$p00.#rAnd you too--"
    .byte 0x00
    .asciz " $p06!"
    .byte 0x00
    .asciz "......Chancellor.#kI still have some unfinished business here.#rWill you take me back?"
    .byte 0x00
    .asciz "Of course!#r#>0_311$p06, you were always welcome."
    .asciz "That means you're part of our group now, $p06!"
    .byte 0x00
    .asciz "Wait a sec!#rI didn't agree to that!"
    .byte 0x00
    .asciz "To welcome $p06 to our crew-"
    .byte 0x00
    .asciz "Hey! I didn't agree!"
    .byte 0x00
    .asciz "The man!"
    .byte 0x00
    .asciz "The champ!"
    .byte 0x00
    .asciz "The dude!"
    .asciz "For you!"
    .byte 0x00
    .asciz "$p06 Thunder!#r#>0_063...I can't believe it!#kHow can I be friends with these slackers!"
    .asciz "$p06...Thunder!!!#n#>1_9003"
    .asciz "...He didn't really ask.  He forced us.  Not cool.#r#>0_032But with you around, $p00, I'm not so worried.#r#>0_031We'll catch him tonight!"
    .byte 0x00
    .asciz "!!"
    .byte 0x00
    .asciz "M-My rare card..."
    .asciz "Where did the thief go?"
    .asciz "T-Towards $s25..."
    .asciz "H-Hey, don't leave me here alone,#n$p00!"
    .byte 0x00
    .asciz "S-Stop!"
    .asciz "S-So y-you're#nthe \"Giant Duelist of the Night?\""
    .byte 0x00
    .asciz "......"
    .byte 0x00
    .asciz "#>0_031He really is humongous!"
    .byte 0x00
    .asciz "...You will duel me...#r...After I win, you will fork over your rare card..."
    .byte 0x00
    .asciz "Eeeek!  Help me!"
    .byte 0x00
    .asciz "...I have no interest in koalas.#kI'm speaking to the other one."
    .byte 0x00
    .asciz "Don't call me koala!#r$p00!#nDon't you dare lose to him!"
    .byte 0x00
    .asciz "If I could, it wouldn't be so hard!"
    .asciz "It's not like I want to get nervous.#r#>0_141When I get on the duel field,#kI feel the pressure and my mind goes blank and my palms get sweaty and...#rIt's the same with $p15.#kJust because he's big, everyone treats him like a freak.#r#>0_143That's not right!"
    .asciz "That's why we used the ante rule.#nTo get back at them!#rBut that won't solve anything!"
    .asciz "Be quiet be quiet BE QUIET!#kWe'll do whatever it takes to win!"
    .asciz "$p14..."
    .asciz "Here I come, $p00!#nI'll take you on!"
    .asciz "Alright!#n#>0_231I got my \"$c5031\" back!"
    .byte 0x00
    .asciz "How did he-?  What the-?#k#>0_081What's going on?!?"
    .asciz "Hee hee.#nSilent as a mouse, silent as a mouse."
    .asciz "Oh nooooo!#n#>1_3003"
    .byte 0x00
    .asciz "!?#kThat sounded like Doctor $p08!"
    .byte 0x00
    .asciz "Eeeeeeeeeeek!#rBig big big big big big big big trouble!#kHey, what are you dropouts doing here?"
    .asciz "Forget that!#kWhat happened?"
    .byte 0x00
    .asciz "Someone stole $C4Yugi Muto's$C1 Deck from the exhibit hall!"
    .asciz "What?!?#kBut the only one here was... you, Doctor $p08!"
    .asciz "Shock!#kNo no no no no!#rYou're making a mistake!#kIt wasn't me!#nI'll take a lie detector test!"
    .byte 0x00
    .asciz "We know you didn't take it.#k#>0_011Which way did the thief go?"
    .asciz "I-I think he headed towards $s23."
    .asciz "Alright!#nLet's go, $p00!#kWe'll split up and find him!"
    .asciz "Jaden, we can help too, you know!"
    .asciz "Sniff!#kThank you, slackers!#rYou dropouts are the only ones I can count on!"
    .byte 0x00
    .asciz "Incredible...#kAll these legendary cards are in my hands!"
    .asciz "...But I lost.#kHow did you beat me?"
    .byte 0x00
    .asciz "Simple!#kWe have something you don't!"
    .asciz "What's that?"
    .byte 0x00
    .asciz "The ability to believe in our cards.#r#>0_011That Deck is sweet.  We all know that.#kBut you didn't create it.#kHow can you win a duel if don't have any connection with your Deck?#rThe only one who can truly use that Deck is $C4Yugi$C1."
    .byte 0x00
    .asciz "...I understand, Jaden.#rSorry, $p00.#nI promise to return the Deck.#rAnd I'll also give you this."
    .byte 0x00
    .asciz "Acquired %CARD%!"
    .byte 0x00
    .asciz "To commemorate the duel.  #kTake it."
    .byte 0x00
    .asciz "Ha ha ha ha ha!#kI heard the entire story."
    .byte 0x00
    .asciz "...I understand, Zane.#rSorry, $p00.#kI promise to return the Deck."
    .asciz "Well done, $p00!#rAs a reward, I'll let you $C3skip the next exam$C1!#r#>0_082I am soooo kind!"
    .byte 0x00
    .asciz "(Sneaking into $S10...)#r(I'll be in big trouble if I'm caught.)"
    .byte 0x00
    .asciz "#>0_192Here it is, $p07's Deck!#r#>0_193Sigh, $p07..."
    .asciz "#>0_191Ah!  $p00?#kWhat are you doing here?"
    .asciz "(What will I answer?)"
    .asciz "I came to close the window."
    .asciz "Uh...you know..."
    .byte 0x00
    .asciz "Gimme a break!"
    .byte 0x00
    .asciz "I'm serious, Zane.#kThat buddy of Chazz has an \"18\" something as the focus of his Deck."
    .asciz "Oh no, he's back!#kWe have to leave!"
    .byte 0x00
    .asciz "$p00!#kWhat do you think you're doing!#nWhy are you in Zane's room?"
    .asciz "This is Zane's Deck!#kYou're a spy from a rival dueling school!#rYou're in big trouble now!#nSpill the beans!"
    .asciz "(What will I answer?)"
    .asciz "Let's take him to the teachers' lounge!"
    .asciz "Yeah!  He'll be expelled for sure!"
    .byte 0x00
    .asciz "...Let him go.#k$p00, if you want to kill time, do it somewhere else.#rThe exit is that way."
    .byte 0x00
    .asciz "???#kAre you sure, Zane?"
    .byte 0x00
    .asciz "............"
    .byte 0x00
    .asciz "$p07!"
    .asciz "I'm sorry.#kI was the one who snuck into your dorm this afternoon.#r#>0_191$p00 was only trying to stop me."
    .asciz "I know."
    .asciz "$p07, ever since you left to enter Duel Academy, I missed you sooooo much and really wanted to see you.#rSo I came all the way here!"
    .byte 0x00
    .asciz "Whoa!"
    .asciz "I lost in a duel against $p00, but my love for you won't lose to anyone, $p07!#r#>0_192Please say that you love me back!"
    .byte 0x00
    .asciz "Ah!#n#>1_1003"
    .asciz "Even Zane's nervous when it comes to love!#r#>0_011This is intense!#kAs intense as a duel!"
    .byte 0x00
    .asciz "This is not a duel!"
    .asciz "$p19!#kI understand how you feel, but there's only one love in my life: dueling."
    .byte 0x00
    .asciz "$p07..."
    .asciz "$p19...#nGo home."
    .asciz "............"
    .byte 0x00
    .asciz "She doesn't have to leave.#rJust put her up in $y2.  There's a girls' dorm there."
    .asciz "No. $p19 is still in elementary school."
    .asciz "Whaaaaaaat?"
    .asciz "Well, uh...#nTee hee..."
    .asciz "What!#kI was struggling against a kid ten years younger than me?"
    .byte 0x00
    .asciz "Sorry to trick you!#k#>0_192But that's game!#rI'll come to visit you again and again, so we can keep dueling!"
    .asciz "#>0_191$p00, I'll give you this!#rWhen I graduate from elementary school, I'll take the test again and enroll in Duel Academy!#rUntil then, think of that card as me!  You better treat it awesome or you'll be sorry!#r#>0_192See ya, sweetie!  Kisses, $p00!"
    .byte 0x00
    .asciz "But $p00 now knows the tough times you've been having, $p19."
    .byte 0x00
    .asciz "$p01!?"
    .byte 0x00
    .asciz "You're up,#nZane!"
    .asciz "Hmm..."
    .byte 0x00
    .asciz "$p07!"
    .asciz "I'm sorry.#kI was the one who snuck into your dorm this afternoon.#r#>0_191$p00 was only trying to stop me."
    .asciz "I know."
    .asciz "$p07, ever since you left to enter Duel Academy, I missed you sooooo much and really wanted to see you.#rSo I came all the way here!"
    .byte 0x00
    .asciz "Whoa!"
    .asciz "No one loves you more than me, $p07!#r#>0_192Please say that you love me back!"
    .byte 0x00
    .asciz "Ah!#n#>1_1003"
    .asciz "Even Zane's nervous when it comes to love!#r#>0_011This is intense!#kAs intense as a duel!"
    .byte 0x00
    .asciz "This is not a duel!"
    .asciz "$p19!#kI understand how you feel, but there's only one love in my life: dueling."
    .byte 0x00
    .asciz "$p07..."
    .asciz "$p19...#nGo home."
    .asciz "............"
    .byte 0x00
    .asciz "She doesn't have to leave.#rJust put her up in $y2.  There's a girls' dorm there."
    .asciz "No. $p19 is still in elementary school."
    .asciz "Whaaaaaaat?"
    .asciz "Well, uh...#nTee hee..."
    .asciz "What!#kI was struggling against a kid ten years younger than me?"
    .byte 0x00
    .asciz "Sorry to trick you!#k#>0_192But that's game!#rI'll come to visit you again and again, so we can keep dueling!"
    .asciz "I came to close the window."
    .asciz "Uh...you know..."
    .byte 0x00
    .asciz "...I'm counting on it!"
    .byte 0x00
    .asciz "Knock knock..."
    .byte 0x00
    .asciz "Hey $p00!  I'm busting in!"
    .byte 0x00
    .asciz "We were thinking of exploring the island today."
    .asciz "Yeah.  You heard the rumors about weird people at night.#rSome say he's big as a giant, others say he's skinny like a pogo stick."
    .asciz "So we wanna find out the truth!#kSounds fun, doesn't it?"
    .byte 0x00
    .asciz "You're the only one who thinks it's fun, Jaden."
    .asciz "Y-Yeah.  I-I'm scared.#nIt's spooooooky."
    .byte 0x00
    .asciz "$p00, you're not doing anything, right?  Let's go together!#r#>0_012That's settled!  Let's go!"
    .byte 0x00
    .asciz "Aww man, wait up!"
    .asciz "Not cool!"
    .asciz "........................"
    .byte 0x00
    .asciz "$p00 is walking into my trap!#rI'll take advantage of the rumors to drive that slacker insane!#rHow perfect!#r#>0_082Mwa ha ha ha!#kHa ha ha!"
    .asciz "Jeez.#kWe've been looking everywhere and there's no one in sight."
    .asciz "C'mon, Jaden.  There's nothing.#kLet's go home."
    .asciz "Yeah.  If we get caught, not cool."
    .byte 0x00
    .asciz "Aww...#kC'mon!#kJust a little longer!"
    .asciz "Aww man."
    .byte 0x00
    .asciz "Not lishus.#nC'mon, $p00."
    .asciz "Ha ha ha ha..."
    .byte 0x00
    .asciz "(!?)"
    .byte 0x00
    .asciz "$C1 $p00?  $p00?"
    .byte 0x00
    .asciz "Huh?  Weird.#kDid he already go home?"
    .asciz "Hey, what's up, $p02?#nDon't make me leave you behind."
    .byte 0x00
    .asciz "#>0_024Aww, man!  Wait up!"
    .byte 0x00
    .asciz "I am the Shadow Duelist,#n but you can call me your worst nightmare!#rFurthermore...#k#>0_252Let me welcome you to the Shadow Realm,#n$p00!#rYou may think this is $s23, but you're actually $s23 of shadows!#r#>0_251You've set foot into the dark abyss of oblivion!#rMwa ha ha.#kWhat's wrong, $p00?#nI see you trembling.#kAww, miss your nice and warm bed?#rFine.#kIf you can defeat me in a duel, I'll lead you back to your own world.#rBut if you lose...#k#>0_252you will be punished like you've never been punished before!#rYour end is near!"
    .byte 0x00
    .asciz "This is no good...#r#>0_043If I focus on individual monsters, my Deck falls apart!#rThere has be to a more elegant method!#r#>0_041...Oh, sorry.#nI became a little heated there.#r#>0_042Thank you!#kBecause of you, I now understand the strengths...and the weaknesses...of this Deck.#r#>0_041I know that I'm not ready to face $p01 yet.#rI'll have to run a few more simulations.#rI'm heading home to work on my formulas!"
    .asciz "Oh excuse me, I was about to forget.#r#>0_041Thank you for the help.#nTake this."
    .byte 0x00
    .asciz "My seventh Deck is near completion  Watch out, $P01!"
    .byte 0x00
    .asciz "Listen to explanation"
    .asciz "Go to arena"
    .asciz "What's the \"Interdorm Duel?\""
    .byte 0x00
    .asciz "Anything good?"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Go to arena"
    .asciz "Listen again"
    .byte 0x00
    .asciz "Go to arena"
    .asciz "Listen again"
    .byte 0x00
    .asciz "Go to arena"
    .asciz "Listen again"
    .byte 0x00
    .asciz "Go to arena"
    .asciz "(Today is Christmas.)"
    .asciz "That's right!#nExactly!  No mistake!#r#>0_081To all you slackers who failed to win this year,#rtry to be more like this person!#rNow then...#rThis ends the \"Duel Academy Festival: Interdorm Duel!\"#r#>0_082Goodbye!#nUntil next year!"
    .asciz "Oh my!#nToo bad, $p00!#rYour counterattack has been countered!#r#>0_082Sit there in the corner while the real duelists compete."
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Happy New Year, $p00!#k#>0_051A new year, new opportunities, new adven-#r#>0_054Eeek!  What's wrong with you!#k#>0_053Get yourself together!#r#>0_051Put those on!  Now!#n#>0_051Look, I'll let you duel me, so shape up!"
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Sheesh...#k#>0_051That's not a good way to start the year."
    .byte 0x00
    .asciz "Ha ha ha ha!#n#>0_061It's a new year, $p00!#k#>0_061You didn't come to see me, so I came by instead!#r#>0_061A new year, a new Chazz!  You better watch out!#k#>0_061Because I'm taking everybody down this year!"
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Ha ha ha!#kThis is my year!#r#>0_062You got nothing, $p00!#kMwa ha ha ha ha!"
    .byte 0x00
    .asciz "Happy New Year, $p00.#r#>0_071......#r#>0_073You have food stuck in your throat?#n#>0_071Hold on, $p00!#r#>0_071Heh, that was close.#k#>0_071Not the best way to start a whole new 52 weeks.#k#>0_072Perhaps a duel will raise your spirits."
    .byte 0x00
    .asciz "Knock knock knock..."
    .byte 0x00
    .asciz "Wake up, $p00!#kThis is not the time to sleep!#r#>0_042Look!#nI pulled an all-nighter constructing this Deck!#k#>0_041I want to test this Deck right away!  As in, right now!#r#>0_043Hey, don't fall asleep again, $p00!#kDidn't you hear how much work I put into this?#r#>0_042We are dueling right now!"
    .asciz "The first day of the year is the most important!#k#>0_041I see great things ahead this year."
    .byte 0x00
    .asciz "Happy New Year, $p00!#k#>0_051A new year, new opportunities, new adven-#r#>0_054Eeek!#k#>0_053What's wrong with you!#nGet yourself together!#rPut those on!  Now!#k#>0_051Look, I'll let you duel me, so shape up!"
    .byte 0x00
    .asciz "Ha ha ha ha!#kIt's a new year, $p00!#r#>0_061You didn't come to see me, so I came by instead!#rA new year, a new $P06!  You better watch out!#r#>0_062Because I'm taking everybody down this year!"
    .byte 0x00
    .asciz "Happy New Year, $p00.#r#>0_071...You don't look so good.  Your face is blue.#nIs something wrong?#r#>0_073What?#kYou have food stuck in your throat?#rHold on, $p00!#n#>2_010#n#>1_2003#r#>0_072Heh, that was close.#r#>0_071Not the best way to start a whole new 52 weeks.#kPerhaps a duel will raise your spirits."
    .asciz "This tension,#nthis excitement...#r#>0_072Thanks for another interesting duel so early in the year, $p00."
    .asciz "Help"
    .byte 0x00
    .asciz "Don't help"
    .byte 0x00
    .asciz "Help"
    .byte 0x00
    .asciz "Quit"
    .byte 0x00
    .asciz "...Goodbye, Duel Academy.#rBut this isn't the last you've seen of me.#k#>0_063I never give up!"
    .byte 0x00
    .asciz "(But that doesn't matter to me...)"
    .byte 0x00
    .asciz "Which is $P01's dorm?"
    .asciz "Slifer Red"
    .byte 0x00
    .asciz "Obelisk Red"
    .asciz "Sliver Red"
    .byte 0x00
    .asciz "What is $p09 always holding?"
    .byte 0x00
    .asciz "A cat"
    .asciz "A grudge"
    .byte 0x00
    .asciz "A pharaoh"
    .asciz "Who was the first person you met in this game?"
    .byte 0x00
    .asciz "Proctor"
    .asciz "Prompter"
    .byte 0x00
    .asciz "I totally want to be in this tourney!#r#>0_015The hero of $y0...#nThat'll be me!"
    .byte 0x00
    .asciz "This dorm's always been nice to me.#k#>0_152So it's time I pay back the favor."
    .byte 0x00
    .asciz "Congratulations, $p00!  You're the winner!#k#>0_111You almost had it, $p16."
    .asciz "I'm sorry, but I also want to be the representative.#rIf you want the honor, you must pry it from me!"
    .asciz "If I become the representative, everyone will want to join the \"$p18 Seance Crew!\"#r#>0_182\"$C2Jinzo$C1,\" lend me your power!"
    .asciz "If you want to be the representative, I won't stop you.#rYou have to make your own path as a duelist.#nDo you have the determination?"
    .asciz "If you want $y2 to win, then leave it to me!#r#>0_062You have zero attack points, slacker, so back off!"
    .asciz "A long long year...#kYou scholars have studied long and hard#kfor this very day.#rObelisk Blue.#kRa Yellow.#kSlifer Red.#rWhich is the best dorm in Duel Academy?#r#>0_082Ladies and gentlemen, it's time to find out!#kNo more waiting!#rThe first round of the \"Interdorm Duel\" will begin!#>2_035#r#e"
    .byte 0x00
    .asciz "Versus...#r#>0_082The representative of $Y, $p00!#>2_035#r#e"
    .byte 0x00
    .asciz "So you're $Y's representative.#kMeaning you are $Y's top duelist.#r#>0_042I'm looking forward to an honorable duel!#nBut I shall be number one!"
    .asciz "Yes, the hour is upon us...#kNow is the time we've all#nbeen waiting for!#rThe next duel will determine which dorm is the most elite in all of Duel Academy!#r#>0_082We will now begin the finals of the \"Duel Academy Festival: Interdorm Duel!\"#>2_035#rRepresenting $y2, here's $P07!"
    .byte 0x00
    .asciz "Heh...#kI'm surprised $p00 is the champion of $Y.#rYou've become an excellent duelist.#nMuch more powerful than before.#r#>0_071Let me test you to see if you're a true duelist!"
    .byte 0x00
    .asciz "This year's winner is $Y!"
    .asciz "Now, for the awards ceremony!#rWill you please do the honors, Chancellor Sheppard!"
    .byte 0x00
    .asciz "Representing $Y is $p00!#nStep up!#rThe Chancellor will present your award!"
    .asciz "Congratulations!#rNicely done!#n$P07!#r#>0_081The most elite dorm in all of Duel Academy has been decided.#rThe dorm is...#k#>0_082$y2!#>2_035#r#e"
    .byte 0x00
    .asciz "This year's winner is $y2!"
    .byte 0x00
    .asciz "Now then...#rThis ends the \"Duel Academy Festival: Interdorm Duel!\"#r#>0_082Goodbye!#nUntil next year!"
    .byte 0x00
    .asciz "Introducing first...#rRepresenting $y0... $P01!#>2_035#r#e"
    .byte 0x00
    .asciz "Versus...#r#>0_082The representative of $Y, $p00!#>2_035#r#e"
    .byte 0x00
    .asciz "The winner is $p00!#>2_035#r#e"
    .byte 0x00
    .asciz "Yes, the hour is upon us...#kNow is the time we've all#nbeen waiting for!#rThe next duel will determine which dorm is the most elite in all of Duel Academy!#r#>0_082We will now begin the finals of the \"Duel Academy Festival: Interdorm Duel!\"#>2_035#rRepresenting $y2, here's $P07!"
    .byte 0x00
    .asciz "Heh...#kI'm surprised $p00 is the champion of $Y.#rYou've become an excellent duelist.#nMuch more powerful than before.#r#>0_071Let me test you to see if you're a true duelist!"
    .byte 0x00
    .asciz "I'll see if $Y is a true duelist.#rI want a duel for the ages.  I expect nothing less."
    .byte 0x00
    .asciz "Congratulations!#rGood for you!#n$p00!#r#>0_081The best dorm in all of Duel Academy has been chosen!#rThe dorm is...#k#>0_082$Y!!!#>2_035#r#e"
    .asciz "This year's winner is $Y!"
    .asciz "Now, for the awards ceremony!#rWill you please do the honors, Chancellor Sheppard!"
    .byte 0x00
    .asciz "Representing $Y is $p00!#nStep up!#rThe Chancellor will present your award!"
    .asciz "The first duelist...#rrepresenting $y1, $p04!#>2_035#r#e"
    .byte 0x00
    .asciz "He will face...#rRepresenting $Y... $p00!#>2_035#r#e"
    .byte 0x00
    .asciz "So you're $Y's representative.#kMeaning you are $Y's top duelist.#r#>0_042I'm looking forward to an honorable duel!#nBut I shall be number one!"
    .asciz "The winner is $p00!#>2_035#r#e"
    .byte 0x00
    .asciz "Yes, the hour is upon us...#kNow is the time we've all#nbeen waiting for!#rThe next duel will determine which dorm is the most elite in all of Duel Academy!#r#>0_082We will now begin the finals of the \"Duel Academy Festival: Interdorm Duel!\"#>2_035#rRepresenting $y0, here's $P01!"
    .byte 0x00
    .asciz "Whoa, you're representing $Y?#kThat's sweet, $p00!#rNo matter what cards you have, I refuse to lose!#r#>0_012This is the \"Interdorm Duel!\"#rIt doesn't get any better than this!  Time for my heroes to shine!"
    .byte 0x00
    .asciz "Congratulations!#rGood for you!#n$p00!#r#>0_081The best dorm in all of Duel Academy has been chosen!#rThe dorm is...#k#>0_082$Y!!!#>2_035#r#e"
    .asciz "This year's winner is $Y!"
    .asciz "Now, for the awards ceremony!#rWill you please do the honors, Chancellor Sheppard!"
    .byte 0x00
    .asciz "Representing $Y is $p00!#nStep up!#rThe Chancellor will present your award!"
    .asciz "Oh my!#nToo bad, $p00!#rYour counterattack has been countered!#r#>0_082Sit there in the corner while the real duelists compete."
    .asciz "Congratulations!#rNicely done!#n$P01!#r#>0_081The most elite dorm in all of Duel Academy has been decided.#rThe dorm is...#k#>0_082$y0!#>2_035#r#e"
    .byte 0x00
    .asciz "This year's winner is $y0!"
    .byte 0x00
    .asciz "Now then...#rThis ends the \"Duel Academy Festival: Interdorm Duel!\"#r#>0_082Goodbye!#nUntil next year!"
    .byte 0x00
    .asciz "(I should say hi to the headmaster.)"
    .byte 0x00
    .asciz "I knew you would be the representative, $p00.#rI expected nothing less.#r#>0_043This duel will determine which dorm is the best in all of Duel Academy!#kVictory will be mine!#n$p00!"
    .asciz "Congratulations, $p00!#kCongratulations, $Y!#rI am proud to have you as my students.#r#>0_311Work hard to live up to this honor!"
    .byte 0x00
    .asciz "Whoa, you're representing $Y?#kThat's sweet, $p00!#rNo matter what cards you have, I refuse to lose!#r#>0_012This is the \"Interdorm Duel!\"#rIt doesn't get any better than this!  Time for my heroes to shine!"
    .byte 0x00
    .asciz "Congratulations, $p00!#kCongratulations, $Y!#rI am proud to have you as my students.#r#>0_311Work hard to live up to this honor!"
    .byte 0x00
    .asciz "I knew you would be the representative, $p00.#rI expected nothing less.#r#>0_043This duel will determine which dorm is the best in all of Duel Academy!#kVictory will be mine!#n$p00!"
    .asciz "Go home together"
    .byte 0x00
    .asciz "Go home alone"
    .asciz "Go home together"
    .byte 0x00
    .asciz "Go home alone"
    .asciz "Hello kids!#nSorry to keep you waiting!#rI'm accepting entrants#rfor Duel Academy's longest-running tradition...#n\"The Choco-Duel Jamboree!\"#rWhoever wants to participate, step right up!"
    .byte 0x00
    .asciz "Will you enter?"
    .asciz "Okay!#k#>0_331I have you registered,#n$p00! $t#r#>0_332That fills up all the open slots, so registration is over!#rEntrants, gather around the arena!"
    .asciz "Oh, you're not entering, $p00?#r#>0_332Then I'll give you my homemade chocolate.  $t"
    .byte 0x00
    .asciz "Received \"$C3Sadie Chocolate$C1!\""
    .asciz "...Just kidding!  $t"
    .byte 0x00
    .asciz "...She was kidding!"
    .asciz "That fills up all the open slots, so registration is over!#r#>0_331Entrants, gather around the arena!#r#>0_331"
    .byte 0x00
    .asciz "That fills up all the open slots, so registration is over!#rIf you're not competing, make sure you don't bother the#nparticipants!$t"
    .byte 0x00
    .asciz "Alright everybody.#nLet me explain the rules.$t#r#>0_331This tournament is held at Duel Academy every Valentine's Day.#kCall it a custom or a tradition.$t#rThere's three rounds: The first, second and final round!#rThe one lucky enough to make it all the way through will duel this year's queen.$t#rWho's the queen?  It's a secret until she makes her grand entrance!#r#>0_332If you defeat the queen, you'll get an awesome prize!#rThe queen will personally present you a super-special exotic chocolate worth $C310,000 DP$C1!#rHow can you not enter!#r#>0_331By the way, in this tournament, $C3no ties $C1allowed!#k#>0_331Like true warriors battling for the queen's hand, you will duel to the finish!#rThat's it with the rules!#nWhat will you do?"
    .byte 0x00
    .asciz "Will you enter?"
    .asciz "Ladies and gentlemen!#nLet the party begin!#rStart the \"Duel Academy Choco-Duel Jamboree!\""
    .byte 0x00
    .asciz "The first battle is...#r#>0_082$p00 versus %ENEMY%!"
    .asciz "#n#>0_001"
    .asciz "The first battle is...#r#>0_082$p00 versus $P02!!"
    .asciz "I wonder who this year's queen is.#rIs it $p05?#kOr can it be Professor $p10?"
    .asciz "#n#>0_001"
    .asciz "The first battle is...#r#>0_082$p00 versus $P14!!"
    .asciz "W-Why are you looking at me like that!#kYou think it's weird that I entered?#rAre you dissing me because I'm small!"
    .asciz "#n#>0_001"
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Oh my oh my oh my!#kCongratulations, $P02!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P05!"
    .byte 0x00
    .asciz "Here's your chocolate prize.#rI can't believe you were so fired up over this.#r#>0_052Guys...#nYou're too weird."
    .byte 0x00
    .asciz "I-I'm so happy!#rThis is the happiest day of my life!"
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Oh my oh my oh my!#kCongratulations, $P14!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P19!"
    .byte 0x00
    .asciz "Yes, the tension's getting thicker and thicker!#r#>0_081Let's begin the second round!"
    .asciz "The fight card for the second round is...#k#>0_082$p00 versus $P03!#>2_035#r#e"
    .byte 0x00
    .asciz "Lishus.#nIf I win the tournament, I'll get chocolate from the queen.#kIt's no grilled cheese sandwich, but it's still nice.#rLishus!"
    .byte 0x00, 0x00
    .byte 0x00
    .asciz "Ahem.#nWith that, we close the chapter on this tournament!#r#>0_082Students!#nI'm looking forward to next year!#rGoodbye!"
    .asciz "The fight card for the second round is...#k#>0_082$p00 versus $P17!#>2_035#r#e"
    .byte 0x00
    .asciz "Heart of woman mysterious.#rMysterious like duel.#r#>0_172Me solve mystery."
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Ha ha ha!  Great!#nThis is proceeding smoothly!#r#>0_081Now's the time for the finals!"
    .byte 0x00
    .asciz "No thank you.#r#>0_041I decided that I will only accept the chocolate when I become the#ktop duelist in the school.#n#>0_041"
    .byte 0x00
    .asciz "Come forth!#nThe elite duelists of Duel Academy!#r#>0_082$p00!#kAnd $P01!#>2_035#r#e"
    .byte 0x00
    .asciz "I don't really know what's going on, but I get to duel a bunch of people?#r#>0_012Sweet!"
    .byte 0x00
    .asciz "Come forth!#nThe elite duelists of Duel Academy!#r#>0_082$p00!#kAnd $P04!#>2_035#r#e"
    .byte 0x00
    .asciz "Chocolate?#k#>0_043I have no interest in chocolate!#rI only entered because it allows me to duel a variety of individuals!"
    .byte 0x00
    .asciz "Come forth!#nThe elite duelists of Duel Academy!#r#>0_082$p00!#kAnd $P06!#>2_035#r#e"
    .byte 0x00
    .asciz "You slackers are trying to take the queen's chocolate?#r#>0_063Know your place!#kThat chocolate is mine!#nOnly I can have it!"
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Impressive!#r#>0_081$p00 now has the right to duel the queen!"
    .asciz "Everyone, gather around!#kIt's the moment you've been waiting for!  The queen's entrance!#r#>0_081This year's queen is..."
    .asciz "$P05!"
    .asciz "Come this way!"
    .byte 0x00
    .asciz "$P12!"
    .asciz "Come this way!"
    .byte 0x00
    .asciz "$P13!"
    .asciz "Come this way!"
    .byte 0x00
    .asciz "All these men are fighting over me.#r#>0_132Sigh...#nWhy must I be blessed with so much beauty!"
    .asciz "Today is March 14, $C3Reverse Valentine's Day$C1."
    .asciz "But since no one gave me chocolate, it doesn't matter."
    .byte 0x00
    .asciz "You require 1 Level 4-or-above Monster Card that is not in your Deck.#rIs that OK?"
    .byte 0x00
    .asciz "Give"
    .byte 0x00
    .asciz "Don't give"
    .byte 0x00
    .asciz "#n"
    .byte 0x00
    .asciz "Select 1 Level 4-or-above Monster Card to give as a present."
    .byte 0x00
    .asciz "You do not have a Level 4-or-above Monster Card that is not in your Deck."
    .asciz "What's up, $p00?#kYou wanted to see me about something?"
    .asciz "Give?"
    .asciz "You're giving this card to me?#rOh yeah, today's Reverse Valentine's Day.#k#>0_052Thank you.  I'll treasure it!"
    .asciz "You're weird...#kI have somewhere to go.#r#>0_053If there's nothing else, see ya."
    .asciz "Hey, you're here!#kYou're going to give me chocolate, aren't you?#nI'm right, ain't I!#r#>0_122Shucks, you didn't have to go through all the trouble."
    .asciz "Give?"
    .asciz "Huh, really?#nYou're really giving me such a precious card?#rI-I didn't think you were...#r#>0_122Next time, I'll give you gourmet chocolate!"
    .asciz "You're not giving me anything?  You loser!"
    .byte 0x00
    .asciz "Hee hee, it's been a month since the chocolate duel.#r#>0_132I've been waiting and waiting and waiting and waiting some more for this day to come!"
    .byte 0x00
    .asciz "Give?"
    .asciz "My!  This card is for me?#k$p00, you're so...#r#>0_132I'm ecstatic!"
    .asciz "What!#kNothing?  Nothing at all?#r#>0_135$p00, I thought you were a good guy.#nI was totally wrong."
    .asciz "Hello, $p00.#r#>0_102Are you thinking back to Valentine's Day?"
    .byte 0x00
    .asciz "Give?"
    .asciz "Thanks a bunch!#k#>0_101I'll treasure this!"
    .asciz "It's okay.  Don't worry about it.#r#>0_101Good luck in next year's tournament."
    .byte 0x00
    .asciz "What is it, $p00?#nYou're unusually silent.#rOh, I know!#nYou're paying me back for Valentine's Day!"
    .byte 0x00
    .asciz "Give?"
    .asciz "$p00...#kThank you!#r#>0_192This is the greatest card I've ever received!"
    .asciz "Hee hee, it's fine!#kIt's not like I wanted anything in return.#r#>0_193Really, I didn't.  Maybe next year."
    .asciz "Chancellor Sheppard"
    .asciz "Who can you request a duel with via mail?"
    .asciz "Sadie"
    .asciz "Bastion"
    .asciz "Dorothy"
    .asciz "How much hair does $P31 have?"
    .asciz "0 strands"
    .asciz "3 strands"
    .asciz "573 strands"
    .asciz "Who is $p02's brother?"
    .byte 0x00
    .asciz "Zane"
    .byte 0x00
    .asciz "Jaden"
    .asciz "Jagger"
    .byte 0x00
    .asciz "What is $p01's favorite monster?"
    .byte 0x00
    .asciz "Kuriboh"
    .asciz "Winged Kuriboh"
    .byte 0x00
    .asciz "Dorothy"
    .asciz "The title of this game is \"Yu-Gi-Oh! GX...\""
    .asciz "Duel Academy"
    .byte 0x00
    .asciz "Dual Academy"
    .byte 0x00
    .asciz "Duel Arcade"
    .asciz "What do you hang out to dry on a sunny day?"
    .asciz "Deck"
    .byte 0x00
    .asciz "Blankets"
    .byte 0x00
    .asciz "Dorothy"
    .asciz "Ha ha, that's all I need to know.#r#>0_212Thanks, $p00.#nI appreciate it."
    .asciz "See ya!"
    .asciz "That's right"
    .byte 0x00
    .asciz "That's wrong"
    .byte 0x00
    .asciz "Actually..."
    .asciz "Not really..."
    .asciz "Let's go home together"
    .byte 0x00
    .asciz "Where are you going?"
    .byte 0x00
    .asciz "I'll treat you to a Duel Sandwich."
    .byte 0x00
    .asciz "Let's go home together"
    .byte 0x00
    .asciz "Not really..."
    .asciz "Waiting for Zane"
    .byte 0x00
    .asciz "Waiting for tomorrow"
    .byte 0x00
    .asciz "Participate"
    .asciz "Don't participate"
    .asciz "Listen to explanation"
    .asciz "Participate"
    .asciz "Don't participate"
    .asciz "Ask again"
    .asciz "Huh?#nHow strange.#rI've never seen her before in this school."
    .byte 0x00
    .asciz "Oh no!  I hope my cover isn't blown!#r#>0_192Here's your prize.  Your chocolate.#kOkay, are we done?  Okay, bye!"
    .byte 0x00
    .asciz "See that!#nThe ladies love me!"
    .byte 0x00
    .asciz "The fight card for the second round is...#k#>0_082$p00 versus $P16!#>2_035#r#e"
    .byte 0x00
    .asciz "Excellent.#rOnly a duelist who believes in the heart of the cards will win the chocolate!"
    .asciz "Oh my oh my oh my!#kCongratulations, $P03!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P10!"
    .byte 0x00
    .asciz "Nicely done!#nYou're the champ, champ!#rGood luck again next year!"
    .byte 0x00
    .asciz "I went from flunking to winning the chocolate!#rAll I need is a grilled cheese sandwich and I'm in heaven!"
    .byte 0x00
    .asciz "Oh my oh my oh my!#kCongratulations, $P17!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P13!"
    .byte 0x00
    .asciz "Way cool!#kHere's your chocolate!  Don't eat it all at once!#r#>0_132Unless you want to!"
    .byte 0x00
    .asciz "Sniff...#kI...I...#rMe hungry for chocolate.  That why me enter tourney!#r#>0_172Me happy!"
    .byte 0x00
    .asciz "Oh my oh my oh my!#kCongratulations, $P16!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P12!"
    .byte 0x00
    .asciz "Here.  Take your chocolate.#r#>0_123But don't get any weird ideas.#kJust take it!"
    .asciz "Incredible...#nThis legendary chocolate is in my hands!#rI've been yearning for this all my life!"
    .asciz "Oh my oh my oh my!#kCongratulations, $P01!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P19!"
    .byte 0x00
    .asciz "Huh?#nHow strange.#rI've never seen her before in this school."
    .byte 0x00
    .asciz "Oh no!  I hope my cover isn't blown!#r#>0_192Here's your prize.  Your chocolate.#kOkay, are we done?  Okay, bye!"
    .byte 0x00
    .asciz "That's game!#rNot only did I get to duel, but I also got chocolate!  Sweet, literally!"
    .byte 0x00
    .asciz "Ha ha ha!#nTooooo bad,#n$p00.#r#>0_081Go sit in the corner, loser.  Scoot scoot - you're in the way!#r#>0_082Let's keep this tournament going!#nWho's next?"
    .asciz "Then..."
    .asciz "Oh my oh my oh my!#kCongratulations, $P04!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P05!"
    .byte 0x00
    .asciz "Here's your chocolate prize.#rI can't believe you were so fired up over this.#r#>0_052Guys...#nYou're too weird."
    .byte 0x00
    .asciz "No thank you.#rI decided that I will only accept the chocolate when I become the top duelist in the school."
    .asciz "Oh my oh my oh my!#kCongratulations, $P06!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen, $P13!"
    .byte 0x00
    .asciz "Way cool!#kHere's your chocolate!  Don't eat it all at once!#r#>0_132Unless you want to!"
    .byte 0x00
    .asciz "What's wrong, guys?#nDid you want the chocolate?#r#>0_062Ha ha ha ha ha!#nDo you want a taste?#kToo bad!  All you get is the taste of defeat!"
    .asciz "Sheesh...#kWho thought up of this silly event?#rLet's end it!"
    .asciz "Ta daa!#kI'm this year's queen!#r#>0_123......What?#nYou have a problem with that!?"
    .asciz "$P10!"
    .asciz "Come this way!"
    .byte 0x00
    .asciz "Sorry.#nI'm the queen this year.#r#>0_102I know you would rather get chocolate from someone your age."
    .asciz "$P19!"
    .asciz "Come this way!"
    .byte 0x00
    .asciz "I knew.#nI knew in my heart that you would win, $p00.#r#>0_192The grand prize... is my love!"
    .byte 0x00
    .asciz "Ha ha ha ha ha!#kToo bad, #n$p00!#r#>0_081Too bad.#kThere will be no present from the queen this year!"
    .byte 0x00
    .asciz "Oh my oh my oh my!#kCongratulations, $p00!#r#>0_081As winner of the \"Duel Academy Choco-Duel Jamboree\"...#r#>0_082You get your special present from this year's queen!#>2_035#r#e"
    .asciz "Here's your chocolate prize.#rI can't believe you were so fired up over this.#r#>0_052Guys...#nYou're too weird."
    .byte 0x00
    .asciz "Here.  Take your chocolate.#r#>0_123But don't get any weird ideas.#kJust take it!"
    .asciz "Way cool!#kHere's your chocolate!  Don't eat it all at once!#r#>0_132Unless you want to!"
    .byte 0x00
    .asciz "Nicely done!#nYou're the champ, champ!#rGood luck again next year!"
    .byte 0x00
    .asciz "Huh?#nHow strange.#rI've never seen her before in this school."
    .byte 0x00
    .asciz "Oh no!  I hope my cover isn't blown!#r#>0_192Here's your prize.  Your chocolate.#kOkay, are we done?  Okay, bye!"
    .byte 0x00
    .asciz "Ahem!#nThe tournament has now concluded!#r#>0_082Students, teachers and fans!#nI'm looking forward to next year!#rGood bye!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "There are no draws in this tournament!#rDuel again!"
    .asciz "Will you give a gift for the chocolate?"
    .asciz "Congratulations, $p00!#kCongratulations, $Y!#rI am proud to have you as my students.#r#>0_311Work hard to live up to this honor!"
    .byte 0x00
    .asciz "This is the perfect Deck that I've been yearning for!#rI've watched videos of $C4Yugi Muto's$C1 duels countless times!#rI can recreate his strategies perfectly!"
    .byte 0x00
    .asciz "(......!?)"
    .byte 0x00
    .asciz "It's you, $p00.#rPerfect timing!#nI was yearning to test this Deck.#rIf I lose, I promise to give this Deck back.#r#>0_162Is your Deck ready?#kThen let's begin!  It's time to duel!"
    .byte 0x00
    .asciz "Gave @2 %s @7 card as a present."
