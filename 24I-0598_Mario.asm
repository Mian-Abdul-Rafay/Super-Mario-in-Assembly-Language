INCLUDE Irvine32.inc
INCLUDELIB winmm.lib

; Windows Multimedia API prototypes
PlaySoundA PROTO,
    pszSound:PTR BYTE,
    hmod:DWORD,
    fdwSound:DWORD

mciSendStringA PROTO,
    lpszCommand:PTR BYTE,
    lpszReturnString:PTR BYTE,
    cchReturn:DWORD,
    hwndCallback:DWORD

; PlaySound flags
SND_ASYNC EQU 0001h        
SND_FILENAME EQU 20000h     
SND_LOOP EQU 0008h         
SND_NOSTOP EQU 0010h        
SND_SYNC EQU 0000h         

.data

game_width EQU 80
game_height EQU 30

game_over_flag BYTE 0     ; 0 = playing, 1 = game over
level_complete_choice BYTE 0    ; 0 = none, 1 = level 2, 2 = main menu
shell_combo_counter BYTE 0      ; Tracks consecutive shell kills for scoring

ground BYTE "------------------------------------------------------------------------------------------------------------------------",0
starsLine BYTE "------------------------------------------------------------------------------------------------------------------------",0

num_of_clouds BYTE 4
cloud_x_positions BYTE 15, 45, 75, 105
cloud_y_positions BYTE 3, 5, 4, 6

num_of_bushes BYTE 5
bush_x_positions BYTE 25, 50, 80, 100, 115
bush_y_positions BYTE 25, 25, 25, 25, 25  

cloudChar1 BYTE "  ",0
cloudChar2 BYTE " 00 ",0
cloudChar3 BYTE "0000",0

bushChar1 BYTE " /0\ ",0
bushChar2 BYTE "/000\",0

hud_mario BYTE "MARIO",0
hud_coins_label BYTE "COINS",0
hud_time_label BYTE "TIME",0
worldLabel BYTE "WORLD 1-1",0

strScore BYTE "Your score is: ",0
score DWORD 0

; player pos
xPos BYTE 20
yPos BYTE 20

inputChar BYTE ?

game_title BYTE "********** SUPER MARIO GAME **********",0
start_mssg BYTE "1. START",0
instruction_mssg BYTE "2. Instructions",0
highscore_mssg BYTE "3. High Scores",0
exit_mssg BYTE "4. Exit",0
input_mssg BYTE "Select an option: ",0
instruction_title BYTE "INSTRUCTIONS",0
instruction_line1 BYTE "W = Jump",0
instruction_line2 BYTE "A = Move Left",0
instruction_line3 BYTE "D = Move Right",0
instruction_line4 BYTE "X = Exit Game",0
instruction_return BYTE "Press any key to return to menu...",0

splash1 BYTE "                                     _____  _    _  ____   ______  _____    ",0
splash2 BYTE "                                    / ___/ | |  | ||  _  \|   ___||  __ \   ",0  
splash3 BYTE "                                   / /__   | |  | || |_) /|  |__  | |__) |  ",0
splash4 BYTE "                                   \____ \ | |  | ||  __/ |   __| |  _  /   ",0
splash5 BYTE "                                    ___/ / | |__| || |    |  |___ | | \ \   ",0
splash6 BYTE "                                   /____/   \____/ |_|    |______||_|  |_\  ",0

splash7 BYTE  "                                  __  __      _       _____   _____   ____   ",0
splash8 BYTE  "                                 |  \/  |    / \     |  __ \ |_   _| / __ \  ",0
splash9 BYTE  "                                 | \  / |   /   \    | |__) |  | |  | |  | | ",0
splash10 BYTE "                                 | |\/| |  /  _  \   |  _  /   | |  | |  | | ",0
splash11 BYTE "                                 | |  | | /  ___  \  | | \ \  _| |_ | |__| | ",0
splash12 BYTE "                                 | |  | |/__/   \__\ |_|  \_\|_____| \____/  ",0

splash13 BYTE "                                        ____   _____    ____    _____  ",0
splash14 BYTE "                                       |  _ \ |  __ \  / __ \  / ___/  ",0
splash15 BYTE "                                       | |_) || |__) || |  | |/ /__    ",0
splash16 BYTE "                                       |  _ < |  _  / | |  | |\____ \  ",0
splash17 BYTE "                                       | |_) || | \ \ | |__| | ___/ /  ",0
splash18 BYTE "                                       |____/ |_|  |_\ \____/ /____/   ",0

splash_title BYTE "                                      Mian Abdul Rafay - 24i-0598",0
splash_prompt BYTE "                                           Press ENTER to continue...",0

splash_title_top    BYTE "                               ==============================================",0
splash_title_bottom BYTE "                               ==============================================",0

level_title BYTE "********** SELECT YOUR LEVEL **********",0
level1_mssg BYTE "1. Grassland Adventure (World 1-1)",0
level2_mssg BYTE "2. Sky High Platforms (World 1-2)",0
level_input BYTE "Select a level: ",0

esc_hint BYTE "Press ESC to return to Main Menu",0

coins BYTE 0
timeLeft WORD 60
frameCounter BYTE 0
lives BYTE 3

grassRow BYTE "========================================================================================================================",0
dirtRow  BYTE "------------------------------------------------------------------------------------------------------------------------",0

platform_1X BYTE 10
platform_1Y BYTE 20
platform_1_length BYTE 17

platform_2X BYTE 50
platform_2Y BYTE 20
platform_2_length BYTE 18

platform_3X BYTE 20
platform_3Y BYTE 15
platform_3_length BYTE 16

platform_4X BYTE 60
platform_4Y BYTE 15
platform_4_length BYTE 16

platform_5X BYTE 30
platform_5Y BYTE 10
platform_5_length BYTE 15

platform_6X BYTE 70
platform_6Y BYTE 10
platform_6_length BYTE 15

platformChar BYTE "=",0

goomba1X BYTE 30
goomba1Y BYTE 25
goomba1_direction SBYTE 1        ; 1 = right, -1 = left

goomba2X BYTE 60
goomba2Y BYTE 25
goomba2_direction SBYTE 1

goomba3X BYTE 90
goomba3Y BYTE 25
goomba3_direction SBYTE 1

goombaSpeed BYTE 1
goombaChar BYTE "G",0
goombaFrameCounter BYTE 0  ;counter to slow down goomba movement

goomba1_alive BYTE 1  ; 1 = alive, 0 = dead
goomba2_alive BYTE 1
goomba3_alive BYTE 1

koopa1X BYTE 45
koopa1Y BYTE 25
koopa1Dir SBYTE 1
koopa1State BYTE 1      ; 1 = walking, 0 = shell
koopa1Alive BYTE 1

koopa2X BYTE 75
koopa2Y BYTE 25
koopa2Dir SBYTE 1
koopa2State BYTE 1
koopa2Alive BYTE 1

koopa3X BYTE 105
koopa3Y BYTE 25
koopa3Dir SBYTE 1
koopa3State BYTE 1
koopa3Alive BYTE 1

shell1Active BYTE 0      ;1 = shell sliding, 0 = inactive
shell1X BYTE 0
shell1Y BYTE 0
shell1_direction SBYTE 0        ;1 = right, -1 = left
shell1_speed BYTE 3     

shell2Active BYTE 0
shell2X BYTE 0
shell2Y BYTE 0
shell2_direction SBYTE 0

shell3Active BYTE 0
shell3X BYTE 0
shell3Y BYTE 0
shell3_direction SBYTE 0

koopaChar BYTE "K",0
shellChar BYTE "S",0
koopaFrameCounter BYTE 0

startXPos BYTE 2
startYPos BYTE 25

isJumping BYTE 0
verticalSpeed SBYTE 0
gravity SBYTE 1

numCoins BYTE 10  
coinXPositions BYTE 25, 45, 65, 85, 22, 62, 32, 72, 95, 52 
coinYPositions BYTE 23, 19, 19, 20, 14, 14, 9, 9, 20, 19 
coinCollected BYTE 10 DUP(0)        ; 0 = not collected, 1 = collected
coinChar BYTE "$",0

numMysteryBlocks BYTE 5 
mysteryBlockXPos BYTE 15, 45, 28, 80, 55
mysteryBlockYPos BYTE 12, 17, 7, 17, 12 
mysteryBlockHit BYTE 5 DUP(0)      ; 0 = active, 1 = hit
mysteryBlockType BYTE 0, 1, 1, 1, 0  ; 0 = coin, 1 = powerup
mysteryBlockChar BYTE "?",0
emptyBlockChar BYTE "X",0

mushroomActive BYTE 0           ; 1 = mushroom is spawned and moving
mushroomX BYTE 0
mushroomY BYTE 0
mushroomDir SBYTE 1             ; 1 = right, -1 = left
mushroomSpeed BYTE 1
mushroomChar BYTE "SM",0
mushroomFrameCounter BYTE 0

starActive BYTE 0               ; 1 = star is spawned and moving
starX BYTE 0
starY BYTE 0
starDir SBYTE 1                 ; 1 = right, -1 = left
starSpeed BYTE 1
starChar BYTE "**",0
starFrameCounter BYTE 0

marioStarMode BYTE 0            ; 0 = normal, 1 = star mode
starTimeLeft BYTE 0           
starColorCounter BYTE 0         ; For color cycling effect
marioStarBlock BYTE 0           ; random block chosen

hud_star_label BYTE "STAR",0

fireFlowerActive BYTE 0         ; 1 = flower is spawned
fireFlowerX BYTE 0
fireFlowerY BYTE 0
fireFlowerFrameCounter BYTE 0
fireFlowerChar BYTE "FF",0

marioFireMode BYTE 0            ; 0 = normal/super, 1 = fire mode
fireballsLeft BYTE 0           
fireFlowerBlock BYTE 0          ; random block chosen

fireball1Active BYTE 0          
fireball1X BYTE 0
fireball1Y BYTE 0
fireball1Dir SBYTE 1            ; 1 = right, -1 = left
fireball1Speed BYTE 3        

fireball2Active BYTE 0
fireball2X BYTE 0
fireball2Y BYTE 0
fireball2Dir SBYTE 1
fireball2Speed BYTE 3

fireballChar BYTE "F",0

hud_fireball_label BYTE "FIRE",0


marioState BYTE 0               ; 0 = small, 1 = super
marioPowerupBlock BYTE 0        ; random chosen block

numPipes BYTE 4                     
pipeXPositions BYTE 35, 70, 95, 110  
pipeHeights BYTE 5, 3, 4, 6        
pipeWidth BYTE 3                 

pipeTopChar BYTE 219,0           
pipeBodyChar BYTE 219,0          

gameOverSplash1 BYTE "   _____          __  __  ______    ____  __         __  ______  _____  ",0
gameOverSplash2 BYTE "  / ____|   /\   |  \/  ||  ____|  / __ \ \ \       / / |  ____||  __ \ ",0
gameOverSplash3 BYTE " | |  __   /  \  | \  / || |__    | |  | | \ \     / /  | |__   | |__) |",0
gameOverSplash4 BYTE " | | |_ | / /\ \ | |\/| ||  __|   | |  | |  \ \   / /   |  __|  |  _  / ",0
gameOverSplash5 BYTE " | |__| |/ ____ \| |  | || |____  | |__| |   \ \_/ /    | |____ | | \ \ ",0
gameOverSplash6 BYTE "  \_____/_/    \_\_|  |_||______|  \____/     \___/     |______||_|  \_\",0

hud_lives_label BYTE "LIVES",0

poleX BYTE 118            
poleHeight BYTE 10      
poleChar BYTE 219,0        
flagChar BYTE ">",0        

levelComplete BYTE 0        ; 0 = not complete, 1 = complete

levelCompleteSplash1 BYTE "  _       ______ __         __  ______  _       ",0
levelCompleteSplash2 BYTE " | |     |  ____|\ \       / / |  ____|| |      ",0
levelCompleteSplash3 BYTE " | |     | |__    \ \     / /  | |__   | |      ",0
levelCompleteSplash4 BYTE " | |     |  __|    \ \   / /   |  __|  | |      ",0
levelCompleteSplash5 BYTE " | |____ | |____    \ \_/ /    | |____ | |____  ",0
levelCompleteSplash6 BYTE " |______||______|    \___/     |______||______|",0

levelCompleteSplash7 BYTE "   _____   ____   __  __  _____   _       ______  _______  ______ ",0
levelCompleteSplash8 BYTE "  / ____| / __ \ |  \/  ||  __ \ | |     |  ____||__   __||  ____|",0
levelCompleteSplash9 BYTE " | |     | |  | || |\/| || |__) || |     | |__      | |   | |__   ",0
levelCompleteSplash10 BYTE "| |     | |  | || |  | ||  ___/ | |     |  __|     | |   |  __|  ",0
levelCompleteSplash11 BYTE "| |____ | |__| || |  | || |     | |____ | |____    | |   | |____ ",0
levelCompleteSplash12 BYTE " \_____| \____/ |_|  |_||_|     |______||______|   |_|   |______|",0

levelCompleteMsg1 BYTE "Press 1 to continue to Level 2",0
levelCompleteMsg2 BYTE "Press ENTER to return to Main Menu",0

congratsMsg BYTE "Congratulations!",0
yourScoreMsg BYTE "Your Score: ",0

timeBonusPoints DWORD 0     
fireworksBonusPoints WORD 0  
flagpolePoints WORD 0      

timeLeftMsg BYTE "Time Remaining: ",0
timeBonusMsg BYTE "Time Bonus: ",0
secondsMsg BYTE " seconds",0
fireworksMsg BYTE "Fireworks Bonus: ",0
flagpoleMsg BYTE "Flagpole Bonus: ",0
totalBonusMsg BYTE "Total Bonus: ",0

gamePaused BYTE 0             ; 0 = not paused, 1 = paused

pauseSplash1 BYTE "  _____     _      _    _   _____  ______  ",0
pauseSplash2 BYTE " |  __ \   / \    | |  | | / ____||  ____| ",0
pauseSplash3 BYTE " | |__) | /   \   | |  | || (___  | |__    ",0
pauseSplash4 BYTE " |  ___/ / / \ \  | |  | | \___ \ |  __|   ",0
pauseSplash5 BYTE " | |    / _____ \ | |__| | ____) || |____  ",0
pauseSplash6 BYTE " |_|   /_/     \_\ \____/ |_____/ |______| ",0

pauseTitle BYTE "========== GAME PAUSED ==========",0
pauseResume BYTE "1. Resume Game",0
pauseExit BYTE "2. Exit to Main Menu",0
pausePrompt BYTE "Select an option: ",0

playerName BYTE 50 DUP(0)          
namePrompt BYTE "Enter your name (max 20 characters): ",0
highScoreFile BYTE "highscores.txt",0
fileHandle HANDLE ?

tempScoreName BYTE 21 DUP(0)      
tempScoreValue DWORD 0

highScoreNames BYTE 5 DUP(21 DUP(0))  
highScoreValues DWORD 5 DUP(0)      

highScoreTitle BYTE "********** HIGH SCORES **********",0
highScoreRank1 BYTE "1. ",0
highScoreRank2 BYTE "2. ",0
highScoreRank3 BYTE "3. ",0
highScoreRank4 BYTE "4. ",0
highScoreRank5 BYTE "5. ",0
highScoreDash BYTE " - ",0
highScoreReturn BYTE "Press any key to return to menu...",0

tempBuffer BYTE 100 DUP(0)          ; Temporary buffer for file operation
bytesRead DWORD ?

soundEnabled BYTE 1     ; 1 = sound on, 0 = sound off

sfx_jump BYTE "sfx_jump.wav",0
sfx_coin BYTE "sfx_coin.wav",0
sfx_powerup BYTE "sfx_powerup.wav",0
sfx_enemy BYTE "sfx_enemy.wav",0
sfx_block_break BYTE "sfx_block_break.wav",0
sfx_flagpole BYTE "sfx_flagpole.wav",0
sfx_victory BYTE "sfx_victory.wav",0
sfx_gameover BYTE "sfx_gameover.wav",0
secret BYTE "secret.wav",0

bgm_title BYTE "bgm_title.wav",0
bgm_level1 BYTE "bgm_level1.wav",0

mciOpenTitle    BYTE 'open "bgm_title.wav" type mpegvideo alias bgm_title',0
mciPlayTitle    BYTE 'play bgm_title repeat',0
mciStopTitle    BYTE 'stop bgm_title',0
mciCloseTitle   BYTE 'close bgm_title',0

mciOpenLevel1   BYTE 'open "bgm_level1.wav" type mpegvideo alias bgm_level1',0
mciPlayLevel1   BYTE 'play bgm_level1 repeat',0
mciStopLevel1   BYTE 'stop bgm_level1',0
mciCloseLevel1  BYTE 'close bgm_level1',0

mciStopAll      BYTE 'stop all',0
mciCloseAll     BYTE 'close all',0

mciReturnString BYTE 128 DUP(0)  ; Buffer for MCI commands

sfx_coin_do BYTE "sfx_coin.wav",0
sfx_coin_re BYTE "sfx_coin.wav",0
sfx_coin_mi BYTE "sfx_coin.wav",0
sfx_coin_fa BYTE "sfx_coin.wav",0
sfx_coin_so BYTE "sfx_coin.wav",0

coin_magnet_active BYTE 0
coin_magnet_time_left BYTE 0
coin_magnet_frame_counter BYTE 0
coin_sound_index BYTE 0

hud_magnet_label BYTE "MAGNET",0

ultra_blast_powerup_spawned BYTE 0
ultra_blast_powerup_active BYTE 0
ultra_blast_powerup_x BYTE 60
ultra_blast_powerup_y BYTE 0
ultra_blast_powerup_collected BYTE 0

blast_animation_active BYTE 0
blast_animation_counter BYTE 0
blast_frame_counter BYTE 0

sfx_ultra_spawn BYTE "sfx_powerup.wav",0
sfx_ultra_collect BYTE "sfx_flagpole.wav",0
sfx_blast BYTE "sfx_victory.wav",0

ultra_blast_char BYTE "UB",0
hud_ultra_label BYTE "ULTRA READY!",0

score_threshold_reached BYTE 0

current_level BYTE 1

level2_num_towers BYTE 8
level2_tower_x BYTE 0, 15, 28, 45, 60, 75, 90, 105
level2_tower_width BYTE 12, 10, 14, 12, 11, 13, 12, 14
level2_tower_height BYTE 10, 8, 12, 9, 11, 7, 10, 13

level2_num_ceiling_blocks BYTE 10
level2_ceiling_x BYTE 0, 12, 25, 38, 50, 63, 76, 88, 100, 110
level2_ceiling_width BYTE 12, 13, 13, 12, 13, 13, 12, 12, 10, 10
level2_ceiling_height BYTE 5, 7, 6, 8, 5, 7, 6, 5, 7, 6

level2_castle_block BYTE 219, 0


level2_goomba1X BYTE 5
level2_goomba1Y BYTE 18
level2_goomba1_direction SBYTE 1
level2_goomba1_alive BYTE 1
level2_goomba1_tower BYTE 1
level2_goomba1_min_x BYTE 0
level2_goomba1_max_x BYTE 12

level2_goomba2X BYTE 60
level2_goomba2Y BYTE 18
level2_goomba2_direction SBYTE 1
level2_goomba2_alive BYTE 1
level2_goomba2_tower BYTE 4
level2_goomba2_min_x BYTE 60
level2_goomba2_max_x BYTE 71

level2_koopa1X BYTE 28
level2_koopa1Y BYTE 18
level2_koopa1Dir SBYTE 1
level2_koopa1State BYTE 1
level2_koopa1Alive BYTE 1
level2_koopa1_tower BYTE 2
level2_koopa1_min_x BYTE 15
level2_koopa1_max_x BYTE 28

level2_koopa2X BYTE 90
level2_koopa2Y BYTE 18
level2_koopa2Dir SBYTE 1
level2_koopa2State BYTE 1
level2_koopa2Alive BYTE 1
level2_koopa2_tower BYTE 6
level2_koopa2_min_x BYTE 90
level2_koopa2_max_x BYTE 102

level2_mystery1X BYTE 8
level2_mystery1Y BYTE 15
level2_mystery2X BYTE 23
level2_mystery2Y BYTE 15
level2_mystery3X BYTE 38
level2_mystery3Y BYTE 15
level2_mystery4X BYTE 53
level2_mystery4Y BYTE 15
level2_mystery5X BYTE 68
level2_mystery5Y BYTE 15
level2_mystery6X BYTE 83
level2_mystery6Y BYTE 15

level2_mysteryHit BYTE 6 DUP(0)

bossX BYTE 50
bossY BYTE 16
bossDir SBYTE 1
bossVertDir SBYTE 0
bossAlive BYTE 1
bossHealth BYTE 4
bossFrameCounter BYTE 0
bossFireCounter BYTE 0
bossChar BYTE "BB",0

bossFire1Active BYTE 0
bossFire1X BYTE 0
bossFire1Y BYTE 0
bossFire1Dir SBYTE -1

bossFire2Active BYTE 0
bossFire2X BYTE 0
bossFire2Y BYTE 0
bossFire2Dir SBYTE -1

bossFireChar BYTE "F",0

axeX BYTE 98
axeY BYTE 17
axeCollected BYTE 0
axeChar BYTE "AXE",0

bossMinX BYTE 28
bossMaxX BYTE 88
bossMinY BYTE 10
bossMaxY BYTE 18

level2_fireFlower1Active BYTE 0
level2_fireFlower1X BYTE 0
level2_fireFlower1Y BYTE 0

level2_fireFlower2Active BYTE 0
level2_fireFlower2X BYTE 0
level2_fireFlower2Y BYTE 0

level2_fireFlower3Active BYTE 0
level2_fireFlower3X BYTE 0
level2_fireFlower3Y BYTE 0

hud_boss_label BYTE "BOSS HP",0

bgm_level4 BYTE "bgm_level4.wav",0

mciOpenLevel4   BYTE 'open "bgm_level4.wav" type mpegvideo alias bgm_level4',0
mciPlayLevel4   BYTE 'play bgm_level4 repeat',0
mciStopLevel4   BYTE 'stop bgm_level4',0
mciCloseLevel4  BYTE 'close bgm_level4',0

princessSavedSplash1 BYTE "  _____  _____  _____  _   _   _____  ______  _____  _____  ",0
princessSavedSplash2 BYTE " |  __ \|  __ \|_   _|| \ | | / ____||  ____||  ___||  ___| ",0
princessSavedSplash3 BYTE " | |__) || |__) | | |  |  \| || |     | |__   | |__  | |__   ",0
princessSavedSplash4 BYTE " |  ___/ |  _  /  | |  | . ` || |     |  __|  |  __| |  __|  ",0
princessSavedSplash5 BYTE " | |     | | \ \ _| |_ | |\  || |____ | |____ | |___ | |___  ",0
princessSavedSplash6 BYTE " |_|     |_|  \_\_____||_| \_| \_____||______||_____||_____|",0

princessSavedSplash7 BYTE "  _____      _     __      __  ______  _____   ",0
princessSavedSplash8 BYTE " / ____|    / \    \ \    / / |  ____||  __ \  ",0
princessSavedSplash9 BYTE "| (___     /   \    \ \  / /  | |__   | |  | | ",0
princessSavedSplash10 BYTE " \___ \   / / \ \    \ \/ /   |  __|  | |  | | ",0
princessSavedSplash11 BYTE " ____) | / _____ \    \  /    | |____ | |__| | ",0
princessSavedSplash12 BYTE "|_____/ /_/     \_\    \/     |______||_____/  ",0

congratulationsMsg BYTE "CONGRATULATIONS!",0
princessSavedMsg BYTE "You have saved the Princess!",0

VK_M EQU 4Dh
VK_P EQU 50h                 
VK_W EQU 57h
VK_W EQU 57h
VK_A EQU 41h
VK_D EQU 44h
VK_X EQU 58h
VK_ESCAPE EQU 1Bh
VK_F EQU 46h                  

.code

GetAsyncKeyState PROTO, vKey:DWORD

main PROC
splash_screen:
    call ClrScr

    call PlayTitleMusic

colorCycleStart:

    mov eax, 9 + (black * 16)
    call SetTextColor
    call DrawSplash
    mov eax, 300
    call Delay
    call CheckEnter
    cmp al,1
    je splashEnd

    mov eax, 10 + (black * 16)
    call SetTextColor
    call DrawSplash
    mov eax, 300
    call Delay
    call CheckEnter
    cmp al,1
    je splashEnd

    mov eax, 11 + (black * 16)
    call SetTextColor
    call DrawSplash
    mov eax, 300
    call Delay
    call CheckEnter
    cmp al,1
    je splashEnd

    mov eax, 14 + (black * 16)
    call SetTextColor
    call DrawSplash
    mov eax, 300
    call Delay
    call CheckEnter
    cmp al,1
    je splashEnd

    mov eax, 12 + (black * 16)
    call SetTextColor
    call DrawSplash
    mov eax, 300
    call Delay
    call CheckEnter
    cmp al,1
    je splashEnd

    mov eax, 13 + (black * 16)
    call SetTextColor
    call DrawSplash
    mov eax, 300
    call Delay
    call CheckEnter
    cmp al,1
    je splashEnd

    mov eax, 15 + (black * 16)
    call SetTextColor
    call DrawSplash
    mov eax, 300
    call Delay
    call CheckEnter
    cmp al,1
    je splashEnd

    jmp colorCycleStart

splashEnd:
    call StarTransition
    call ClrScr
    mov eax, white + (black * 16)
    call SetTextColor
    jmp menu_screen

menu_screen:
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr       

    mov dl,10
    mov dh,3
    call Gotoxy
    mov edx, OFFSET game_title
    call WriteString

    mov dl,10
    mov dh,7
    call Gotoxy
    mov edx, OFFSET start_mssg
    call WriteString

    mov dl,10
    mov dh,9
    call Gotoxy
    mov edx, OFFSET instruction_mssg
    call WriteString

    mov dl,10
    mov dh,11
    call Gotoxy
    mov edx, OFFSET highscore_mssg
    call WriteString

    mov dl,10
    mov dh,13
    call Gotoxy
    mov edx, OFFSET exit_mssg
    call WriteString

    mov dl,10
    mov dh,16
    call Gotoxy
    mov edx, OFFSET input_mssg
    call WriteString

    mov dl,10
    mov dh,19
    call Gotoxy
    mov edx, OFFSET esc_hint
    call WriteString

    call ReadChar
    cmp al, '1'
    je start_game
    cmp al, '2'
    je show_instructions
    cmp al, '3'
    je call_show_highscores
    cmp al, '4'
    je exitGame

    jmp menu_screen

call_show_highscores:
    call StopTitleMusic

    call show_highscores
    call PlayTitleMusic 
    jmp menu_screen

start_level1:
mov current_level, 1
mov score, 0
mov score_threshold_reached, 0
mov ultra_blast_powerup_spawned, 0
mov ultra_blast_powerup_active, 0
mov ultra_blast_powerup_collected, 0
mov blast_animation_active, 0
mov shell_combo_counter, 0

call PlayLevel1Music

    mov eax, white + (blue * 16)
    call SetTextColor
    call Clrscr

    mov timeLeft, 60
    mov frameCounter, 0
    mov goombaFrameCounter, 0 
    mov lives, 3            ; Reset lives to 3
    mov levelComplete, 0

    mov coins, 0
    mov coin_magnet_active, 0
    mov coin_magnet_time_left, 0
    mov coin_sound_index, 0

    mov ecx, 10
    mov esi, 0

resetCoinsLoop:
    lea ebx, coinCollected
    add ebx, esi
    mov BYTE PTR [ebx], 0
    inc esi
    loop resetCoinsLoop

    mov ecx, 5
    mov esi, 0

resetMysteryBlocksLoop:
    lea ebx, mysteryBlockHit
    add ebx, esi
    mov BYTE PTR [ebx], 0
    inc esi
    loop resetMysteryBlocksLoop

    mov goomba1X, 30
    mov goomba1Y, 25
    mov goomba1_direction, 1
    mov goomba2X, 60
    mov goomba2Y, 25
    mov goomba2_direction, 1
    mov goomba3X, 90
    mov goomba3Y, 25
    mov goomba3_direction, 1
    mov goomba1_alive, 1
    mov goomba2_alive, 1
    mov goomba3_alive, 1
    
    mov koopa1X, 45
    mov koopa1Y, 25
    mov koopa1Dir, 1
    mov koopa1State, 1
    mov koopa1Alive, 1
    
    mov koopa2X, 75
    mov koopa2Y, 25
    mov koopa2Dir, 1
    mov koopa2State, 1
    mov koopa2Alive, 1
    
    mov koopa3X, 105
    mov koopa3Y, 25
    mov koopa3Dir, 1
    mov koopa3State, 1
    mov koopa3Alive, 1

    mov shell1Active, 0
    mov shell2Active, 0
    mov shell3Active, 0
    
    mov mushroomActive, 0
    mov marioState, 0
    
    ; Randomly select block
    mov eax, 3
    call RandomRange
    inc al
    mov marioPowerupBlock, al
    
selectStarBlock:
    mov eax, 3
    call RandomRange
    inc al
    cmp al, marioPowerupBlock
    je selectStarBlock          ; If same as mushroom block try again
    mov marioStarBlock, al
    
selectFireFlowerBlock:
    mov eax, 3
    call RandomRange
    inc al
    cmp al, marioPowerupBlock
    je selectFireFlowerBlock    ; If same as mushroom block, try again
    cmp al, marioStarBlock
    je selectFireFlowerBlock    ; If same as star block, try again
    mov fireFlowerBlock, al
    
    mov starActive, 0
    mov marioStarMode, 0
    mov starTimeLeft, 0
    
    mov fireFlowerActive, 0
    mov marioFireMode, 0
    mov fireballsLeft, 0
    mov fireball1Active, 0
    mov fireball2Active, 0


    call DrawGround
    call DrawPlatforms   
    call DrawPipes
    call DrawClouds         
    call DrawBushes
    call DrawPole 
    call DrawCoins 
    call DrawMysteryBlocks
    
    mov xPos, 2
    mov yPos, 25
    call DrawPlayer
    call Randomize
    jmp gameLoop

start_level2:
    cmp level_complete_choice, 1
    je keep_score
    mov score, 0
keep_score:
    mov current_level, 2
    mov score_threshold_reached, 0
    mov ultra_blast_powerup_spawned, 0
    mov ultra_blast_powerup_active, 0
    mov ultra_blast_powerup_collected, 0
    mov blast_animation_active, 0
    mov shell_combo_counter, 0

    call PlayLevel2Music

    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr

    mov timeLeft, 60
    mov frameCounter, 0
    mov goombaFrameCounter, 0
    mov lives, 3
    mov levelComplete, 0

    mov coins, 0
    mov coin_magnet_active, 0
    mov coin_magnet_time_left, 0
    mov coin_sound_index, 0

    mov goomba1_alive, 0
    mov goomba2_alive, 0
    mov goomba3_alive, 0
    
    mov koopa1Alive, 0
    mov koopa2Alive, 0
    mov koopa3Alive, 0

    mov shell1Active, 0
    mov shell2Active, 0
    mov shell3Active, 0
    
    mov mushroomActive, 0
    mov marioState, 0
    
    mov starActive, 0
    mov marioStarMode, 0
    mov starTimeLeft, 0
    
    mov fireFlowerActive, 0
    mov marioFireMode, 0
    mov fireballsLeft, 0
    mov fireball1Active, 0
    mov fireball2Active, 0

    mov level2_goomba1X, 5
    mov level2_goomba1Y, 18
    mov level2_goomba1_direction, 1
    mov level2_goomba1_alive, 1

    mov level2_goomba2X, 62
    mov level2_goomba2Y, 17
    mov level2_goomba2_direction, 1
    mov level2_goomba2_alive, 1

    mov level2_koopa1X, 28
    mov level2_koopa1Y, 18
    mov level2_koopa1Dir, 1
    mov level2_koopa1State, 1
    mov level2_koopa1Alive, 1

    mov level2_koopa2X, 90
    mov level2_koopa2Y, 18
    mov level2_koopa2Dir, 1
    mov level2_koopa2State, 1
    mov level2_koopa2Alive, 1

    mov ecx, 6
    mov esi, 0
reset_level2_mystery_loop:
    lea ebx, level2_mysteryHit
    add ebx, esi
    mov BYTE PTR [ebx], 0
    inc esi
    loop reset_level2_mystery_loop

    mov bossX, 50
    mov bossY, 16
    mov bossDir, 1
    mov bossVertDir, 0
    mov bossAlive, 1
    mov bossHealth, 4
    mov bossFrameCounter, 0
    mov bossFireCounter, 0

    mov bossFire1Active, 0
    mov bossFire2Active, 0

    mov axeCollected, 0

    mov level2_fireFlower1Active, 0
    mov level2_fireFlower2Active, 0
    mov level2_fireFlower3Active, 0

    call DrawLevel2Platforms
    
    mov xPos, 5
    mov yPos, 19
    call DrawPlayer
    call Randomize
    jmp gameLoop

show_instructions:
    call StopTitleMusic

    call Clrscr

    mov dl,10
    mov dh,3
    call Gotoxy
    mov edx, OFFSET instruction_title
    call WriteString

    mov dl,10
    mov dh,6
    call Gotoxy
    mov edx, OFFSET instruction_line1
    call WriteString

    mov dl,10
    mov dh,7
    call Gotoxy
    mov edx, OFFSET instruction_line2
    call WriteString

    mov dl,10
    mov dh,8
    call Gotoxy
    mov edx, OFFSET instruction_line3
    call WriteString

    mov dl,10
    mov dh,9
    call Gotoxy
    mov edx, OFFSET instruction_line4
    call WriteString

    mov dl,10
    mov dh,12
    call Gotoxy
    mov edx, OFFSET instruction_return
    call WriteString

    mov dl,10
    mov dh,15
    call Gotoxy
    mov edx, OFFSET esc_hint
    call WriteString

    call ReadChar
    cmp al, 27
    je menu_screen
    jmp menu_screen

start_game:
    call StopTitleMusic

    ; test score 
    mov score, 5000
    call SaveHighScore

    call Clrscr
    
    mov dl,10
    mov dh,10
    call Gotoxy
    mov edx, OFFSET namePrompt
    call WriteString
    
    mov edx, OFFSET playerName
    mov ecx, 20                  
    call ReadString
    
    call Clrscr

    mov dl,10
    mov dh,3
    call Gotoxy
    mov edx, OFFSET level_title
    call WriteString

    mov dl,10
    mov dh,7
    call Gotoxy
    mov edx, OFFSET level1_mssg
    call WriteString

    mov dl,10
    mov dh,9
    call Gotoxy
    mov edx, OFFSET level2_mssg
    call WriteString

    mov dl,10
    mov dh,12
    call Gotoxy
    mov edx, OFFSET level_input
    call WriteString

    mov dl,10
    mov dh,15
    call Gotoxy
    mov edx, OFFSET esc_hint
    call WriteString

    call ReadChar
    cmp al, 27
    je menu_screen

    cmp al,'1'
    je start_level1
    cmp al,'2'
    je start_level2
    jmp start_game
       

gameLoop:
    cmp current_level, 2
    je level2_checks
    call CheckCoinCollision
    call CheckMysteryBlockCollision
    jmp after_level_checks
    
level2_checks:
    call CheckLevel2MysteryBlockCollision
    
after_level_checks:
    call DrawHUD
    
    cmp current_level, 2
    je erase_level2_items
    
    call EraseGoombas
    call EraseKoopas
    call EraseSlidingShells
    call EraseMushroom
    call EraseUltraBlastPowerup
    call EraseStar
    call EraseFireFlower
    call EraseFireballs
    call EraseMysteryBlocks
    jmp after_erase_items
    
erase_level2_items:
    call EraseLevel2Enemies
    call EraseBoss
    call EraseBossFire
    call EraseLevel2MysteryBlocks
    call EraseLevel2FireFlowers
    call EraseAxe
    call EraseFireballs
    
after_erase_items:

    ; Check if Super Mario (need to erase 2 rows)
    cmp marioState, 1
    je eraseSuperMario
    
    ; Erase Small Mario (1 character)
    mov dl,xPos
    mov dh,yPos
    call Gotoxy
    
    call IsPositionPlatform
    cmp al, 1
    je eraseWithPlatform
    
    mov al,' '
    call WriteChar
    jmp afterErase
    
eraseSuperMario:
    mov dl,xPos
    mov dh,yPos
    call Gotoxy
    
    push edx
    call IsPositionPlatform
    mov bl, al
    pop edx
    
    cmp bl, 1
    je eraseBottomWithPlatform
    mov al,' '
    call WriteChar
    jmp eraseTopM
    
eraseBottomWithPlatform:
    cmp current_level, 2
    je eraseBottomWithLevel2Platform
    
    mov eax, yellow + (yellow * 16) 
    call SetTextColor
    mov al,'='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp eraseTopM

eraseBottomWithLevel2Platform:
    mov eax, gray + (black * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (black * 16)
    call SetTextColor
    jmp eraseTopM
    
eraseBottomWithPipe:
    mov eax, green + (green * 16) 
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
eraseTopM:
    mov dl,xPos
    mov dh,yPos
    dec dh
    call Gotoxy
    
    cmp isJumping, 1
    jne eraseTopNormally
    cmp verticalSpeed, 0
    jl eraseTopAsSpace    
    
eraseTopNormally:
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, xPos
    mov xPos, al
    mov al, yPos
    dec al
    mov yPos, al
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseTopWithPlatform
    
eraseTopAsSpace:
    mov al,' '
    call WriteChar
    jmp afterErase
    
eraseTopWithPlatform:
    push eax
    push ebx
    
    mov al, xPos
    mov bl, yPos
    dec bl
    mov yPos, bl
    
    call IsPositionPipe
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    
    cmp cl, 1
    je eraseTopWithPipe
    
    cmp current_level, 2
    je eraseTopWithLevel2Platform
    
    mov eax, yellow + (yellow * 16) 
    call SetTextColor
    mov al,'='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp afterErase

eraseTopWithLevel2Platform:
    mov al, ' '
    call WriteChar
    jmp afterErase
    
eraseTopWithPipe:
    mov eax, green + (green * 16)  
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp afterErase
    
eraseWithPlatform:
    push eax
    call IsPositionPipe
    mov bl, al
    pop eax
    
    cmp bl, 1
    je eraseSmallWithPipe
    
    cmp current_level, 2
    je eraseWithLevel2Platform
    
    mov eax, yellow + (yellow * 16) 
    call SetTextColor
    mov al,'='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp afterErase

eraseWithLevel2Platform:
    mov al, ' '
    call WriteChar
    jmp afterErase
    
eraseSmallWithPipe:
    mov eax, green + (green * 16) 
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
afterErase:
    cmp current_level, 2
    je skip_redraw
    call RedrawCloudsAndBushes
    jmp continue_after_redraw

skip_redraw:

continue_after_redraw:
    INVOKE GetAsyncKeyState, VK_ESCAPE
    test ax, 8000h
    jnz menu_screen

    INVOKE GetAsyncKeyState, VK_X
    test ax, 8000h
    jnz exitGame

    INVOKE GetAsyncKeyState, VK_P
    test ax, 8000h
    jz skipPause
    call PauseGame
    cmp al, 1
    je continueGameFromPause
    cmp al, 2
    je exitFromPauseToGameOver
    jmp menu_screen
    
continueGameFromPause:
    jmp afterPauseCheck
    
exitFromPauseToGameOver:
    call SaveHighScore
    call GameOverScreen
    mov game_over_flag, 0
    jmp menu_screen
    
afterPauseCheck:

    cmp current_level, 2
    je set_black_bg_color
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp color_set_done

    set_black_bg_color:
    mov eax, white + (black * 16)
    call SetTextColor

color_set_done:

skipPause:

    INVOKE GetAsyncKeyState, VK_W
    test ax, 8000h
    jz skipJump
    call JumpStart
skipJump:

    INVOKE GetAsyncKeyState, VK_A
    test ax, 8000h
    jz skipLeft
    call CheckMoveLeft
    cmp al,1
    jne skipLeft
    call CheckPipeCollisionLeft  
    cmp al,1                       
    jne skipLeft                   
    dec xPos
skipLeft:

    INVOKE GetAsyncKeyState, VK_D
    test ax, 8000h
    jz skipRight
    call CheckMoveRight
    cmp al,1
    jne skipRight
    call CheckPipeCollisionRight 
    cmp al,1                       
    jne skipRight                   
    inc xPos

skipRight:
INVOKE GetAsyncKeyState, VK_F
    test ax, 8000h
    jz skipShoot
    call ShootFireball

skipShoot:
    INVOKE GetAsyncKeyState, VK_M
    test ax, 8000h
    jz skipMagnet
    call ActivateCoinMagnet

skipMagnet:
    call UpdatePhysics
    call UpdateCoinMagnet

    inc goombaFrameCounter
    cmp goombaFrameCounter, 2
    jl skipGoombaUpdate
    mov goombaFrameCounter, 0
    call UpdateGoombas
    call UpdateLevel2Enemies
    call UpdateBoss
    call UpdateBossFire
    call CheckBossFireCollision
    call CheckLevel2FireFlowerCollision
    call CheckAxeCollection

skipGoombaUpdate:
    inc mushroomFrameCounter
    cmp mushroomFrameCounter, 2
    jl skipMushroomUpdate
    mov mushroomFrameCounter, 0
    call UpdateMushroom

skipMushroomUpdate:
    call CheckMushroomCollision
    call CheckUltraBlastSpawn
    call UpdateUltraBlastPowerup
    call CheckUltraBlastCollection
    call ExecuteUltraBlast

    inc starFrameCounter
    cmp starFrameCounter, 2
    jl skipStarUpdate
    mov starFrameCounter, 0
    call UpdateStar

skipStarUpdate:
    call CheckStarCollision
    call CheckGoombaCollision
    call CheckLevel2EnemyCollision
    inc fireFlowerFrameCounter
    cmp fireFlowerFrameCounter, 2
    jl skipFireFlowerUpdate
    mov fireFlowerFrameCounter, 0
    call UpdateFireFlower

skipFireFlowerUpdate:
    call CheckFireFlowerCollision
    call UpdateFireballs
    call CheckBossFireballHit
    
    call CheckFireballCollisions

    call UpdateKoopas

    call UpdateSlidingShells
    call CheckShellCollisions

    call CheckKoopaCollision

    call CheckPoleCollision
    
    cmp levelComplete, 1
    jne continueGameNormal

    call SaveHighScore

    cmp current_level, 2
    je showPrincessSaved

    call LevelCompleteScreen

    mov al, level_complete_choice
    cmp al, 1
    je goToLevel2
    cmp al, 2
    je returnToMainMenu
    jmp menu_screen

    showPrincessSaved:
    call PrincessSavedScreen
    jmp returnToMainMenu
    
    mov al, level_complete_choice
    cmp al, 1
    je goToLevel2
    cmp al, 2
    je returnToMainMenu
    jmp menu_screen
    
goToLevel2:
    mov levelComplete, 0
    mov level_complete_choice, 0
    jmp start_level2
    
returnToMainMenu:
    mov levelComplete, 0
    mov level_complete_choice, 0
    jmp menu_screen
    
continueGameNormal:
    cmp game_over_flag, 1
    jne continueGame
    
    call GameOverScreen
    mov game_over_flag, 0
    jmp menu_screen
    
continueGame:
    cmp current_level, 2
    je draw_level2_items
    
    call DrawGoombas
    call DrawKoopas
    call DrawMushroom
    call DrawUltraBlastPowerup
    call DrawStar
    call DrawFireFlower
    call DrawFireballs
    call DrawSlidingShells
    call DrawCoins 
    call DrawMysteryBlocks
    jmp after_draw_items
    
draw_level2_items:
    call DrawLevel2Enemies
    call DrawBoss
    call DrawBossFire
    call DrawLevel2MysteryBlocks
    call DrawLevel2FireFlowers
    call DrawAxe
    call DrawFireballs
    
after_draw_items:

    mov dl,xPos
    mov dh,yPos
    call Gotoxy

    cmp marioStarMode, 1
    jne normalMarioColor
    inc starColorCounter
    mov al, starColorCounter
    and al, 7
    
    cmp al, 0
    je setStarRed
    cmp al, 1
    je setStarYellow
    cmp al, 2
    je setStarGreen
    cmp al, 3
    je setStarCyan
    cmp al, 4
    je setStarBlue
    cmp al, 5
    je setStarMagenta
    cmp al, 6
    je setStarWhite
    jmp setStarLightGray
    
setStarRed:
    cmp current_level, 2
    je setStarRedBlack
    mov eax, red + (blue * 16)
    jmp afterStarColor
setStarRedBlack:
    mov eax, red + (black * 16)
    jmp afterStarColor

setStarYellow:
    cmp current_level, 2
    je setStarYellowBlack
    mov eax, yellow + (blue * 16)
    jmp afterStarColor
setStarYellowBlack:
    mov eax, yellow + (black * 16)
    jmp afterStarColor

setStarGreen:
    cmp current_level, 2
    je setStarGreenBlack
    mov eax, green + (blue * 16)
    jmp afterStarColor
setStarGreenBlack:
    mov eax, green + (black * 16)
    jmp afterStarColor

setStarCyan:
    cmp current_level, 2
    je setStarCyanBlack
    mov eax, cyan + (blue * 16)
    jmp afterStarColor
setStarCyanBlack:
    mov eax, cyan + (black * 16)
    jmp afterStarColor

setStarBlue:
    cmp current_level, 2
    je setStarBlueBlack
    mov eax, lightBlue + (blue * 16)
    jmp afterStarColor
setStarBlueBlack:
    mov eax, lightBlue + (black * 16)
    jmp afterStarColor

setStarMagenta:
    cmp current_level, 2
    je setStarMagentaBlack
    mov eax, magenta + (blue * 16)
    jmp afterStarColor
setStarMagentaBlack:
    mov eax, magenta + (black * 16)
    jmp afterStarColor

setStarWhite:
    cmp current_level, 2
    je setStarWhiteBlack
    mov eax, white + (blue * 16)
    jmp afterStarColor
setStarWhiteBlack:
    mov eax, white + (black * 16)
    jmp afterStarColor

setStarLightGray:
    cmp current_level, 2
    je setStarLightGrayBlack
    mov eax, lightGray + (blue * 16)
    jmp afterStarColor
setStarLightGrayBlack:
    mov eax, lightGray + (black * 16)
    jmp afterStarColor
    
afterStarColor:
    call SetTextColor
    jmp skipNormalColor
    
normalMarioColor:
    cmp marioFireMode, 1
    jne regularMarioColor
    
    mov eax, white + (red * 16)
    call SetTextColor
    jmp skipNormalColor
    
regularMarioColor:
    cmp current_level, 2
    je setMarioColorLevel2
    mov eax, lightBlue + (blue * 16)
    call SetTextColor
    jmp skipNormalColor

setMarioColorLevel2:
    mov eax, lightBlue + (black * 16)
    call SetTextColor
    
skipNormalColor:
    cmp marioState, 1
    je drawSuperMario
    
    mov al,'M'
    call WriteChar
    jmp afterDrawMario
    
drawSuperMario:
    mov al,'M'
    call WriteChar
    
    mov dl,xPos
    mov dh,yPos
    dec dh
    call Gotoxy
    mov al,'M'
    call WriteChar
    
afterDrawMario:
    cmp current_level, 2
    je reset_black_bg
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp continue_after_mario

    reset_black_bg:
    mov eax, white + (black * 16)
    call SetTextColor

continue_after_mario:

    inc frameCounter
    cmp frameCounter, 20
    jl skipTimeDecrement
    
    mov frameCounter, 0
    cmp timeLeft, 0
    jle timeExpired
    dec timeLeft
    
    cmp marioStarMode, 1
    jne skipTimeDecrement
    cmp starTimeLeft, 0
    jle deactivateStarMode
    dec starTimeLeft
    jmp skipTimeDecrement
    
deactivateStarMode:
    mov marioStarMode, 0
    
skipTimeDecrement:
    mov eax, 50
    call Delay

    jmp gameLoop

timeExpired:
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr
    mov dl,30
    mov dh,12
    call Gotoxy
    mov edx, OFFSET strScore
    call WriteString
    mov eax, score
    call WriteInt
    mov dl,30
    mov dh,14
    call Gotoxy
    mov edx, OFFSET esc_hint
    call WriteString
    call ReadChar
    jmp menu_screen

exitGameToMenu:
    jmp menu_screen
    
exitGame:
    call StopAllMusic
    exit
main ENDP

DrawPlayer PROC
    mov dl,xPos
    mov dh,yPos
    call Gotoxy
    
    cmp current_level, 2
    je draw_player_level2
    
    mov eax, lightBlue + (blue * 16)
    call SetTextColor
    mov al,'M'
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    ret

draw_player_level2:
    mov eax, lightBlue + (black * 16)
    call SetTextColor
    mov al,'M'
    call WriteChar
    mov eax, white + (black * 16)
    call SetTextColor
    ret
DrawPlayer ENDP

UpdatePlayer PROC
	mov dl,xPos
	mov dh,yPos
	call Gotoxy
	mov al,' '
	call WriteChar
	ret
UpdatePlayer ENDP

DrawSplash PROC
    mov dl,5
    mov dh,2
    call Gotoxy
    mov edx, OFFSET splash1
    call WriteString

    mov dl,5
    mov dh,3
    call Gotoxy
    mov edx, OFFSET splash2
    call WriteString

    mov dl,5
    mov dh,4
    call Gotoxy
    mov edx, OFFSET splash3
    call WriteString

    mov dl,5
    mov dh,5
    call Gotoxy
    mov edx, OFFSET splash4
    call WriteString

    mov dl,5
    mov dh,6
    call Gotoxy
    mov edx, OFFSET splash5
    call WriteString

    mov dl,5
    mov dh,7
    call Gotoxy
    mov edx, OFFSET splash6
    call WriteString

    mov dl,5
    mov dh,8
    call Gotoxy
    mov edx, OFFSET splash7
    call WriteString

    mov dl,5
    mov dh,9
    call Gotoxy
    mov edx, OFFSET splash8
    call WriteString

    mov dl,5
    mov dh,10
    call Gotoxy
    mov edx, OFFSET splash9
    call WriteString

    mov dl,5
    mov dh,11
    call Gotoxy
    mov edx, OFFSET splash10
    call WriteString

    mov dl,5
    mov dh,12
    call Gotoxy
    mov edx, OFFSET splash11
    call WriteString

    mov dl,5
    mov dh,13
    call Gotoxy
    mov edx, OFFSET splash12
    call WriteString

    mov dl,5
    mov dh,14
    call Gotoxy
    mov edx, OFFSET splash13
    call WriteString

    mov dl,5
    mov dh,15
    call Gotoxy
    mov edx, OFFSET splash14
    call WriteString

    mov dl,5
    mov dh,16
    call Gotoxy
    mov edx, OFFSET splash15
    call WriteString

    mov dl,5
    mov dh,17
    call Gotoxy
    mov edx, OFFSET splash16
    call WriteString

    mov dl,5
    mov dh,18
    call Gotoxy
    mov edx, OFFSET splash17
    call WriteString
 
    mov dl,5
    mov dh,19
    call Gotoxy
    mov edx, OFFSET splash18
    call WriteString

    mov eax, brown + (black * 16)
    call SetTextColor

    mov dl,5
    mov dh,20
    call Gotoxy
    mov edx, OFFSET splash_title_top
    call WriteString

    mov dl,10
    mov dh,21
    call Gotoxy
    mov edx, OFFSET splash_title
    call WriteString

    mov dl,5
    mov dh,22
    call Gotoxy
    mov edx, OFFSET splash_title_bottom
    call WriteString

    mov eax, brown + (black * 16)
    call SetTextColor

    mov dl,5
    mov dh,23
    call Gotoxy
    mov edx, OFFSET splash_title_top
    call WriteString

    mov dl,5
    mov dh,24
    call Gotoxy
    mov edx, OFFSET splash_prompt
    call WriteString

    mov dl,5
    mov dh,25
    call Gotoxy
    mov edx, OFFSET splash_title_bottom
    call WriteString

    ret
DrawSplash ENDP

CheckEnter PROC
    mov al,0
    call ReadKey
    cmp al,13
    jne noEnter
    mov al,1
    ret
noEnter:
    mov al,0
    ret
CheckEnter ENDP

StarTransition PROC
    mov eax, magenta + (black * 16)
    call SetTextColor
    mov ecx, 30

FillLoop:
    mov al, 30
    sub al, cl
    mov dh, al
    mov dl, 0
    call Gotoxy

    mov edx, OFFSET starsLine
    call WriteString

    mov eax, 20
    call Delay

    loop FillLoop

    mov eax, 150
    call Delay

    ret
StarTransition ENDP

DrawHUD PROC
    cmp current_level, 2
    je use_black_background_hud
    
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp continue_draw_hud
    
use_black_background_hud:
    mov eax, white + (black * 16)
    call SetTextColor
    
continue_draw_hud:
    mov dl,0
    mov dh,0
    call Gotoxy
    mov edx, OFFSET hud_mario
    call WriteString

    mov dl,7
    mov dh,0
    call Gotoxy
    mov eax, score
    call WriteInt

    mov dl,20
    mov dh,0
    call Gotoxy
    mov edx, OFFSET hud_lives_label
    call WriteString

    mov dl,26
    mov dh,0
    call Gotoxy
    movzx eax, lives
    call WriteInt

    mov dl,34
    mov dh,0
    call Gotoxy
    mov edx, OFFSET hud_coins_label
    call WriteString

    mov dl,40
    mov dh,0
    call Gotoxy
    movzx eax, coins
    call WriteInt

    mov dl,55
    mov dh,0
    call Gotoxy
    mov edx, OFFSET worldLabel
    call WriteString

    mov dl,80
    mov dh,0
    call Gotoxy
    mov edx, OFFSET hud_time_label
    call WriteString

    mov dl,86
    mov dh,0
    call Gotoxy
    movzx eax, timeLeft
    call WriteInt

    cmp marioStarMode, 1
    jne skipStarHUD
    
    mov dl,95
    mov dh,0
    call Gotoxy
    mov edx, OFFSET hud_star_label
    call WriteString
    
    mov dl,101
    mov dh,0
    call Gotoxy
    movzx eax, starTimeLeft
    call WriteInt
    
skipStarHUD:
    cmp marioFireMode, 1
    jne skipFireballHUD
    
    mov dl,107
    mov dh,0
    call Gotoxy
    mov edx, OFFSET hud_fireball_label
    call WriteString
    
    mov dl,112
    mov dh,0
    call Gotoxy
    movzx eax, fireballsLeft
    call WriteInt
    
skipFireballHUD:
    cmp coin_magnet_active, 1
    jne skipMagnetHUD
    
    mov dl,45
    mov dh,0
    call Gotoxy
    mov edx, OFFSET hud_magnet_label
    call WriteString
    
    mov dl,52
    mov dh,0
    call Gotoxy
    movzx eax, coin_magnet_time_left
    call WriteInt
    
cmp current_level, 2
    jne skipBossHUD
    cmp bossAlive, 0
    je skipBossHUD
    
    mov dl, 47
    mov dh, 0
    call Gotoxy
    mov edx, OFFSET hud_boss_label
    call WriteString
    
    mov dl, 55
    mov dh, 0
    call Gotoxy
    movzx eax, bossHealth
    call WriteInt
    
skipBossHUD:
skipMagnetHUD:
    ret
DrawHUD ENDP

CheckMoveUp PROC
    mov al, yPos
    cmp al, 1
    jle blockUp
    mov al,1
    ret
blockUp:
    mov al,0
    ret
CheckMoveUp ENDP

CheckMoveLeft PROC
    mov al, xPos
    cmp al, 1
    jle blockLeft
    mov al,1
    ret
blockLeft:
    mov al,0
    ret
CheckMoveLeft ENDP

CheckMoveRight PROC
    mov al, xPos
    cmp al, 118
    jge blockRight
    mov al,1
    ret
blockRight:
    mov al,0
    ret
CheckMoveRight ENDP

DrawGround PROC
    mov eax, green + (green * 16)
    call SetTextColor

    mov dl,0
    mov dh,26
    call Gotoxy
    mov edx, OFFSET grassRow
    call WriteString

    mov eax, brown + (brown * 16)
    call SetTextColor

    mov dl,0
    mov dh,27
    call Gotoxy
    mov edx, OFFSET dirtRow
    call WriteString

    mov dl,0
    mov dh,28
    call Gotoxy
    mov edx, OFFSET dirtRow
    call WriteString

    mov dl,0
    mov dh,29
    call Gotoxy
    mov edx, OFFSET dirtRow
    call WriteString
    ret
DrawGround ENDP

IsOnGround PROC
    cmp current_level, 2
    je check_level2_ground
    
    mov al, yPos
    cmp al, 25
    jge is_grounded

    call CheckPlatformCollision
    cmp al, 1
    je is_grounded

    mov al, 0
    ret

check_level2_ground:
    call CheckPlatformCollision
    cmp al, 1
    je is_grounded
    
    mov al, 0
    ret

is_grounded:
    mov al, 1
    ret
IsOnGround ENDP

JumpStart PROC
    cmp isJumping, 1
    je alreadyJumping
    
    cmp current_level, 2
    je level2_jump
    
    call IsOnGround
    cmp al, 1
    jne cantJump
    jmp do_jump

level2_jump:
    push ecx
    push esi
    push edx
    push ebx
    
    movzx ecx, level2_num_towers
    mov esi, 0
    
check_on_tower:
    push ecx
    push esi
    
    lea ebx, level2_tower_x
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, level2_tower_width
    add eax, esi
    movzx eax, BYTE PTR [eax]
    add eax, ebx
    dec eax
    
    movzx edx, xPos
    cmp edx, ebx
    jl next_tower_jump
    cmp edx, eax
    jg next_tower_jump
    
    pop esi
    push esi
    
    lea ebx, level2_tower_height
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    mov eax, 30
    sub eax, ebx
    dec eax
    
    movzx edx, yPos
    cmp edx, eax
    je found_tower_jump
    
next_tower_jump:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne check_on_tower
    
    pop ebx
    pop edx
    pop esi
    pop ecx
    jmp cantJump

found_tower_jump:
    pop esi
    pop ecx
    pop ebx
    pop edx
    pop esi
    pop ecx

do_jump:
    mov isJumping, 1
    mov verticalSpeed, -4
    call PlayJumpSound

alreadyJumping:
cantJump:
    ret
JumpStart ENDP

UpdatePhysics PROC
    cmp isJumping, 1
    jne applyGravityOnly

    movsx eax, verticalSpeed
    movsx ebx, gravity
    add eax, ebx
    mov verticalSpeed, al

    movsx eax, verticalSpeed
    movsx ebx, yPos
    add ebx, eax

    cmp verticalSpeed, 0
    jge moving_down_or_stopped
    
    cmp bl, 1                   
    jle hitCeiling
    
    push ebx                     
    mov al, bl                     
    mov bl, yPos                    
    mov yPos, al                   
    call CheckCeilingCollision
    mov cl, al                    
    mov yPos, bl                    
    pop ebx                        
    
    cmp cl, 1                      
    je hitCeiling
    
    mov yPos, bl
    jmp checkLanding

hitCeiling:
    mov verticalSpeed, 1           
    jmp physicsEnd

moving_down_or_stopped:
    
checkLanding:
    cmp current_level, 2
    je check_level2_landing
    
    cmp bl, 25
    jge landedOnGround

    push ebx                       
    mov al, yPos                  
    mov yPos, bl                 
    call CheckPlatformCollision
    mov cl, al                    
    mov dl, bl                   
    pop ebx                       
    mov al, yPos                
    mov yPos, al                   
    
    cmp cl, 1
    je landedOnPlatform

    mov yPos, bl
    jmp physicsEnd

check_level2_landing:
    cmp bl, 28
    jg level2_fell_in_lava
    
    push ebx
    mov al, yPos
    mov yPos, bl
    call CheckLevel2PlatformCollision
    mov cl, al
    mov dl, bl
    pop ebx
    mov al, yPos
    mov yPos, al
    
    cmp cl, 1
    je landedOnPlatform
    
    mov yPos, bl
    jmp physicsEnd

level2_fell_in_lava:
    dec lives
    cmp lives, 0
    jg respawn_level2
    mov game_over_flag, 1
    jmp physicsEnd
    
respawn_level2:
    mov xPos, 5
    mov yPos, 19
    mov isJumping, 0
    mov verticalSpeed, 0
    jmp physicsEnd

landedOnGround:
    mov isJumping, 0
    mov verticalSpeed, 0
    mov yPos, 25
    jmp physicsEnd

landedOnPlatform:
    mov isJumping, 0
    mov verticalSpeed, 0
    mov yPos, dl                
    jmp physicsEnd

applyGravityOnly:
    cmp current_level, 2
    je check_level2_gravity
    
    cmp yPos, 25
    jge physicsEnd

    call CheckPlatformCollision
    cmp al, 1
    je physicsEnd

    mov isJumping, 1
    mov verticalSpeed, 1
    jmp physicsEnd

check_level2_gravity:
    cmp yPos, 28
    jg physicsEnd

    call CheckLevel2PlatformCollision
    cmp al, 1
    je physicsEnd

    mov isJumping, 1
    mov verticalSpeed, 1
    jmp physicsEnd

onSolidSurface:
    mov yPos, bl
    
physicsEnd:
    cmp current_level, 2
    je skip_level1_clamp
    
    cmp yPos, 25
    jle positionOK
    mov yPos, 25
    jmp positionOK

skip_level1_clamp:
    cmp yPos, 29
    jle positionOK
    mov yPos, 29

positionOK:
    ret
UpdatePhysics ENDP

DrawPlatforms PROC
    mov eax, yellow + (yellow * 16)
    call SetTextColor

    movzx ecx, platform_1_length
    movzx edx, platform_1X
    mov dh, platform_1Y

platform1_loop:
    push ecx
    push edx
    call Gotoxy
    mov al, '='
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop platform1_loop

    movzx ecx, platform_2_length
    movzx edx, platform_2X
    mov dh, platform_2Y

platform2_loop:
    push ecx
    push edx
    call Gotoxy
    mov al, '='
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop platform2_loop

    movzx ecx, platform_3_length
    movzx edx, platform_3X
    mov dh, platform_3Y

platform3_loop:
    push ecx
    push edx
    call Gotoxy
    mov al, '='
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop platform3_loop

    movzx ecx, platform_4_length
    movzx edx, platform_4X
    mov dh, platform_4Y

platform4_loop:
    push ecx
    push edx
    call Gotoxy
    mov al, '='
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop platform4_loop

    movzx ecx, platform_5_length
    movzx edx, platform_5X
    mov dh, platform_5Y

platform5_loop:
    push ecx
    push edx
    call Gotoxy
    mov al, '='
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop platform5_loop

    movzx ecx, platform_6_length
    movzx edx, platform_6X
    mov dh, platform_6Y

platform6_loop:
    push ecx
    push edx
    call Gotoxy
    mov al, '='
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop platform6_loop

    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawPlatforms ENDP

DrawPipes PROC
    mov eax, green + (green * 16)
    call SetTextColor
    
    movzx ecx, numPipes
    mov esi, 0
    
drawPipeLoop:
    push ecx
    push esi
    
    lea ebx, pipeXPositions
    add ebx, esi
    movzx edx, BYTE PTR [ebx]
    
    lea ebx, pipeHeights
    add ebx, esi
    movzx ecx, BYTE PTR [ebx]
    
    mov ebx, 25                  
    
drawPipeColumnLoop:
    push ecx
    push edx
    push ebx
    
    mov dh, bl                     
    mov dl, byte ptr [esp + 4]    
    call Gotoxy
    
    mov al, 219
    call WriteChar
    
    mov al, 219
    call WriteChar
    
    mov al, 219
    call WriteChar
    
    pop ebx
    pop edx
    pop ecx
    
    dec ebx                     
    loop drawPipeColumnLoop
    
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne drawPipeLoop
    
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawPipes ENDP

CheckPipeCollisionLeft PROC    
    movzx ecx, numPipes
    mov esi, 0
    
checkPipeLeftLoop:
    push ecx
    push esi
    
    lea ebx, pipeXPositions
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, pipeHeights
    add eax, esi
    movzx eax, BYTE PTR [eax]
    
    mov edx, 26
    sub edx, eax                    
    
    movzx eax, xPos
    dec eax                         
    
    push ebx
    add ebx, 2                   
    cmp eax, ebx
    pop ebx
    jne checkNextPipeLeft
    
    movzx eax, yPos
    cmp eax, edx                  
    jl checkNextPipeLeft          
    cmp eax, 25                     
    jg checkNextPipeLeft          
    
    pop esi
    pop ecx
    mov al, 0
    ret
    
checkNextPipeLeft:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne checkPipeLeftLoop
    
    mov al, 1
    ret
CheckPipeCollisionLeft ENDP

CheckPipeCollisionRight PROC    
    movzx ecx, numPipes
    mov esi, 0
    
checkPipeRightLoop:
    push ecx
    push esi
    
    lea ebx, pipeXPositions
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, pipeHeights
    add eax, esi
    movzx eax, BYTE PTR [eax]
    
    mov edx, 26
    sub edx, eax                   
    
    movzx eax, xPos
    inc eax                       
    
    cmp eax, ebx
    jne checkNextPipeRight
    
    movzx eax, yPos
    cmp eax, edx                    
    jl checkNextPipeRight         
    cmp eax, 25                     
    jg checkNextPipeRight         
    
    pop esi
    pop ecx
    mov al, 0
    ret
    
checkNextPipeRight:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne checkPipeRightLoop
    
    mov al, 1
    ret
CheckPipeCollisionRight ENDP

CheckPlatformCollision PROC
    mov al, 0
    
    cmp current_level, 2
    jne check_level1_platforms
    call CheckLevel2PlatformCollision
    ret
    
check_level1_platforms:  
    call CheckPipeCollision
    cmp al, 1
    je foundSurface        

    movzx ebx, platform_1X
    movzx ecx, platform_1_length
    add ecx, ebx
    dec ecx                         
    movzx edx, xPos
    cmp edx, ebx
    jl checkPlatform2
    cmp edx, ecx
    jg checkPlatform2
    movzx edx, yPos
    movzx ebx, platform_1Y
    dec ebx                      
    mov cl, bl                     
    sub cl, 2                    
    cmp dl, cl                  
    jl checkPlatform2
    cmp dl, bl                     
    jg checkPlatform2             

    mov bl, byte ptr [platform_1Y]
    dec bl
    mov al, 1
    ret

checkPlatform2:
    movzx ebx, platform_2X
    movzx ecx, platform_2_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPlatform3
    cmp edx, ecx
    jg checkPlatform3
    movzx edx, yPos
    movzx ebx, platform_2Y
    dec ebx
    mov cl, bl
    sub cl, 2
    cmp dl, cl
    jl checkPlatform3
    cmp dl, bl
    jg checkPlatform3
    mov bl, byte ptr [platform_2Y]
    dec bl
    mov al, 1
    ret

checkPlatform3:
    movzx ebx, platform_3X
    movzx ecx, platform_3_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPlatform4
    cmp edx, ecx
    jg checkPlatform4
    movzx edx, yPos
    movzx ebx, platform_3Y
    dec ebx
    mov cl, bl
    sub cl, 2
    cmp dl, cl
    jl checkPlatform4
    cmp dl, bl
    jg checkPlatform4
    mov bl, byte ptr [platform_3Y]
    dec bl
    mov al, 1
    ret

checkPlatform4:
    movzx ebx, platform_4X
    movzx ecx, platform_4_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPlatform5
    cmp edx, ecx
    jg checkPlatform5
    movzx edx, yPos
    movzx ebx, platform_4Y
    dec ebx
    mov cl, bl
    sub cl, 2
    cmp dl, cl
    jl checkPlatform5
    cmp dl, bl
    jg checkPlatform5
    mov bl, byte ptr [platform_4Y]
    dec bl
    mov al, 1
    ret

checkPlatform5:
    movzx ebx, platform_5X
    movzx ecx, platform_5_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPlatform6
    cmp edx, ecx
    jg checkPlatform6
    movzx edx, yPos
    movzx ebx, platform_5Y
    dec ebx
    mov cl, bl
    sub cl, 2
    cmp dl, cl
    jl checkPlatform6
    cmp dl, bl
    jg checkPlatform6
    mov bl, byte ptr [platform_5Y]
    dec bl
    mov al, 1
    ret

checkPlatform6:
    movzx ebx, platform_6X
    movzx ecx, platform_6_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl notOnAnyPlatform
    cmp edx, ecx
    jg notOnAnyPlatform
    movzx edx, yPos
    movzx ebx, platform_6Y
    dec ebx
    mov cl, bl
    sub cl, 2
    cmp dl, cl
    jl notOnAnyPlatform
    cmp dl, bl
    jg notOnAnyPlatform
    mov bl, byte ptr [platform_6Y]
    dec bl
    mov al, 1
    ret

notOnAnyPlatform:
    mov al, 0
    ret

foundSurface:
    mov al, 1
    ret
CheckPlatformCollision ENDP

CheckCeilingCollision PROC
    mov al, 0
    
    cmp current_level, 2
    jne check_level1_ceiling
    call CheckLevel2CeilingCollision
    ret
    
check_level1_ceiling:
    movzx ebx, platform_1X
    movzx ecx, platform_1_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkCeiling2
    cmp edx, ecx
    jg checkCeiling2
    movzx edx, yPos
    movzx ebx, platform_1Y
    cmp edx, ebx           
    jl checkCeiling2      
    add ebx, 1             
    cmp edx, ebx
    jg checkCeiling2       
    mov al, 1
    ret

    checkCeiling2:
    movzx ebx, platform_2X
    movzx ecx, platform_2_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkCeiling3
    cmp edx, ecx
    jg checkCeiling3

    movzx edx, yPos
    movzx ebx, platform_2Y
    cmp edx, ebx            
    jl checkCeiling3      
    add ebx, 1              
    cmp edx, ebx
    jg checkCeiling3       
    mov al, 1
    ret

checkCeiling3:
    movzx ebx, platform_3X
    movzx ecx, platform_3_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkCeiling4
    cmp edx, ecx
    jg checkCeiling4
    movzx edx, yPos
    movzx ebx, platform_3Y
    add ebx, 1
    cmp edx, ebx
    jne checkCeiling4
    mov al, 1
    ret

checkCeiling4:
    movzx ebx, platform_4X
    movzx ecx, platform_4_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkCeiling5
    cmp edx, ecx
    jg checkCeiling5
    movzx edx, yPos
    movzx ebx, platform_4Y
    add ebx, 1
    cmp edx, ebx
    jne checkCeiling5
    mov al, 1
    ret

checkCeiling5:
    movzx ebx, platform_5X
    movzx ecx, platform_5_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkCeiling6
    cmp edx, ecx
    jg checkCeiling6
    movzx edx, yPos
    movzx ebx, platform_5Y
    add ebx, 1
    cmp edx, ebx
    jne checkCeiling6
    mov al, 1
    ret

checkCeiling6:
    movzx ebx, platform_6X
    movzx ecx, platform_6_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl notHittingCeiling
    cmp edx, ecx
    jg notHittingCeiling
    movzx edx, yPos
    movzx ebx, platform_6Y
    add ebx, 1
    cmp edx, ebx
    jne notHittingCeiling
    mov al, 1
    ret

notHittingCeiling:
    mov al, 0
    ret
CheckCeilingCollision ENDP

IsPositionPlatform PROC    
    mov al, 0
    
    cmp current_level, 2
    jne check_level1_position
    call IsPositionLevel2Platform
    ret
    
check_level1_position:  
    call IsPositionPipe
    cmp al, 1
    je onPlatformOrPipe        
    
    movzx ebx, platform_1X
    movzx ecx, platform_1_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPos2
    cmp edx, ecx
    jg checkPos2
    movzx edx, yPos
    movzx ebx, platform_1Y
    cmp edx, ebx
    je onPlatformPos1
    jmp checkPos2

onPlatformPos1:
    mov al, 1
    ret

checkPos2:
    movzx ebx, platform_2X
    movzx ecx, platform_2_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPos3
    cmp edx, ecx
    jg checkPos3
    movzx edx, yPos
    movzx ebx, platform_2Y
    cmp edx, ebx
    je onPlatformPos2
    jmp checkPos3
onPlatformPos2:
    mov al, 1
    ret

checkPos3:
    movzx ebx, platform_3X
    movzx ecx, platform_3_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPos4
    cmp edx, ecx
    jg checkPos4
    movzx edx, yPos
    movzx ebx, platform_3Y
    cmp edx, ebx
    je onPlatformPos3
    jmp checkPos4

onPlatformPos3:
    mov al, 1
    ret

checkPos4:
    movzx ebx, platform_4X
    movzx ecx, platform_4_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPos5
    cmp edx, ecx
    jg checkPos5
    movzx edx, yPos
    movzx ebx, platform_4Y
    cmp edx, ebx
    je onPlatformPos4
    jmp checkPos5


onPlatformPos4:
    mov al, 1
    ret

checkPos5:
    movzx ebx, platform_5X
    movzx ecx, platform_5_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl checkPos6
    cmp edx, ecx
    jg checkPos6
    movzx edx, yPos
    movzx ebx, platform_5Y
    cmp edx, ebx
    je onPlatformPos5
    jmp checkPos6


onPlatformPos5:
    mov al, 1
    ret

checkPos6:
    movzx ebx, platform_6X
    movzx ecx, platform_6_length
    add ecx, ebx
    dec ecx
    movzx edx, xPos
    cmp edx, ebx
    jl notOnPlatformPos
    cmp edx, ecx
    jg notOnPlatformPos
    movzx edx, yPos
    movzx ebx, platform_6Y
    cmp edx, ebx
    je onPlatformPos6
    jmp notOnPlatformPos
onPlatformPos6:
    mov al, 1
    ret

notOnPlatformPos:
    mov al, 0
    ret

onPlatformOrPipe:
    mov al, 1
    ret
IsPositionPlatform ENDP

DrawGoombas PROC
    cmp goomba1_alive, 0
    je skipDrawG1
    mov dl, goomba1X
    mov dh, goomba1Y
    call Gotoxy
    mov eax, brown + (brown * 16)
    call SetTextColor
    mov al, 'G'
    call WriteChar

skipDrawG1:
    cmp goomba2_alive, 0
    je skipDrawG2
    mov dl, goomba2X
    mov dh, goomba2Y
    call Gotoxy
    mov eax, brown + (brown * 16)
    call SetTextColor
    mov al, 'G'
    call WriteChar

skipDrawG2:
    cmp goomba3_alive, 0
    je skipDrawG3
    mov dl, goomba3X
    mov dh, goomba3Y
    call Gotoxy
    mov eax, brown + (brown * 16)
    call SetTextColor
    mov al, 'G'
    call WriteChar

skipDrawG3:
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawGoombas ENDP

EraseGoombas PROC
    cmp goomba1_alive, 0
    je skipEraseG1
    mov dl, goomba1X
    mov dh, goomba1Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, goomba1X
    mov xPos, al
    mov al, goomba1Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseG1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseG1WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseG1
    
eraseG1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseG1
    
eraseG1WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor


skipEraseG1:
    cmp goomba2_alive, 0
    je skipEraseG2
    mov dl, goomba2X
    mov dh, goomba2Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, goomba2X
    mov xPos, al
    mov al, goomba2Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseG2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseG2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseG2
    
eraseG2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseG2
    
eraseG2WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor


skipEraseG2:
    cmp goomba3_alive, 0
    je skipEraseG3
    mov dl, goomba3X
    mov dh, goomba3Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, goomba3X
    mov xPos, al
    mov al, goomba3Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseG3WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseG3WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseG3
    
eraseG3WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseG3
    
eraseG3WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor

skipEraseG3: 
    ret
EraseGoombas ENDP

UpdateGoombas PROC
    cmp goomba1_alive, 0
    je skipUpdateG1
    movsx eax, goomba1_direction
    movsx ebx, goomba1X
    add ebx, eax
    
    cmp bl, 0
    jle reverseG1
    cmp bl, 119
    jge reverseG1
    mov goomba1X, bl
    jmp skipUpdateG1

reverseG1:
    neg goomba1_direction


skipUpdateG1:
    cmp goomba2_alive, 0
    je skipUpdateG2
    movsx eax, goomba2_direction
    movsx ebx, goomba2X
    add ebx, eax
    
    cmp bl, 0
    jle reverseG2
    cmp bl, 119
    jge reverseG2
    mov goomba2X, bl
    jmp skipUpdateG2

reverseG2:
    neg goomba2_direction

skipUpdateG2:
    cmp goomba3_alive, 0
    je skipUpdateG3
    movsx eax, goomba3_direction
    movsx ebx, goomba3X
    add ebx, eax
    
    cmp bl, 0
    jle reverseG3
    cmp bl, 119
    jge reverseG3
    mov goomba3X, bl
    jmp skipUpdateG3

reverseG3:
    neg goomba3_direction

skipUpdateG3:
    ret
UpdateGoombas ENDP

CheckGoombaCollision PROC
    cmp marioStarMode, 1
    jne normalGoombaCollision
    
    call KillGoombasWithStar
    ret
    
normalGoombaCollision:
    cmp goomba1_alive, 0
    je checkG2
    
    movzx eax, xPos
    movzx ebx, goomba1X
    sub eax, ebx

    cmp eax, 0
    jge g1_positive
    neg eax

g1_positive:
    cmp eax, 3
    jg checkG2
    movzx eax, yPos
    movzx ebx, goomba1Y
    
    cmp verticalSpeed, 0
    jle checkG1Side
    
    sub eax, ebx
    cmp eax, -3
    jl checkG2
    cmp eax, 3
    jg checkG2

    jmp defeatG1
    
checkG1Side:
    cmp eax, ebx
    jne checkG2
    jmp respawnMario
    
defeatG1:
    mov goomba1_alive, 0
    add score, 100
    mov verticalSpeed, -3

    call PlayEnemySound

    jmp checkG2
    
checkG2:
    cmp goomba2_alive, 0
    je checkG3
    
    movzx eax, xPos
    movzx ebx, goomba2X
    sub eax, ebx
    cmp eax, 0
    jge g2_positive
    neg eax


g2_positive:
    cmp eax, 3
    jg checkG3
    
    movzx eax, yPos
    movzx ebx, goomba2Y
    
    cmp verticalSpeed, 0
    jle checkG2Side
    
    sub eax, ebx
    cmp eax, -3
    jl checkG3
    cmp eax, 3
    jg checkG3
    jmp defeatG2
    
checkG2Side:
    cmp eax, ebx
    jne checkG3
    jmp respawnMario
    
defeatG2:
    mov goomba2_alive, 0
    add score, 100
    mov verticalSpeed, -3

    call PlayEnemySound

    jmp checkG3
    
checkG3:
    cmp goomba3_alive, 0
    je noCollision
    
    movzx eax, xPos
    movzx ebx, goomba3X
    sub eax, ebx
    cmp eax, 0
    jge g3_positive
    neg eax


g3_positive:
    cmp eax, 3
    jg noCollision
    
    movzx eax, yPos
    movzx ebx, goomba3Y
    
    cmp verticalSpeed, 0
    jle checkG3Side
    
    sub eax, ebx
    cmp eax, -3
    jl noCollision
    cmp eax, 3
    jg noCollision
    jmp defeatG3
    
checkG3Side:
    cmp eax, ebx
    jne noCollision
    jmp respawnMario
    
defeatG3:
    mov goomba3_alive, 0
    add score, 100
    mov verticalSpeed, -3

    call PlayEnemySound

    jmp noCollision
    
respawnMario:
    cmp marioState, 1
    jne respawnSmallMario
    
    mov marioState, 0
    mov verticalSpeed, -2
    jmp noCollision
    
respawnSmallMario:
    dec lives
    call PlayEnemySound
    cmp lives, 0
    jg continueRespawn
    
    mov game_over_flag, 1
    jmp noCollision
    
continueRespawn:
    mov al, startXPos
    mov xPos, al
    mov al, startYPos
    mov yPos, al
    mov isJumping, 0
    mov verticalSpeed, 0
    
noCollision:
    ret
CheckGoombaCollision ENDP


DrawKoopas PROC
    cmp koopa1Alive, 0
    je skipDrawK1
    mov dl, koopa1X
    mov dh, koopa1Y
    call Gotoxy
    mov eax, green + (green * 16)
    call SetTextColor
    
    cmp koopa1State, 1
    je drawK1Walking
    ; Draw as shell
    mov al, 'S'
    call WriteChar
    jmp skipDrawK1

drawK1Walking:
    mov al, 'K'
    call WriteChar

skipDrawK1:
    cmp koopa2Alive, 0
    je skipDrawK2
    mov dl, koopa2X
    mov dh, koopa2Y
    call Gotoxy
    mov eax, green + (green * 16)
    call SetTextColor
    
    cmp koopa2State, 1
    je drawK2Walking
    mov al, 'S'
    call WriteChar
    jmp skipDrawK2


drawK2Walking:
    mov al, 'K'
    call WriteChar


skipDrawK2:
    cmp koopa3Alive, 0
    je skipDrawK3
    mov dl, koopa3X
    mov dh, koopa3Y
    call Gotoxy
    mov eax, green + (green * 16)
    call SetTextColor
    
    cmp koopa3State, 1
    je drawK3Walking
    mov al, 'S'
    call WriteChar
    jmp skipDrawK3


drawK3Walking:
    mov al, 'K'
    call WriteChar


skipDrawK3:
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawKoopas ENDP

EraseKoopas PROC
    cmp koopa1Alive, 0
    je skipEraseK1
    mov dl, koopa1X
    mov dh, koopa1Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, koopa1X
    mov xPos, al
    mov al, koopa1Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseK1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseK1WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseK1
    
eraseK1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseK1
    
eraseK1WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor

skipEraseK1:
    cmp koopa2Alive, 0
    je skipEraseK2
    mov dl, koopa2X
    mov dh, koopa2Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, koopa2X
    mov xPos, al
    mov al, koopa2Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseK2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseK2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseK2
    
eraseK2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseK2
    
eraseK2WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor

skipEraseK2:
    cmp koopa3Alive, 0
    je skipEraseK3
    mov dl, koopa3X
    mov dh, koopa3Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, koopa3X
    mov xPos, al
    mov al, koopa3Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseK3WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseK3WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseK3
    
eraseK3WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseK3
    
eraseK3WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
skipEraseK3:
    
    ret
EraseKoopas ENDP

UpdateKoopas PROC
    cmp koopa1Alive, 0
    je skipUpdateK1
    cmp koopa1State, 0
    je skipUpdateK1  
    
    movsx eax, koopa1Dir
    movsx ebx, koopa1X
    add ebx, eax
    
    cmp bl, 0
    jle reverseK1
    cmp bl, 119
    jge reverseK1
    mov koopa1X, bl
    jmp skipUpdateK1


reverseK1:
    neg koopa1Dir


skipUpdateK1:
    cmp koopa2Alive, 0
    je skipUpdateK2
    cmp koopa2State, 0
    je skipUpdateK2
    
    movsx eax, koopa2Dir
    movsx ebx, koopa2X
    add ebx, eax
    
    cmp bl, 0
    jle reverseK2
    cmp bl, 119
    jge reverseK2
    mov koopa2X, bl
    jmp skipUpdateK2

reverseK2:
    neg koopa2Dir


skipUpdateK2:
    cmp koopa3Alive, 0
    je skipUpdateK3
    cmp koopa3State, 0
    je skipUpdateK3
    
    movsx eax, koopa3Dir
    movsx ebx, koopa3X
    add ebx, eax
    
    cmp bl, 0
    jle reverseK3
    cmp bl, 119
    jge reverseK3
    mov koopa3X, bl
    jmp skipUpdateK3


reverseK3:
    neg koopa3Dir

skipUpdateK3:
    
    ret
UpdateKoopas ENDP

CheckKoopaCollision PROC
    cmp marioStarMode, 1
    jne normalKoopaCollision
    
    call KillKoopasWithStar
    ret
    
normalKoopaCollision:
    cmp koopa1Alive, 0
    je checkK2
    
    movzx eax, xPos
    movzx ebx, koopa1X
    sub eax, ebx
    cmp eax, 0
    jge k1_positive
    neg eax


k1_positive:
    cmp eax, 2
    jg checkK2
    
    movzx eax, yPos
    movzx ebx, koopa1Y
    
    cmp verticalSpeed, 0
    jle checkK1Side
    
    sub eax, ebx
    cmp eax, -2
    jl checkK2
    cmp eax, 2
    jg checkK2
    
    cmp koopa1State, 1
    je turnK1ToShell
    jmp killK1
    
turnK1ToShell:
    mov koopa1State, 0
    add score, 100
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkK2
    
killK1:
    mov koopa1Alive, 0
    add score, 200
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkK2
    
checkK1Side:
    cmp eax, ebx
    jne checkK2
    cmp koopa1State, 0
    je kickK1Shell
    jmp respawnMarioK
    
kickK1Shell:
mov shell_combo_counter, 0

    mov shell1Active, 1
    mov al, koopa1X
    mov shell1X, al
    mov al, koopa1Y
    mov shell1Y, al

    call PlayEnemySound
    
    movzx eax, xPos
    movzx ebx, koopa1X
    cmp eax, ebx
    jg kickK1Left

    mov shell1_direction, 1
    jmp hideK1


kickK1Left:
    mov shell1_direction, -1


hideK1:
    mov koopa1Alive, 0 
    add score, 150
    jmp checkK2
    
checkK2:
    cmp koopa2Alive, 0
    je checkK3
    
    movzx eax, xPos
    movzx ebx, koopa2X
    sub eax, ebx
    cmp eax, 0
    jge k2_positive
    neg eax


k2_positive:
    cmp eax, 2
    jg checkK3
    
    movzx eax, yPos
    movzx ebx, koopa2Y
    
    cmp verticalSpeed, 0
    jle checkK2Side
    
    sub eax, ebx
    cmp eax, -2
    jl checkK3
    cmp eax, 2
    jg checkK3
    
    cmp koopa2State, 1
    je turnK2ToShell
    jmp killK2
    
turnK2ToShell:
    mov koopa2State, 0
    add score, 100
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkK3
    
killK2:
    mov koopa2Alive, 0
    add score, 200
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkK3
    
checkK2Side:
    cmp eax, ebx
    jne checkK3
    cmp koopa2State, 0
    je kickK2Shell
    jmp respawnMarioK
    
kickK2Shell:
mov shell_combo_counter, 0
    mov shell2Active, 1
    mov al, koopa2X
    mov shell2X, al
    mov al, koopa2Y
    mov shell2Y, al

    call PlayEnemySound
    
    movzx eax, xPos
    movzx ebx, koopa2X
    cmp eax, ebx
    jg kickK2Left
    mov shell2_direction, 1
    jmp hideK2

kickK2Left:
    mov shell2_direction, -1

hideK2:
    mov koopa2Alive, 0
    add score, 150
    jmp checkK3
    
checkK3:
    cmp koopa3Alive, 0
    je noCollisionK
    
    movzx eax, xPos
    movzx ebx, koopa3X
    sub eax, ebx
    cmp eax, 0
    jge k3_positive
    neg eax


k3_positive:
    cmp eax, 2
    jg noCollisionK
    
    movzx eax, yPos
    movzx ebx, koopa3Y
    
    cmp verticalSpeed, 0
    jle checkK3Side
    
    sub eax, ebx
    cmp eax, -2
    jl noCollisionK
    cmp eax, 2
    jg noCollisionK
    
    cmp koopa3State, 1
    je turnK3ToShell
    jmp killK3
    
turnK3ToShell:
    mov koopa3State, 0
    add score, 100
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp noCollisionK
    
killK3:
    mov koopa3Alive, 0
    add score, 200
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp noCollisionK
    
checkK3Side:
    cmp eax, ebx
    jne noCollisionK
    cmp koopa3State, 0
    je kickK3Shell
    jmp respawnMarioK
    
kickK3Shell:
mov shell_combo_counter, 0
    mov shell3Active, 1
    mov al, koopa3X
    mov shell3X, al
    mov al, koopa3Y
    mov shell3Y, al

    call PlayEnemySound
    
    movzx eax, xPos
    movzx ebx, koopa3X
    cmp eax, ebx
    jg kickK3Left
    mov shell3_direction, 1
    jmp hideK3


kickK3Left:
    mov shell3_direction, -1


hideK3:
    mov koopa3Alive, 0
    add score, 150
    jmp noCollisionK
    
respawnMarioK:
    cmp marioState, 1
    jne respawnSmallMarioK
    
    mov marioState, 0
    mov verticalSpeed, -2
    jmp noCollisionK
    
respawnSmallMarioK:
    dec lives
    call PlayEnemySound
    cmp lives, 0
    jg continueRespawnK
    
    mov game_over_flag, 1
    jmp noCollisionK
    
continueRespawnK:
    mov al, startXPos
    mov xPos, al
    mov al, startYPos
    mov yPos, al
    mov isJumping, 0
    mov verticalSpeed, 0
    
noCollisionK:
    ret
CheckKoopaCollision ENDP

UpdateSlidingShells PROC
    cmp shell1Active, 0
    je skipShell1
    
    movsx eax, shell1_direction
    movsx ebx, shell1_speed
    imul eax, ebx     
    movsx ebx, shell1X
    add ebx, eax
    
    cmp bl, 0
    jl deactivateShell1
    cmp bl, 119
    jg deactivateShell1
    
    mov shell1X, bl
    jmp skipShell1
    
deactivateShell1:
mov shell_combo_counter, 0 
    mov shell1Active, 0
    
skipShell1:
    cmp shell2Active, 0
    je skipShell2
    
    movsx eax, shell2_direction
    movsx ebx, shell1_speed
    imul eax, ebx
    movsx ebx, shell2X
    add ebx, eax
    
    cmp bl, 0
    jl deactivateShell2
    cmp bl, 119
    jg deactivateShell2
    
    mov shell2X, bl
    jmp skipShell2
    
deactivateShell2:
mov shell_combo_counter, 0 
    mov shell2Active, 0
    
skipShell2:
    cmp shell3Active, 0
    je skipShell3
    
    movsx eax, shell3_direction
    movsx ebx, shell1_speed
    imul eax, ebx
    movsx ebx, shell3X
    add ebx, eax
    
    cmp bl, 0
    jl deactivateShell3
    cmp bl, 119
    jg deactivateShell3
    
    mov shell3X, bl
    jmp skipShell3
    
deactivateShell3:
mov shell_combo_counter, 0 
    mov shell3Active, 0
    
skipShell3:
    ret
UpdateSlidingShells ENDP

DrawSlidingShells PROC
    cmp shell1Active, 0
    je skipDrawShell1
    mov dl, shell1X
    mov dh, shell1Y
    call Gotoxy
    mov eax, red + (red * 16)
    call SetTextColor
    mov al, 'S'
    call WriteChar


skipDrawShell1:
    cmp shell2Active, 0
    je skipDrawShell2
    mov dl, shell2X
    mov dh, shell2Y
    call Gotoxy
    mov eax, red + (red * 16)
    call SetTextColor
    mov al, 'S'
    call WriteChar


skipDrawShell2:
    cmp shell3Active, 0
    je skipDrawShell3
    mov dl, shell3X
    mov dh, shell3Y
    call Gotoxy
    mov eax, red + (red * 16)
    call SetTextColor
    mov al, 'S'
    call WriteChar


skipDrawShell3:
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawSlidingShells ENDP

EraseSlidingShells PROC
    cmp shell1Active, 0
    je skipEraseShell1
    mov dl, shell1X
    mov dh, shell1Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, shell1X
    mov xPos, al
    mov al, shell1Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseShell1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseShell1WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseShell1
    
eraseShell1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseShell1
    
eraseShell1WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor


skipEraseShell1:
    cmp shell2Active, 0
    je skipEraseShell2
    mov dl, shell2X
    mov dh, shell2Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, shell2X
    mov xPos, al
    mov al, shell2Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseShell2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseShell2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseShell2
    
eraseShell2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseShell2
    
eraseShell2WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor

skipEraseShell2:
    cmp shell3Active, 0
    je skipEraseShell3
    mov dl, shell3X
    mov dh, shell3Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, shell3X
    mov xPos, al
    mov al, shell3Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseShell3WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseShell3WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseShell3
    
eraseShell3WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseShell3
    
eraseShell3WithPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
skipEraseShell3:
    
    ret
EraseSlidingShells ENDP

CheckShellCollisions PROC
    cmp shell1Active, 0
    je checkShell2
    
    movzx eax, xPos
    movzx ebx, shell1X
    sub eax, ebx
    cmp eax, 0
    jge shell1MarioPos
    neg eax

shell1MarioPos:
    cmp eax, 2
    jg checkShell1Enemies
    
    movzx eax, yPos
    movzx ebx, shell1Y
    cmp eax, ebx
    jne checkShell1Enemies
    
    mov al, startXPos
    mov xPos, al
    mov al, startYPos
    mov yPos, al
    mov isJumping, 0
    mov verticalSpeed, 0
    jmp checkShell2
    
checkShell1Enemies:
    cmp goomba1_alive, 0
    je checkShell1G2
    
    movzx eax, shell1X
    movzx ebx, goomba1X
    sub eax, ebx
    cmp eax, 0
    jge shell1G1Pos
    neg eax

shell1G1Pos:
    cmp eax, 2
    jg checkShell1G2
    
    movzx eax, shell1Y
    movzx ebx, goomba1Y
    cmp eax, ebx
    jne checkShell1G2
    
    mov goomba1_alive, 0
    call AddShellComboPoints
    
checkShell1G2:
    cmp goomba2_alive, 0
    je checkShell1G3
    
    movzx eax, shell1X
    movzx ebx, goomba2X
    sub eax, ebx
    cmp eax, 0
    jge shell1G2Pos
    neg eax

shell1G2Pos:
    cmp eax, 2
    jg checkShell1G3
    
    movzx eax, shell1Y
    movzx ebx, goomba2Y
    cmp eax, ebx
    jne checkShell1G3
    
    mov goomba2_alive, 0
    call AddShellComboPoints
    
checkShell1G3:
    cmp goomba3_alive, 0
    je checkShell1K1
    
    movzx eax, shell1X
    movzx ebx, goomba3X
    sub eax, ebx
    cmp eax, 0
    jge shell1G3Pos
    neg eax

shell1G3Pos:
    cmp eax, 2
    jg checkShell1K1
    
    movzx eax, shell1Y
    movzx ebx, goomba3Y
    cmp eax, ebx
    jne checkShell1K1
    
    mov goomba3_alive, 0
    call AddShellComboPoints
    
checkShell1K1:
    cmp koopa1Alive, 0
    je checkShell1K2
    
    movzx eax, shell1X
    movzx ebx, koopa1X
    sub eax, ebx
    cmp eax, 0
    jge shell1K1Pos
    neg eax

shell1K1Pos:
    cmp eax, 2
    jg checkShell1K2
    
    movzx eax, shell1Y
    movzx ebx, koopa1Y
    cmp eax, ebx
    jne checkShell1K2
    
    cmp koopa1State, 1
    je shell1HitWalkingK1

    mov koopa1Alive, 0
    call AddShellComboPoints
    jmp checkShell1K2
    
shell1HitWalkingK1:
    mov koopa1State, 0
    call AddShellComboPoints
    jmp checkShell1K2
 
checkShell1K2:
    cmp koopa2Alive, 0
    je checkShell1K3
    
    movzx eax, shell1X
    movzx ebx, koopa2X
    sub eax, ebx
    cmp eax, 0
    jge shell1K2Pos
    neg eax

shell1K2Pos:
    cmp eax, 2
    jg checkShell1K3
    
    movzx eax, shell1Y
    movzx ebx, koopa2Y
    cmp eax, ebx
    jne checkShell1K3
    
    cmp koopa2State, 1
    je shell1HitWalkingK2

    mov koopa2Alive, 0
    call AddShellComboPoints
    jmp checkShell1K3
    
shell1HitWalkingK2:
    mov koopa2State, 0
    call AddShellComboPoints
    jmp checkShell1K3
    
checkShell1K3:
    cmp koopa3Alive, 0
    je checkShell2
    
    movzx eax, shell1X
    movzx ebx, koopa3X
    sub eax, ebx
    cmp eax, 0
    jge shell1K3Pos
    neg eax

shell1K3Pos:
    cmp eax, 2
    jg checkShell2
    
    movzx eax, shell1Y
    movzx ebx, koopa3Y
    cmp eax, ebx
    jne checkShell2
    
    cmp koopa3State, 1
    je shell1HitWalkingK3

    mov koopa3Alive, 0
    call AddShellComboPoints
    jmp checkShell2
    
shell1HitWalkingK3:
    mov koopa3State, 0
    call AddShellComboPoints
    jmp checkShell2
    
checkShell2:
    cmp shell2Active, 0
    je checkShell3
    
    movzx eax, xPos
    movzx ebx, shell2X
    sub eax, ebx
    cmp eax, 0
    jge shell2MarioPos
    neg eax

shell2MarioPos:
    cmp eax, 2
    jg checkShell2Enemies
    
    movzx eax, yPos
    movzx ebx, shell2Y
    cmp eax, ebx
    jne checkShell2Enemies
    
    mov al, startXPos
    mov xPos, al
    mov al, startYPos
    mov yPos, al
    mov isJumping, 0
    mov verticalSpeed, 0
    jmp checkShell3
    
checkShell2Enemies:
    cmp goomba1_alive, 0
    je checkShell2G2
    
    movzx eax, shell2X
    movzx ebx, goomba1X
    sub eax, ebx
    cmp eax, 0
    jge shell2G1Pos
    neg eax

shell2G1Pos:
    cmp eax, 2
    jg checkShell2G2
    
    movzx eax, shell2Y
    movzx ebx, goomba1Y
    cmp eax, ebx
    jne checkShell2G2
    
    mov goomba1_alive, 0
    call AddShellComboPoints
    
checkShell2G2:
    cmp goomba2_alive, 0
    je checkShell2G3
    
    movzx eax, shell2X
    movzx ebx, goomba2X
    sub eax, ebx
    cmp eax, 0
    jge shell2G2Pos
    neg eax

shell2G2Pos:
    cmp eax, 2
    jg checkShell2G3
    
    movzx eax, shell2Y
    movzx ebx, goomba2Y
    cmp eax, ebx
    jne checkShell2G3
    
    mov goomba2_alive, 0
    call AddShellComboPoints
    
checkShell2G3:
    cmp goomba3_alive, 0
    je checkShell2K1
    
    movzx eax, shell2X
    movzx ebx, goomba3X
    sub eax, ebx
    cmp eax, 0
    jge shell2G3Pos
    neg eax

shell2G3Pos:
    cmp eax, 2
    jg checkShell2K1
    
    movzx eax, shell2Y
    movzx ebx, goomba3Y
    cmp eax, ebx
    jne checkShell2K1
    
    mov goomba3_alive, 0
    call AddShellComboPoints
    
checkShell2K1:
    cmp koopa1Alive, 0
    je checkShell2K2
    
    movzx eax, shell2X
    movzx ebx, koopa1X
    sub eax, ebx
    cmp eax, 0
    jge shell2K1Pos
    neg eax

shell2K1Pos:
    cmp eax, 2
    jg checkShell2K2
    
    movzx eax, shell2Y
    movzx ebx, koopa1Y
    cmp eax, ebx
    jne checkShell2K2
    
    cmp koopa1State, 1
    je shell2HitWalkingK1

    mov koopa1Alive, 0
    call AddShellComboPoints
    jmp checkShell2K2
    
shell2HitWalkingK1:

    mov koopa1State, 0
    call AddShellComboPoints
    jmp checkShell2K2
    
checkShell2K2:
    cmp koopa2Alive, 0
    je checkShell2K3
    
    movzx eax, shell2X
    movzx ebx, koopa2X
    sub eax, ebx
    cmp eax, 0
    jge shell2K2Pos
    neg eax

shell2K2Pos:
    cmp eax, 2
    jg checkShell2K3
    
    movzx eax, shell2Y
    movzx ebx, koopa2Y
    cmp eax, ebx
    jne checkShell2K3
    
    cmp koopa2State, 1
    je shell2HitWalkingK2
    mov koopa2Alive, 0
    call AddShellComboPoints
    jmp checkShell2K3
    
shell2HitWalkingK2:
    mov koopa2State, 0
    call AddShellComboPoints
    jmp checkShell2K3
    
checkShell2K3:
    cmp koopa3Alive, 0
    je checkShell3
    
    movzx eax, shell2X
    movzx ebx, koopa3X
    sub eax, ebx
    cmp eax, 0
    jge shell2K3Pos
    neg eax

shell2K3Pos:
    cmp eax, 2
    jg checkShell3
    
    movzx eax, shell2Y
    movzx ebx, koopa3Y
    cmp eax, ebx
    jne checkShell3
    
    cmp koopa3State, 1
    je shell2HitWalkingK3

    mov koopa3Alive, 0
    call AddShellComboPoints
    jmp checkShell3
    
shell2HitWalkingK3:
    mov koopa3State, 0
    call AddShellComboPoints
    jmp checkShell3
    
checkShell3:
    cmp shell3Active, 0
    je shellCollisionsDone
    
    movzx eax, xPos
    movzx ebx, shell3X
    sub eax, ebx
    cmp eax, 0
    jge shell3MarioPos
    neg eax

shell3MarioPos:
    cmp eax, 2
    jg checkShell3Enemies
    
    movzx eax, yPos
    movzx ebx, shell3Y
    cmp eax, ebx
    jne checkShell3Enemies
    
    mov al, startXPos
    mov xPos, al
    mov al, startYPos
    mov yPos, al
    mov isJumping, 0
    mov verticalSpeed, 0
    jmp shellCollisionsDone
    
checkShell3Enemies:
    cmp goomba1_alive, 0
    je checkShell3G2
    
    movzx eax, shell3X
    movzx ebx, goomba1X
    sub eax, ebx
    cmp eax, 0
    jge shell3G1Pos
    neg eax

shell3G1Pos:
    cmp eax, 2
    jg checkShell3G2
    
    movzx eax, shell3Y
    movzx ebx, goomba1Y
    cmp eax, ebx
    jne checkShell3G2
    
    mov goomba3_alive, 0
    call AddShellComboPoints
    
checkShell3G2:
    cmp goomba2_alive, 0
    je checkShell3G3
    
    movzx eax, shell3X
    movzx ebx, goomba2X
    sub eax, ebx
    cmp eax, 0
    jge shell3G2Pos
    neg eax

shell3G2Pos:
    cmp eax, 2
    jg checkShell3G3
    
    movzx eax, shell3Y
    movzx ebx, goomba2Y
    cmp eax, ebx
    jne checkShell3G3
    
    mov goomba2_alive, 0
    call AddShellComboPoints
    
checkShell3G3:
    cmp goomba3_alive, 0
    je checkShell3K1
    
    movzx eax, shell3X
    movzx ebx, goomba3X
    sub eax, ebx
    cmp eax, 0
    jge shell3G3Pos
    neg eax

shell3G3Pos:
    cmp eax, 2
    jg checkShell3K1
    
    movzx eax, shell3Y
    movzx ebx, goomba3Y
    cmp eax, ebx
    jne checkShell3K1
    
    mov goomba3_alive, 0
    call AddShellComboPoints
    
checkShell3K1:
    cmp koopa1Alive, 0
    je checkShell3K2
    
    movzx eax, shell3X
    movzx ebx, koopa1X
    sub eax, ebx
    cmp eax, 0
    jge shell3K1Pos
    neg eax

shell3K1Pos:
    cmp eax, 2
    jg checkShell3K2
    
    movzx eax, shell3Y
    movzx ebx, koopa1Y
    cmp eax, ebx
    jne checkShell3K2
    
    cmp koopa1State, 1
    je shell3HitWalkingK1
    mov koopa1Alive, 0
    call AddShellComboPoints
    jmp checkShell3K2
    
shell3HitWalkingK1:
    mov koopa1State, 0
    call AddShellComboPoints
    jmp checkShell3K2
    
checkShell3K2:
    cmp koopa2Alive, 0
    je checkShell3K3
    
    movzx eax, shell3X
    movzx ebx, koopa2X
    sub eax, ebx
    cmp eax, 0
    jge shell3K2Pos
    neg eax

shell3K2Pos:
    cmp eax, 2
    jg checkShell3K3
    
    movzx eax, shell3Y
    movzx ebx, koopa2Y
    cmp eax, ebx
    jne checkShell3K3
    
    cmp koopa2State, 1
    je shell3HitWalkingK2
    mov koopa2Alive, 0
    call AddShellComboPoints
    jmp checkShell3K3
    
shell3HitWalkingK2:
    mov koopa2State, 0
    call AddShellComboPoints
    jmp checkShell3K3
    
checkShell3K3:
    cmp koopa3Alive, 0
    je shellCollisionsDone
    
    movzx eax, shell3X
    movzx ebx, koopa3X
    sub eax, ebx
    cmp eax, 0
    jge shell3K3Pos
    neg eax

shell3K3Pos:
    cmp eax, 2
    jg shellCollisionsDone
    
    movzx eax, shell3Y
    movzx ebx, koopa3Y
    cmp eax, ebx
    jne shellCollisionsDone
    
    cmp koopa3State, 1
    je shell3HitWalkingK3

    mov koopa3Alive, 0
    call AddShellComboPoints
    jmp shellCollisionsDone
    
shell3HitWalkingK3:
    mov koopa3State, 0
    call AddShellComboPoints
    jmp shellCollisionsDone
    
shellCollisionsDone:
    ret
CheckShellCollisions ENDP

AddShellComboPoints PROC
    mov al, shell_combo_counter
    
    cmp al, 0
    je firstKill
    cmp al, 1
    je secondKill
    cmp al, 2
    je thirdKill
    add score, 800
    jmp incrementCombo
    
firstKill:
    add score, 100
    jmp incrementCombo
    
secondKill:
    add score, 200
    jmp incrementCombo
    
thirdKill:
    add score, 400
    
incrementCombo:
    inc shell_combo_counter
    ret
AddShellComboPoints ENDP

UpdateMushroom PROC
    cmp mushroomActive, 0
    je mushroomNotActive
    
    movsx eax, mushroomDir
    movsx ebx, mushroomX
    add ebx, eax
    
    cmp bl, 0
    jle reverseMushroom
    cmp bl, 119
    jge reverseMushroom
    mov mushroomX, bl
    jmp applyMushroomGravity
    
reverseMushroom:
    neg mushroomDir
    
applyMushroomGravity:
    movzx eax, mushroomY
    cmp al, 25            
    jge mushroomOnGround
    
    push ecx
    push esi
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, mushroomX
    mov xPos, al
    mov al, mushroomY
    mov yPos, al
    
    call CheckPlatformCollision
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    pop esi
    pop ecx
    
    cmp cl, 1
    je mushroomOnPlatform
    
    inc mushroomY
    jmp mushroomNotActive
    
mushroomOnGround:
    mov mushroomY, 25
    jmp mushroomNotActive
    
mushroomOnPlatform:
    
mushroomNotActive:
    ret
UpdateMushroom ENDP



DrawMushroom PROC
    cmp mushroomActive, 0
    je skipDrawMushroom
    
    mov dl, mushroomX
    mov dh, mushroomY
    call Gotoxy
    
    mov eax, red + (red * 16)
    call SetTextColor
    mov al, 'S'
    call WriteChar
    
    inc dl
    call Gotoxy
    mov al, 'M'
    call WriteChar
    
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipDrawMushroom:
    ret
DrawMushroom ENDP

EraseMushroom PROC
    cmp mushroomActive, 0
    je skipEraseMushroom
    
    mov dl, mushroomX
    mov dh, mushroomY
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, mushroomX
    mov xPos, al
    mov al, mushroomY
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseMushroom1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseMushroom1WithPlatform
    mov al, ' '
    call WriteChar
    jmp eraseMushroom2
    
eraseMushroom1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp eraseMushroom2
    
eraseMushroom1WithPlatform:
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
eraseMushroom2:
    mov dl, mushroomX
    inc dl
    mov dh, mushroomY
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, mushroomX
    inc al
    mov xPos, al
    mov al, mushroomY
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseMushroom2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseMushroom2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseMushroom
    
eraseMushroom2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16) 
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseMushroom
    
eraseMushroom2WithPlatform:
    mov eax, yellow + (yellow * 16) 
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipEraseMushroom:
    ret
EraseMushroom ENDP

CheckMushroomCollision PROC
    cmp mushroomActive, 0
    je noMushroomCollision
    
    movzx eax, xPos
    movzx ebx, mushroomX
    sub eax, ebx
    
    cmp eax, 0
    jge mushroomXPositive
    neg eax

mushroomXPositive:
    cmp eax, 3           
    jg noMushroomCollision
    
    movzx eax, yPos
    movzx ebx, mushroomY
    sub eax, ebx
    
    cmp eax, 0
    jge mushroomYPositive
    neg eax


mushroomYPositive:
    cmp eax, 2
    jg noMushroomCollision
    
    mov mushroomActive, 0
    mov marioState, 1    
    add score, 1000

    call PlayPowerupSound
    
noMushroomCollision:
    ret
CheckMushroomCollision ENDP

DrawCoins PROC
    mov eax, yellow + (blue * 16)
    call SetTextColor
    
    movzx ecx, numCoins
    mov esi, 0
    
drawCoinLoop:
    lea ebx, coinCollected
    add ebx, esi
    mov al, BYTE PTR [ebx]
    cmp al, 1
    je skipThisCoin
    
    lea ebx, coinXPositions
    add ebx, esi
    mov dl, BYTE PTR [ebx]
    
    lea ebx, coinYPositions
    add ebx, esi
    mov dh, BYTE PTR [ebx]
    
    call Gotoxy
    mov al, '$'
    call WriteChar
    
skipThisCoin:
    inc esi
    dec ecx
    cmp ecx, 0
    jne drawCoinLoop
    
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawCoins ENDP

EraseCoins PROC
    ret
EraseCoins ENDP

CheckCoinCollision PROC
    movzx ecx, numCoins
    mov esi, 0
    
checkCoinLoop:
    lea ebx, coinCollected
    add ebx, esi
    mov al, BYTE PTR [ebx]
    cmp al, 1
    je skipCoinCheck
    
    lea ebx, coinXPositions
    add ebx, esi
    mov al, BYTE PTR [ebx]
    movzx edx, xPos
    
    sub al, dl
    cmp al, 0
    jge coinXPositive
    neg al

coinXPositive:
    cmp coin_magnet_active, 1
    je check_magnet_range
    cmp al, 2
    jg skipCoinCheck
    jmp check_y_distance

check_magnet_range:
    cmp al, 3
    jg skipCoinCheck

check_y_distance:
    lea ebx, coinYPositions
    add ebx, esi
    mov al, BYTE PTR [ebx]
    movzx edx, yPos
    
    sub al, dl
    cmp al, 0
    jge coinYPositive
    neg al

coinYPositive:
    cmp coin_magnet_active, 1
    je check_magnet_y_range
    cmp al, 2
    jg skipCoinCheck
    jmp collect_the_coin

check_magnet_y_range:
    cmp al, 3
    jg skipCoinCheck

collect_the_coin:
    push ecx
    push esi
    
    lea ebx, coinXPositions
    add ebx, esi
    mov dl, BYTE PTR [ebx]
    
    lea ebx, coinYPositions
    add ebx, esi
    mov dh, BYTE PTR [ebx]
    
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    lea ebx, coinXPositions
    add ebx, [esp + 4]
    mov al, BYTE PTR [ebx]
    mov xPos, al
    
    lea ebx, coinYPositions
    add ebx, [esp + 4]
    mov al, BYTE PTR [ebx]
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseCoinOnPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseCoinOnPlatform
    
    mov al, ' '
    call WriteChar
    jmp coinErased
    
eraseCoinOnPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (blue * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp coinErased
    
eraseCoinOnPlatform:
    mov eax, yellow + (blue * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
coinErased:
    pop esi
    pop ecx
    
    lea ebx, coinCollected
    add ebx, esi
    mov BYTE PTR [ebx], 1
    
    inc coins
    add score, 300

    call PlayCoinSoundSequence
    
    jmp coinCollected_done
    
skipCoinCheck:
    inc esi
    dec ecx
    cmp ecx, 0
    jne checkCoinLoop
    
coinCollected_done:
    ret
CheckCoinCollision ENDP

DrawMysteryBlocks PROC
    movzx ecx, numMysteryBlocks
    mov esi, 0
    
drawBlockLoop:
    lea ebx, mysteryBlockHit
    add ebx, esi
    mov al, BYTE PTR [ebx]
    push eax
    
    lea ebx, mysteryBlockXPos
    add ebx, esi
    movzx edx, BYTE PTR [ebx]
    push edx 
    
    lea ebx, mysteryBlockYPos
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    push ebx 
    
    mov ecx, 2
    
drawBlockRowLoop:
    pop ebx   
    pop edx   
    push edx    
    push ebx   
    
    mov dh, bl
    mov dl, byte ptr [esp + 4]
    call Gotoxy
    
    mov al, byte ptr [esp + 8]  
    cmp al, 1
    je setGrayColor
    
    mov eax, magenta + (magenta * 16)
    call SetTextColor
    jmp drawBlockChars
    
setGrayColor:
    mov eax, gray + (black * 16)
    call SetTextColor
    
drawBlockChars:
    push ecx
    mov ecx, 2

drawCharLoop:
    mov al, byte ptr [esp + 12]  
    cmp al, 1
    je drawX
    
    mov al, '?'
    call WriteChar
    jmp nextChar
    
drawX:
    mov al, 'X'
    call WriteChar
    
nextChar:
    loop drawCharLoop
    pop ecx
    
    pop ebx     
    pop edx   
    inc ebx     
    push edx
    push ebx
    
    dec ecx
    cmp ecx, 0
    jne drawBlockRowLoop
    
    pop ebx
    pop edx
    pop eax
    
    inc esi
    movzx ecx, numMysteryBlocks
    sub ecx, esi
    cmp ecx, 0
    jne drawBlockLoop
    
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawMysteryBlocks ENDP

EraseMysteryBlocks PROC
    movzx ecx, numMysteryBlocks
    mov esi, 0
    
eraseBlockOuterLoop:
    push ecx
    push esi
    
    lea ebx, mysteryBlockXPos
    add ebx, esi
    movzx edx, BYTE PTR [ebx]
    push edx  ; Save X position
    
    lea ebx, mysteryBlockYPos
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    push ebx  ; Save Y position
    
    mov ecx, 2  ; 2 rows
    
eraseBlockRowLoop:
    pop ebx     ; Get Y
    pop edx     ; Get X
    push edx    ; Save X
    push ebx    ; Save Y
    
    mov dh, bl
    mov dl, byte ptr [esp]
    call Gotoxy
    
    push ecx
    mov ecx, 2

eraseCharLoop:
    mov al, ' '
    call WriteChar
    loop eraseCharLoop
    pop ecx
    
    pop ebx   
    pop edx 
    inc ebx     
    push edx
    push ebx
    
    dec ecx
    cmp ecx, 0
    jne eraseBlockRowLoop
    
    pop ebx
    pop edx
    
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne eraseBlockOuterLoop
    
    ret
EraseMysteryBlocks ENDP

CheckMysteryBlockCollision PROC 
    cmp verticalSpeed, 0
    jge noBlockHit          
    
    movzx ecx, numMysteryBlocks
    mov esi, 0
    
checkBlockLoop:
    push esi
    
    lea ebx, mysteryBlockHit
    add ebx, esi
    mov al, BYTE PTR [ebx]
    cmp al, 1
    je skipBlockCheckPop
    
    lea ebx, mysteryBlockXPos
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    movzx edx, xPos
    
    cmp edx, ebx
    jl skipBlockCheckPop    
    add ebx, 1
    cmp edx, ebx
    jg skipBlockCheckPop     
    
    lea ebx, mysteryBlockYPos
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    add ebx, 2            
    movzx edx, yPos
    
    cmp edx, ebx
    jne skipBlockCheckPop
    
    lea ebx, mysteryBlockHit
    add ebx, esi
    mov BYTE PTR [ebx], 1
    
    lea ebx, mysteryBlockType
    add ebx, esi
    mov al, BYTE PTR [ebx]
    
    cmp al, 0
    je blockHasCoin
    
    mov al, byte ptr [marioPowerupBlock]
    movzx eax, al
    cmp esi, eax
    je spawnMushroom
    
    mov al, byte ptr [marioStarBlock]
    movzx eax, al
    cmp esi, eax
    je spawnStar
    
    mov al, byte ptr [fireFlowerBlock]
    movzx eax, al
    cmp esi, eax
    je spawnFireFlower
    jmp blockHitDone
    
spawnMushroom:
    mov mushroomActive, 1

    call PlaySecretSound
    
    lea ebx, mysteryBlockXPos
    add ebx, esi
    mov al, BYTE PTR [ebx]
    mov mushroomX, al
    
    lea ebx, mysteryBlockYPos
    add ebx, esi
    mov al, BYTE PTR [ebx]
    dec al                  
    mov mushroomY, al
    
    mov mushroomDir, 1    
    jmp blockHitDone

spawnStar:
    mov starActive, 1

    call PlaySecretSound
    
    lea ebx, mysteryBlockXPos
    add ebx, esi
    mov al, BYTE PTR [ebx]
    mov starX, al
    
    lea ebx, mysteryBlockYPos
    add ebx, esi
    mov al, BYTE PTR [ebx]
    dec al                  
    mov starY, al
    
    mov starDir, 1      
    jmp blockHitDone

    spawnFireFlower:
    mov fireFlowerActive, 1

    call PlaySecretSound
    
    lea ebx, mysteryBlockXPos
    add ebx, esi
    mov al, BYTE PTR [ebx]
    mov fireFlowerX, al
    
    lea ebx, mysteryBlockYPos
    add ebx, esi
    mov al, BYTE PTR [ebx]
    dec al               
    mov fireFlowerY, al
    jmp blockHitDone
    
blockHasCoin:
    inc coins
    add score, 200
    
blockHitDone:
    call PlayBlockBreakSound

    mov verticalSpeed, 1
    pop esi               
    jmp noBlockHit
    
skipBlockCheckPop:
    pop esi             
    
skipBlockCheck:
    inc esi
    dec ecx
    cmp ecx, 0
    jne checkBlockLoop
    
noBlockHit:
    ret
CheckMysteryBlockCollision ENDP

UpdateStar PROC
    cmp starActive, 0
    je starNotActive
    
    movsx eax, starDir
    movsx ebx, starX
    add ebx, eax
    
    cmp bl, 0
    jle reverseStar
    cmp bl, 119
    jge reverseStar
    mov starX, bl
    jmp applyStarGravity
    
reverseStar:
    neg starDir
    
applyStarGravity:
    movzx eax, starY
    cmp al, 25           
    jge starOnGround

    push ecx
    push esi
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, starX
    mov xPos, al
    mov al, starY
    mov yPos, al
    
    call CheckPlatformCollision
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    pop esi
    pop ecx
    
    cmp cl, 1
    je starOnPlatform
    
    inc starY
    jmp starNotActive
    
starOnGround:
    mov starY, 25
    jmp starNotActive
    
starOnPlatform:
    
starNotActive:
    ret
UpdateStar ENDP

DrawStar PROC
    cmp starActive, 0
    je skipDrawStar
    
    mov dl, starX
    mov dh, starY
    call Gotoxy
    
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, '*'
    call WriteChar
    
    inc dl
    call Gotoxy
    mov al, '*'
    call WriteChar
    
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipDrawStar:
    ret
DrawStar ENDP

EraseStar PROC
    cmp starActive, 0
    je skipEraseStar
    
    mov dl, starX
    mov dh, starY
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, starX
    mov xPos, al
    mov al, starY
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseStar1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseStar1WithPlatform
    mov al, ' '
    call WriteChar
    jmp eraseStar2
    
eraseStar1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp eraseStar2
    
eraseStar1WithPlatform:
    mov eax, yellow + (yellow * 16) 
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
eraseStar2:
    mov dl, starX
    inc dl
    mov dh, starY
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, starX
    inc al
    mov xPos, al
    mov al, starY
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseStar2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseStar2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseStar
    
eraseStar2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16) 
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseStar
    
eraseStar2WithPlatform:
    mov eax, yellow + (yellow * 16) 
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipEraseStar:
    ret
EraseStar ENDP

CheckStarCollision PROC
    cmp starActive, 0
    je noStarCollision
    
    movzx eax, xPos
    movzx ebx, starX
    sub eax, ebx
    
    cmp eax, 0
    jge starXPositive
    neg eax

starXPositive:
    cmp eax, 3           
    jg noStarCollision
    
    movzx eax, yPos
    movzx ebx, starY
    sub eax, ebx
    
    cmp eax, 0
    jge starYPositive
    neg eax

starYPositive:
    cmp eax, 2
    jg noStarCollision
    
    mov starActive, 0
    mov marioStarMode, 1    
    mov starTimeLeft, 10  
    add score, 1000

    call PlayPowerupSound
    
noStarCollision:
    ret
CheckStarCollision ENDP

KillGoombasWithStar PROC
    cmp goomba1_alive, 0
    je checkStarG2
    
    movzx eax, xPos
    movzx ebx, goomba1X
    sub eax, ebx
    cmp eax, 0
    jge starG1Pos
    neg eax

starG1Pos:
    cmp eax, 2
    jg checkStarG2
    
    movzx eax, yPos
    movzx ebx, goomba1Y
    cmp eax, ebx
    jne checkStarG2
    
    mov goomba1_alive, 0
    add score, 200
    call PlayEnemySound 
    
checkStarG2:
    cmp goomba2_alive, 0
    je checkStarG3
    
    movzx eax, xPos
    movzx ebx, goomba2X
    sub eax, ebx
    cmp eax, 0
    jge starG2Pos
    neg eax

starG2Pos:
    cmp eax, 2
    jg checkStarG3
    
    movzx eax, yPos
    movzx ebx, goomba2Y
    cmp eax, ebx
    jne checkStarG3
    
    mov goomba2_alive, 0
    add score, 200
    call PlayEnemySound 
    
checkStarG3:
    cmp goomba3_alive, 0
    je starGoombasDone
    
    movzx eax, xPos
    movzx ebx, goomba3X
    sub eax, ebx
    cmp eax, 0
    jge starG3Pos
    neg eax

starG3Pos:
    cmp eax, 2
    jg starGoombasDone
    
    movzx eax, yPos
    movzx ebx, goomba3Y
    cmp eax, ebx
    jne starGoombasDone
    
    mov goomba3_alive, 0
    add score, 200
    call PlayEnemySound 
    
starGoombasDone:
    ret
KillGoombasWithStar ENDP

KillKoopasWithStar PROC
    cmp koopa1Alive, 0
    je checkStarK2
    
    movzx eax, xPos
    movzx ebx, koopa1X
    sub eax, ebx
    cmp eax, 0
    jge starK1Pos
    neg eax

starK1Pos:
    cmp eax, 2
    jg checkStarK2
    
    movzx eax, yPos
    movzx ebx, koopa1Y
    cmp eax, ebx
    jne checkStarK2
    
    mov koopa1Alive, 0
    add score, 200
    call PlayEnemySound 

    
checkStarK2:
    cmp koopa2Alive, 0
    je checkStarK3
    
    movzx eax, xPos
    movzx ebx, koopa2X
    sub eax, ebx
    cmp eax, 0
    jge starK2Pos
    neg eax


starK2Pos:
    cmp eax, 2
    jg checkStarK3
    
    movzx eax, yPos
    movzx ebx, koopa2Y
    cmp eax, ebx
    jne checkStarK3
    
    mov koopa2Alive, 0
    add score, 200
    call PlayEnemySound 
    
checkStarK3:
    cmp koopa3Alive, 0
    je starKoopasDone
    
    movzx eax, xPos
    movzx ebx, koopa3X
    sub eax, ebx
    cmp eax, 0
    jge starK3Pos
    neg eax

starK3Pos:
    cmp eax, 2
    jg starKoopasDone
    
    movzx eax, yPos
    movzx ebx, koopa3Y
    cmp eax, ebx
    jne starKoopasDone
    
    mov koopa3Alive, 0
    add score, 200
    call PlayEnemySound 
   
starKoopasDone:
    ret
KillKoopasWithStar ENDP

UpdateFireFlower PROC
    cmp fireFlowerActive, 0
    je fireFlowerNotActive
    
    movzx eax, fireFlowerY
    cmp al, 25            
    jge fireFlowerOnGround
    
    push ecx
    push esi
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, fireFlowerX
    mov xPos, al
    mov al, fireFlowerY
    mov yPos, al
    
    call CheckPlatformCollision
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    pop esi
    pop ecx
    
    cmp cl, 1
    je fireFlowerOnPlatform
    
    inc fireFlowerY
    jmp fireFlowerNotActive
    
fireFlowerOnGround:
    mov fireFlowerY, 25
    jmp fireFlowerNotActive
    
fireFlowerOnPlatform:
    
fireFlowerNotActive:
    ret
UpdateFireFlower ENDP

DrawFireFlower PROC
    cmp fireFlowerActive, 0
    je skipDrawFireFlower
    
    mov dl, fireFlowerX
    mov dh, fireFlowerY
    call Gotoxy
    
    mov eax, red + (red * 16)
    call SetTextColor
    mov al, 'F'
    call WriteChar
    
    inc dl
    call Gotoxy
    mov al, 'F'
    call WriteChar
    
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipDrawFireFlower:
    ret
DrawFireFlower ENDP

EraseFireFlower PROC
    cmp fireFlowerActive, 0
    je skipEraseFireFlower
    
    mov dl, fireFlowerX
    mov dh, fireFlowerY
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, fireFlowerX
    mov xPos, al
    mov al, fireFlowerY
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseFireFlower1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseFireFlower1WithPlatform
    mov al, ' '
    call WriteChar
    jmp eraseFireFlower2
    
eraseFireFlower1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp eraseFireFlower2
    
eraseFireFlower1WithPlatform:
    mov eax, yellow + (yellow * 16)  
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
eraseFireFlower2:
    mov dl, fireFlowerX
    inc dl
    mov dh, fireFlowerY
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, fireFlowerX
    inc al
    mov xPos, al
    mov al, fireFlowerY
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseFireFlower2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseFireFlower2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseFireFlower
    
eraseFireFlower2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16) 
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseFireFlower
    
eraseFireFlower2WithPlatform:
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipEraseFireFlower:
    ret
EraseFireFlower ENDP

CheckFireFlowerCollision PROC
    cmp fireFlowerActive, 0
    je noFireFlowerCollision
    
    cmp marioState, 1
    jne noFireFlowerCollision
    
    movzx eax, xPos
    movzx ebx, fireFlowerX
    sub eax, ebx
    
    cmp eax, 0
    jge fireFlowerXPositive
    neg eax


fireFlowerXPositive:
    cmp eax, 3           
    jg noFireFlowerCollision
    
    movzx eax, yPos
    movzx ebx, fireFlowerY
    sub eax, ebx
    
    cmp eax, 0
    jge fireFlowerYPositive
    neg eax


fireFlowerYPositive:
    cmp eax, 2
    jg noFireFlowerCollision
    
    mov fireFlowerActive, 0
    mov marioFireMode, 1   
    mov fireballsLeft, 2
    add score, 1000

    call PlayPowerupSound
    
noFireFlowerCollision:
    ret
CheckFireFlowerCollision ENDP

ShootFireball PROC
    cmp marioFireMode, 1
    jne cantShoot
    cmp fireballsLeft, 0
    jle cantShoot
    
    cmp fireball1Active, 0
    je useFireball1
    
    cmp fireball2Active, 0
    je useFireball2
    
    jmp cantShoot
    
useFireball1:
    mov fireball1Active, 1
    mov al, xPos
    mov fireball1X, al
    mov al, yPos
    mov fireball1Y, al
    mov fireball1Dir, 1   
    dec fireballsLeft

    call PlayBlockBreakSound
    
    cmp fireballsLeft, 0
    jne cantShoot
    mov marioFireMode, 0   
    jmp cantShoot
    
useFireball2:
    mov fireball2Active, 1
    mov al, xPos
    mov fireball2X, al
    mov al, yPos
    mov fireball2Y, al
    mov fireball2Dir, 1    
    dec fireballsLeft

    call PlayBlockBreakSound
    
    cmp fireballsLeft, 0
    jne cantShoot
    mov marioFireMode, 0   
   
cantShoot:
    ret
ShootFireball ENDP

UpdateFireballs PROC
    cmp fireball1Active, 0
    je skipFireball1
    
    movsx eax, fireball1Dir
    movsx ebx, fireball1Speed
    imul eax, ebx
    movsx ebx, fireball1X
    add ebx, eax
    
    cmp bl, 0
    jl deactivateFireball1
    cmp bl, 119
    jg deactivateFireball1
    
    mov fireball1X, bl
    jmp skipFireball1
    
deactivateFireball1:
    mov fireball1Active, 0
    
skipFireball1:
    cmp fireball2Active, 0
    je skipFireball2
    
    movsx eax, fireball2Dir
    movsx ebx, fireball2Speed
    imul eax, ebx
    movsx ebx, fireball2X
    add ebx, eax
    
    cmp bl, 0
    jl deactivateFireball2
    cmp bl, 119
    jg deactivateFireball2
    
    mov fireball2X, bl
    jmp skipFireball2
    
deactivateFireball2:
    mov fireball2Active, 0
    
skipFireball2:
    ret
UpdateFireballs ENDP

DrawFireballs PROC
    cmp fireball1Active, 0
    je skipDrawFireball1
    mov dl, fireball1X
    mov dh, fireball1Y
    call Gotoxy
    mov eax, red + (red * 16)
    call SetTextColor
    mov al, 'F'
    call WriteChar
skipDrawFireball1:
    
    cmp fireball2Active, 0
    je skipDrawFireball2
    mov dl, fireball2X
    mov dh, fireball2Y
    call Gotoxy
    mov eax, red + (red * 16)
    call SetTextColor
    mov al, 'F'
    call WriteChar


skipDrawFireball2:
    
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawFireballs ENDP

EraseFireballs PROC
    cmp fireball1Active, 0
    je skipEraseFireball1
    mov dl, fireball1X
    mov dh, fireball1Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, fireball1X
    mov xPos, al
    mov al, fireball1Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseFireball1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseFireball1WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseFireball1
    
eraseFireball1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseFireball1
    
eraseFireball1WithPlatform:
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipEraseFireball1:
    
    cmp fireball2Active, 0
    je skipEraseFireball2
    mov dl, fireball2X
    mov dh, fireball2Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, fireball2X
    mov xPos, al
    mov al, fireball2Y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseFireball2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseFireball2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseFireball2
    
eraseFireball2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skipEraseFireball2
    
eraseFireball2WithPlatform:
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
skipEraseFireball2:
    
    ret
EraseFireballs ENDP

CheckFireballCollisions PROC    
    cmp fireball1Active, 0
    je checkFireball2Collisions
    
    cmp goomba1_alive, 0
    je checkF1G2
    
    movzx eax, fireball1X
    movzx ebx, goomba1X
    sub eax, ebx
    cmp eax, 0
    jge f1g1Pos
    neg eax

f1g1Pos:
    cmp eax, 2
    jg checkF1G2
    
    movzx eax, fireball1Y
    movzx ebx, goomba1Y
    cmp eax, ebx
    jne checkF1G2
    
    mov goomba1_alive, 0
    mov fireball1Active, 0
    add score, 200
    
checkF1G2:
    cmp goomba2_alive, 0
    je checkF1G3
    
    movzx eax, fireball1X
    movzx ebx, goomba2X
    sub eax, ebx
    cmp eax, 0
    jge f1g2Pos
    neg eax


f1g2Pos:
    cmp eax, 2
    jg checkF1G3
    
    movzx eax, fireball1Y
    movzx ebx, goomba2Y
    cmp eax, ebx
    jne checkF1G3
    
    mov goomba2_alive, 0
    mov fireball1Active, 0
    add score, 200
    
checkF1G3:
    cmp goomba3_alive, 0
    je checkF1K1
    
    movzx eax, fireball1X
    movzx ebx, goomba3X
    sub eax, ebx
    cmp eax, 0
    jge f1g3Pos
    neg eax


f1g3Pos:
    cmp eax, 2
    jg checkF1K1
    
    movzx eax, fireball1Y
    movzx ebx, goomba3Y
    cmp eax, ebx
    jne checkF1K1
    
    mov goomba3_alive, 0
    mov fireball1Active, 0
    add score, 200
    
checkF1K1:
    cmp koopa1Alive, 0
    je checkF1K2
    
    movzx eax, fireball1X
    movzx ebx, koopa1X
    sub eax, ebx
    cmp eax, 0
    jge f1k1Pos
    neg eax


f1k1Pos:
    cmp eax, 2
    jg checkF1K2
    
    movzx eax, fireball1Y
    movzx ebx, koopa1Y
    cmp eax, ebx
    jne checkF1K2
    
    mov koopa1Alive, 0
    mov fireball1Active, 0
    add score, 200
    
checkF1K2:
    cmp koopa2Alive, 0
    je checkF1K3
    
    movzx eax, fireball1X
    movzx ebx, koopa2X
    sub eax, ebx
    cmp eax, 0
    jge f1k2Pos
    neg eax

f1k2Pos:
    cmp eax, 2
    jg checkF1K3
    
    movzx eax, fireball1Y
    movzx ebx, koopa2Y
    cmp eax, ebx
    jne checkF1K3
    
    mov koopa2Alive, 0
    mov fireball1Active, 0
    add score, 200
    
checkF1K3:
    cmp koopa3Alive, 0
    je checkFireball2Collisions
    
    movzx eax, fireball1X
    movzx ebx, koopa3X
    sub eax, ebx
    cmp eax, 0
    jge f1k3Pos
    neg eax


f1k3Pos:
    cmp eax, 2
    jg checkFireball2Collisions
    
    movzx eax, fireball1Y
    movzx ebx, koopa3Y
    cmp eax, ebx
    jne checkFireball2Collisions
    
    mov koopa3Alive, 0
    mov fireball1Active, 0
    add score, 200
    
checkFireball2Collisions:
    cmp fireball2Active, 0
    je fireballCollisionsDone
    
    cmp goomba1_alive, 0
    je checkF2G2
    
    movzx eax, fireball2X
    movzx ebx, goomba1X
    sub eax, ebx
    cmp eax, 0
    jge f2g1Pos
    neg eax

f2g1Pos:
    cmp eax, 2
    jg checkF2G2
    
    movzx eax, fireball2Y
    movzx ebx, goomba1Y
    cmp eax, ebx
    jne checkF2G2
    
    mov goomba1_alive, 0
    mov fireball2Active, 0
    add score, 200
    
checkF2G2:
    cmp goomba2_alive, 0
    je checkF2G3
    
    movzx eax, fireball2X
    movzx ebx, goomba2X
    sub eax, ebx
    cmp eax, 0
    jge f2g2Pos
    neg eax

f2g2Pos:
    cmp eax, 2
    jg checkF2G3
    
    movzx eax, fireball2Y
    movzx ebx, goomba2Y
    cmp eax, ebx
    jne checkF2G3
    
    mov goomba2_alive, 0
    mov fireball2Active, 0
    add score, 200
    
checkF2G3:
    cmp goomba3_alive, 0
    je checkF2K1
    
    movzx eax, fireball2X
    movzx ebx, goomba3X
    sub eax, ebx
    cmp eax, 0
    jge f2g3Pos
    neg eax

f2g3Pos:
    cmp eax, 2
    jg checkF2K1
    
    movzx eax, fireball2Y
    movzx ebx, goomba3Y
    cmp eax, ebx
    jne checkF2K1
    
    mov goomba3_alive, 0
    mov fireball2Active, 0
    add score, 200
    
checkF2K1:
    cmp koopa1Alive, 0
    je checkF2K2
    
    movzx eax, fireball2X
    movzx ebx, koopa1X
    sub eax, ebx
    cmp eax, 0
    jge f2k1Pos
    neg eax


f2k1Pos:
    cmp eax, 2
    jg checkF2K2
    
    movzx eax, fireball2Y
    movzx ebx, koopa1Y
    cmp eax, ebx
    jne checkF2K2
    
    mov koopa1Alive, 0
    mov fireball2Active, 0
    add score, 200
    
checkF2K2:
    cmp koopa2Alive, 0
    je checkF2K3
    
    movzx eax, fireball2X
    movzx ebx, koopa2X
    sub eax, ebx
    cmp eax, 0
    jge f2k2Pos
    neg eax

f2k2Pos:
    cmp eax, 2
    jg checkF2K3
    
    movzx eax, fireball2Y
    movzx ebx, koopa2Y
    cmp eax, ebx
    jne checkF2K3
    
    mov koopa2Alive, 0
    mov fireball2Active, 0
    add score, 200
    
checkF2K3:
    cmp koopa3Alive, 0
    je fireballCollisionsDone
    
    movzx eax, fireball2X
    movzx ebx, koopa3X
    sub eax, ebx
    cmp eax, 0
    jge f2k3Pos
    neg eax


f2k3Pos:
    cmp eax, 2
    jg fireballCollisionsDone
    
    movzx eax, fireball2Y
    movzx ebx, koopa3Y
    cmp eax, ebx
    jne fireballCollisionsDone
    
    mov koopa3Alive, 0
    mov fireball2Active, 0
    add score, 200
    
fireballCollisionsDone:
    ret
CheckFireballCollisions ENDP

IsPositionPipe PROC    
    mov al, 0 
    
    movzx ecx, numPipes
    mov esi, 0
    
checkPipeLoop:
    push ecx
    push esi
    
    lea ebx, pipeXPositions
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, pipeHeights
    add eax, esi
    movzx eax, BYTE PTR [eax]
    
    mov edx, 26
    sub edx, eax                  
    
    movzx eax, xPos
    cmp eax, ebx                 
    jl checkNextPipe
    push ebx
    add ebx, 2                   
    cmp eax, ebx
    pop ebx
    jg checkNextPipe
    
    movzx eax, yPos
    cmp eax, edx                    
    jl checkNextPipe             
    cmp eax, 25                   
    jg checkNextPipe             
    
    pop esi
    pop ecx
    mov al, 1
    ret
    
checkNextPipe:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne checkPipeLoop
    
    mov al, 0
    ret
IsPositionPipe ENDP

CheckPipeCollision PROC    
    mov al, 0  
    
    movzx ecx, numPipes
    mov esi, 0
    
checkPipeLandingLoop:
    push ecx
    push esi
    
    lea ebx, pipeXPositions
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, pipeHeights
    add eax, esi
    movzx eax, BYTE PTR [eax]
    
    mov edx, 26
    sub edx, eax
    dec edx                      
    
    movzx eax, xPos
    cmp eax, ebx                   
    jl checkNextPipeLanding
    push ebx
    add ebx, 2                      
    cmp eax, ebx
    pop ebx
    jg checkNextPipeLanding
    
    movzx eax, yPos
    mov cl, dl                   
    sub cl, 3                    
    cmp al, cl                    
    jl checkNextPipeLanding
    cmp al, dl                    
    jg checkNextPipeLanding     
    
    pop esi
    pop ecx
    mov bl, dl                    
    mov al, 1
    ret
    
checkNextPipeLanding:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne checkPipeLandingLoop
    
    mov al, 0
    ret
CheckPipeCollision ENDP

PauseGame PROC
    call PlayBlockBreakSound

    mov eax, 0 + (black * 16)
    call SetTextColor
    call ClrScr
    
    mov ecx, 30


clearPauseScreenLoop:
    push ecx
    mov dh, cl
    dec dh
    mov dl, 0
    call Gotoxy
    
    mov ecx, 120

printBlackSpacesPause:
    mov al, ' '
    call WriteChar
    loop printBlackSpacesPause
    
    pop ecx
    loop clearPauseScreenLoop

pauseColorCycle:
    mov eax, cyan + (black * 16)
    call SetTextColor
    call DrawPauseSplash
    mov eax, 300
    call Delay
    call CheckPauseInput
    cmp al, 1
    je resumeGame
    cmp al, 2
    je exitToMenu
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    call DrawPauseSplash
    mov eax, 300
    call Delay
    call CheckPauseInput
    cmp al, 1
    je resumeGame
    cmp al, 2
    je exitToMenu
    
    mov eax, green + (black * 16)
    call SetTextColor
    call DrawPauseSplash
    mov eax, 300
    call Delay
    call CheckPauseInput
    cmp al, 1
    je resumeGame
    cmp al, 2
    je exitToMenu
    
    mov eax, magenta + (black * 16)
    call SetTextColor
    call DrawPauseSplash
    mov eax, 300
    call Delay
    call CheckPauseInput
    cmp al, 1
    je resumeGame
    cmp al, 2
    je exitToMenu
    
    mov eax, white + (black * 16)
    call SetTextColor
    call DrawPauseSplash
    mov eax, 300
    call Delay
    call CheckPauseInput
    cmp al, 1
    je resumeGame
    cmp al, 2
    je exitToMenu
    
    jmp pauseColorCycle

resumeGame:
    cmp current_level, 2
    je set_black_on_resume
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp continue_resume
    
set_black_on_resume:
    mov eax, white + (black * 16)
    call SetTextColor
    
continue_resume:
    call ClrScr
    
    cmp current_level, 1
    je draw_level1_on_resume
    call DrawLevel2Platforms
    jmp skip_level1_draw_on_resume

draw_level1_on_resume:
    call DrawGround
    call DrawPlatforms
    call DrawPipes
    call DrawClouds
    call DrawBushes
    call DrawPole
    call DrawCoins
    call DrawMysteryBlocks

skip_level1_draw_on_resume:

    call DrawGoombas
    call DrawKoopas
    call DrawSlidingShells
    call DrawMushroom
    call DrawStar
    call DrawFireFlower
    call DrawFireballs
    call DrawPlayer
    call DrawHUD
    
    mov al, 1          
    ret

exitToMenu:
    mov al, 2        
    ret
PauseGame ENDP

DrawPauseSplash PROC
    mov dl,35
    mov dh,8
    call Gotoxy
    mov edx, OFFSET pauseSplash1
    call WriteString
    
    mov dl,35
    mov dh,9
    call Gotoxy
    mov edx, OFFSET pauseSplash2
    call WriteString
    
    mov dl,35
    mov dh,10
    call Gotoxy
    mov edx, OFFSET pauseSplash3
    call WriteString
    
    mov dl,35
    mov dh,11
    call Gotoxy
    mov edx, OFFSET pauseSplash4
    call WriteString
    
    mov dl,35
    mov dh,12
    call Gotoxy
    mov edx, OFFSET pauseSplash5
    call WriteString
    
    mov dl,35
    mov dh,13
    call Gotoxy
    mov edx, OFFSET pauseSplash6
    call WriteString
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dl,35
    mov dh,15
    call Gotoxy
    mov edx, OFFSET pauseTitle
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    mov dl,45
    mov dh,18
    call Gotoxy
    mov edx, OFFSET pauseResume
    call WriteString
    
    mov dl,45
    mov dh,20
    call Gotoxy
    mov edx, OFFSET pauseExit
    call WriteString
    
    mov dl,40
    mov dh,23
    call Gotoxy
    mov edx, OFFSET pausePrompt
    call WriteString
    
    ret
DrawPauseSplash ENDP

CheckPauseInput PROC
    mov al, 0
    call ReadKey
    
    cmp al, '1'
    je input1Pause
    
    cmp al, '2'
    je input2Pause
    
    mov al, 0
    ret

input1Pause:
    mov al, 1          
    ret

input2Pause:
    mov al, 2        
    ret
CheckPauseInput ENDP

GameOverScreen PROC
    call SaveHighScore

    call StopAllMusic
    call PlayGameOverSound 

    mov eax, 0 + (black * 16)
    call SetTextColor
    call ClrScr
    
    mov ecx, 30


clearScreenLoop:
    push ecx
    mov dh, cl
    dec dh
    mov dl, 0
    call Gotoxy
    
    mov ecx, 120

printBlackSpaces:
    mov al, ' '
    call WriteChar
    loop printBlackSpaces
    
    pop ecx
    loop clearScreenLoop

    mov eax, white + (black * 16)
    call SetTextColor

gameOverColorCycle:
    mov eax, red + (black * 16)
    call SetTextColor
    call DrawGameOverSplash
    mov eax, 300
    call Delay
    call CheckEnterGameOver
    cmp al, 1
    je returnToMenu

    mov eax, yellow + (black * 16)
    call SetTextColor
    call DrawGameOverSplash
    mov eax, 300
    call Delay
    call CheckEnterGameOver
    cmp al, 1
    je returnToMenu

    mov eax, magenta + (black * 16)
    call SetTextColor
    call DrawGameOverSplash
    mov eax, 300
    call Delay
    call CheckEnterGameOver
    cmp al, 1
    je returnToMenu

    mov eax, lightRed + (black * 16)
    call SetTextColor
    call DrawGameOverSplash
    mov eax, 300
    call Delay
    call CheckEnterGameOver
    cmp al, 1
    je returnToMenu

    mov eax, brown + (black * 16)
    call SetTextColor
    call DrawGameOverSplash
    mov eax, 300
    call Delay
    call CheckEnterGameOver
    cmp al, 1
    je returnToMenu

    jmp gameOverColorCycle

returnToMenu:
    mov eax, white + (black * 16)
    call SetTextColor
    
    mov al, 1
    ret
GameOverScreen ENDP

DrawGameOverSplash PROC    
    mov dl,5
    mov dh,8
    call Gotoxy
    mov edx, OFFSET gameOverSplash1
    call WriteString

    mov dl,5
    mov dh,9
    call Gotoxy
    mov edx, OFFSET gameOverSplash2
    call WriteString

    mov dl,5
    mov dh,10
    call Gotoxy
    mov edx, OFFSET gameOverSplash3
    call WriteString

    mov dl,5
    mov dh,11
    call Gotoxy
    mov edx, OFFSET gameOverSplash4
    call WriteString

    mov dl,5
    mov dh,12
    call Gotoxy
    mov edx, OFFSET gameOverSplash5
    call WriteString

    mov dl,5
    mov dh,13
    call Gotoxy
    mov edx, OFFSET gameOverSplash6
    call WriteString

    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dl,30
    mov dh,16
    call Gotoxy
    mov edx, OFFSET strScore
    call WriteString
    mov eax, score
    call WriteInt

    mov eax, white + (black * 16)
    call SetTextColor
    mov dl,25
    mov dh,20
    call Gotoxy
    mov edx, OFFSET splash_prompt
    call WriteString

    ret
DrawGameOverSplash ENDP

CheckEnterGameOver PROC
    mov al, 0
    call ReadKey
    cmp al, 13
    jne noEnterGO
    mov al, 1
    ret
noEnterGO:
    mov al, 0
    ret
CheckEnterGameOver ENDP

DrawClouds PROC
    mov eax, white + (blue * 16)
    call SetTextColor
    
    movzx ecx, num_of_clouds
    mov esi, 0
    
drawCloudLoop:
    push ecx
    push esi
    
    lea ebx, cloud_x_positions
    add ebx, esi
    movzx edx, BYTE PTR [ebx]
    
    lea ebx, cloud_y_positions
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    mov dh, bl
    mov dl, dl
    call Gotoxy
    mov edx, OFFSET cloudChar1
    call WriteString
    
    lea ebx, cloud_y_positions
    add ebx, [esp]              ; Get esi from stack
    movzx ebx, BYTE PTR [ebx]
    inc ebx
    mov dh, bl
    
    lea ebx, cloud_x_positions
    add ebx, [esp]              ; Get esi from stack
    movzx ebx, BYTE PTR [ebx]
    mov dl, bl
    call Gotoxy
    mov edx, OFFSET cloudChar2
    call WriteString
    
    lea ebx, cloud_y_positions
    add ebx, [esp]              ; Get esi from stack
    movzx ebx, BYTE PTR [ebx]
    add ebx, 2
    mov dh, bl
    
    lea ebx, cloud_x_positions
    add ebx, [esp]              ; Get esi from stack
    movzx ebx, BYTE PTR [ebx]
    mov dl, bl
    call Gotoxy
    mov edx, OFFSET cloudChar3
    call WriteString
    
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne drawCloudLoop
    
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawClouds ENDP

DrawBushes PROC
    mov eax, green + (blue * 16)
    call SetTextColor
    
    movzx ecx, num_of_bushes
    mov esi, 0
    
drawBushLoop:
    push ecx
    push esi
    
    lea ebx, bush_x_positions
    add ebx, esi
    movzx edx, BYTE PTR [ebx]
    
    lea ebx, bush_y_positions
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    dec ebx                    
    mov dh, bl
    mov dl, dl
    call Gotoxy
    mov edx, OFFSET bushChar1
    call WriteString
    
    lea ebx, bush_y_positions
    add ebx, [esp]              
    movzx ebx, BYTE PTR [ebx]
    mov dh, bl
    
    lea ebx, bush_x_positions
    add ebx, [esp]             
    movzx ebx, BYTE PTR [ebx]
    mov dl, bl
    call Gotoxy
    mov edx, OFFSET bushChar2
    call WriteString
    
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne drawBushLoop
    
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawBushes ENDP

RedrawCloudsAndBushes PROC    
    call DrawClouds
    call DrawBushes
    call DrawPole
    ret
RedrawCloudsAndBushes ENDP

DrawPole PROC
    mov eax, white + (blue * 16)
    call SetTextColor
    
    movzx ecx, poleHeight
    mov ebx, 26                 
    sub ebx, ecx            
    
drawPoleLoop:
    push ecx
    push ebx
    
    movzx edx, poleX
    mov dh, bl
    call Gotoxy
    
    mov al, 219             
    call WriteChar
    
    pop ebx
    pop ecx
    inc ebx
    loop drawPoleLoop
    
    movzx edx, poleX
    mov ebx, 26
    movzx ecx, poleHeight
    sub ebx, ecx
    mov dh, bl
    dec dl                      
    call Gotoxy
    
    mov eax, red + (blue * 16)
    call SetTextColor
    mov al, '>'
    call WriteChar
    
    mov eax, white + (blue * 16)
    call SetTextColor
    ret
DrawPole ENDP

CheckPoleCollision PROC
    movzx eax, xPos
    movzx ebx, poleX
    
    sub eax, ebx
    cmp eax, 0
    jge poleXPositive
    neg eax


poleXPositive:
    cmp eax, 2
    jg noPoleCollision
    
    movzx eax, yPos
    movzx ebx, poleHeight
    mov ecx, 26
    sub ecx, ebx         
    
    mov edx, ecx
    add edx, ebx
    sub edx, eax         
    
    movzx ebx, poleHeight
    mov eax, ebx
    mov ecx, 3
    xor edx, edx
    div ecx                
    
    movzx ebx, poleHeight
    mov ecx, 26
    sub ecx, ebx
    movzx edx, yPos
    sub edx, ecx         
    
    cmp edx, eax        
    jl poleTopThird
    
    mov ecx, eax
    add ecx, eax         
    cmp edx, ecx          
    jl poleMiddleThird
    
    mov flagpolePoints, 100
    add score, 100
    jmp poleScoreAdded
    
poleTopThird:
    mov flagpolePoints, 5000
    add score, 5000
    jmp poleScoreAdded
    
poleMiddleThird:
    mov flagpolePoints, 2000
    add score, 2000
    
poleScoreAdded:
    call StopLevel1Music
    call PlayFlagpoleSound

    movzx eax, timeLeft
    mov ebx, 50
    mul ebx
    mov timeBonusPoints, eax
    add score, eax
    
    movzx eax, timeLeft
    mov ebx, 10
    xor edx, edx
    div ebx                
    
    mov fireworksBonusPoints, 0
    
    cmp edx, 1
    je addFireworks
    cmp edx, 3
    je addFireworks
    cmp edx, 6
    je addFireworks
    jmp noFireworks
    
addFireworks:
    mov fireworksBonusPoints, 1500
    add score, 1500
    
noFireworks:
    mov levelComplete, 1
    
noPoleCollision:
    ret
CheckPoleCollision ENDP

LevelCompleteScreen PROC

    call StopAllMusic
    call PlayVictorySound

    mov eax, 0 + (black * 16)
    call SetTextColor
    call ClrScr
    
    mov ecx, 30


clearLevelScreenLoop:
    push ecx
    mov dh, cl
    dec dh
    mov dl, 0
    call Gotoxy    
    mov ecx, 120


printBlackSpacesLevel:
    mov al, ' '
    call WriteChar
    loop printBlackSpacesLevel
    
    pop ecx
    loop clearLevelScreenLoop

levelCompleteColorCycle:
    mov eax, green + (black * 16)
    call SetTextColor
    call DrawLevelCompleteSplash
    mov eax, 300
    call Delay
    call CheckLevelCompleteInput
    cmp al, 1
    je setLevel2Choice
    cmp al, 2
    je setMenuChoice
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    call DrawLevelCompleteSplash
    mov eax, 300
    call Delay
    call CheckLevelCompleteInput
    cmp al, 1
    je setLevel2Choice
    cmp al, 2
    je setMenuChoice
    
    mov eax, cyan + (black * 16)
    call SetTextColor
    call DrawLevelCompleteSplash
    mov eax, 300
    call Delay
    call CheckLevelCompleteInput
    cmp al, 1
    je setLevel2Choice
    cmp al, 2
    je setMenuChoice
    
    mov eax, lightGreen + (black * 16)
    call SetTextColor
    call DrawLevelCompleteSplash
    mov eax, 300
    call Delay
    call CheckLevelCompleteInput
    cmp al, 1
    je setLevel2Choice
    cmp al, 2
    je setMenuChoice
    
    mov eax, white + (black * 16)
    call SetTextColor
    call DrawLevelCompleteSplash
    mov eax, 300
    call Delay
    call CheckLevelCompleteInput
    cmp al, 1
    je setLevel2Choice
    cmp al, 2
    je setMenuChoice 
    jmp levelCompleteColorCycle

setLevel2Choice:
    mov level_complete_choice, 1
    mov eax, white + (black * 16)
    call SetTextColor
    ret

setMenuChoice:
    mov level_complete_choice, 2
    mov eax, white + (black * 16)
    call SetTextColor
    ret
LevelCompleteScreen ENDP

DrawLevelCompleteSplash PROC
    mov dl,15
    mov dh,4
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash1
    call WriteString
    
    mov dl,15
    mov dh,5
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash2
    call WriteString
    
    mov dl,15
    mov dh,6
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash3
    call WriteString
    
    mov dl,15
    mov dh,7
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash4
    call WriteString
    
    mov dl,15
    mov dh,8
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash5
    call WriteString
    
    mov dl,15
    mov dh,9
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash6
    call WriteString
    
    mov dl,10
    mov dh,11
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash7
    call WriteString
    
    mov dl,10
    mov dh,12
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash8
    call WriteString
    
    mov dl,10
    mov dh,13
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash9
    call WriteString
    
    mov dl,10
    mov dh,14
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash10
    call WriteString
    
    mov dl,10
    mov dh,15
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash11
    call WriteString
    
    mov dl,10
    mov dh,16
    call Gotoxy
    mov edx, OFFSET levelCompleteSplash12
    call WriteString
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dl,40
    mov dh,19
    call Gotoxy
    mov edx, OFFSET congratsMsg
    call WriteString
    
    mov eax, cyan + (black * 16)
    call SetTextColor
    
    mov dl,35
    mov dh,21
    call Gotoxy
    mov edx, OFFSET timeLeftMsg
    call WriteString
    movzx eax, timeLeft
    call WriteDec
    mov edx, OFFSET secondsMsg
    call WriteString
    
    mov dl,35
    mov dh,22
    call Gotoxy
    mov edx, OFFSET flagpoleMsg
    call WriteString
    movzx eax, flagpolePoints
    call WriteDec
    
    mov dl,35
    mov dh,23
    call Gotoxy
    mov edx, OFFSET timeBonusMsg
    call WriteString
    mov eax, timeBonusPoints
    call WriteDec
    
    cmp fireworksBonusPoints, 0
    je skipFireworksDisplay
    
    mov dl,35
    mov dh,24
    call Gotoxy
    mov edx, OFFSET fireworksMsg
    call WriteString
    movzx eax, fireworksBonusPoints
    call WriteDec
    
skipFireworksDisplay:
    mov eax, cyan + (black * 16)
    call SetTextColor
    
    mov dl,35
    mov dh,25
    call Gotoxy
    mov edx, OFFSET totalBonusMsg
    call WriteString
    
    movzx eax, flagpolePoints
    add eax, timeBonusPoints
    movzx ebx, fireworksBonusPoints
    add eax, ebx
    call WriteDec
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dl,35
    mov dh,27
    call Gotoxy
    mov edx, OFFSET yourScoreMsg
    call WriteString
    mov eax, score
    call WriteDec
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    mov dl,30
    mov dh,29
    call Gotoxy
    mov edx, OFFSET levelCompleteMsg1
    call WriteString
    
    mov dl,28
    mov dh,30
    call Gotoxy
    mov edx, OFFSET levelCompleteMsg2
    call WriteString
    
    ret
DrawLevelCompleteSplash ENDP

CheckLevelCompleteInput PROC
    mov al, 0
    call ReadKey
    
    cmp al, '1'
    je input1Detected
    
    cmp al, 13         
    je inputEnterDetected
    
    mov al, 0
    ret

input1Detected:
    mov al, 1            
    ret

inputEnterDetected:
    mov al, 2            
    ret
CheckLevelCompleteInput ENDP


show_highscores PROC
    
    call Clrscr
    call LoadHighScores
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dl,25
    mov dh,3
    call Gotoxy
    mov edx, OFFSET highScoreTitle
    call WriteString
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    mov dl,30
    mov dh,7
    call Gotoxy
    mov edx, OFFSET highScoreRank1
    call WriteString
    
    lea edx, [highScoreNames]
    call WriteString
    
    mov edx, OFFSET highScoreDash
    call WriteString
    
    mov eax, DWORD PTR [highScoreValues]
    call WriteDec
    
    mov dl,30
    mov dh,9
    call Gotoxy
    mov edx, OFFSET highScoreRank2
    call WriteString
    
    lea edx, [highScoreNames + 21]
    call WriteString
    
    mov edx, OFFSET highScoreDash
    call WriteString
    
    mov eax, DWORD PTR [highScoreValues + 4]
    call WriteDec
    
    mov dl,30
    mov dh,11
    call Gotoxy
    mov edx, OFFSET highScoreRank3
    call WriteString
    
    lea edx, [highScoreNames + 42]
    call WriteString
    
    mov edx, OFFSET highScoreDash
    call WriteString
    
    mov eax, DWORD PTR [highScoreValues + 8]
    call WriteDec
    
    mov dl,30
    mov dh,13
    call Gotoxy
    mov edx, OFFSET highScoreRank4
    call WriteString
    
    lea edx, [highScoreNames + 63]
    call WriteString
    
    mov edx, OFFSET highScoreDash
    call WriteString
    
    mov eax, DWORD PTR [highScoreValues + 12]
    call WriteDec
    
    mov dl,30
    mov dh,15
    call Gotoxy
    mov edx, OFFSET highScoreRank5
    call WriteString
    
    lea edx, [highScoreNames + 84]
    call WriteString
    
    mov edx, OFFSET highScoreDash
    call WriteString
    
    mov eax, DWORD PTR [highScoreValues + 16]
    call WriteDec
    
    mov dl,25
    mov dh,20
    call Gotoxy
    mov edx, OFFSET highScoreReturn
    call WriteString
    
    call ReadChar
    ret
show_highscores ENDP

SaveHighScore PROC
    call LoadHighScores
    
    mov eax, score
    cmp eax, 0
    jle dontSave

    mov ebx, 0            
    
checkScoreLoop:
    cmp ebx, 5
    jge dontSave         
    
    mov ecx, DWORD PTR [highScoreValues + ebx*4]
    cmp ecx, 0
    je foundSlot
    cmp eax, ecx
    jg foundSlot
    
    inc ebx
    jmp checkScoreLoop
    
foundSlot: 
    push eax              
    push ebx               

    mov ecx, 4
    
shiftDownLoop:
    cmp ecx, ebx
    jle doneShifting
    
    mov eax, ecx
    dec eax
    mov edi, DWORD PTR [highScoreValues + eax*4]
    mov DWORD PTR [highScoreValues + ecx*4], edi
    
    push ecx
    
    mov eax, ecx
    dec eax
    imul eax, 21
    lea esi, [highScoreNames + eax]
    
    mov eax, ecx
    imul eax, 21
    lea edi, [highScoreNames + eax]
    
    push ecx
    mov ecx, 21


copyLoop:
    mov al, BYTE PTR [esi]
    mov BYTE PTR [edi], al
    inc esi
    inc edi
    loop copyLoop
    pop ecx
    
    pop ecx
    dec ecx
    jmp shiftDownLoop
    
doneShifting:
    pop ebx                
    pop eax               
    
    mov DWORD PTR [highScoreValues + ebx*4], eax
    
    push ebx
    imul ebx, 21
    lea edi, [highScoreNames + ebx]
    
    mov esi, OFFSET playerName
    mov ecx, 20

copyNewName:
    mov al, BYTE PTR [esi]
    mov BYTE PTR [edi], al
    cmp al, 0
    je doneNewName
    inc esi
    inc edi
    loop copyNewName
    
doneNewName:
    mov BYTE PTR [edi], 0
    pop ebx
    
    call WriteHighScores
    
dontSave:
    ret
SaveHighScore ENDP

WriteHighScores PROC
    mov edx, OFFSET highScoreFile
    call CreateOutputFile
    cmp eax, INVALID_HANDLE_VALUE
    je writeError
    
    mov fileHandle, eax
    
    mov esi, 0
    
writeNextScore:
    cmp esi, 5
    jge closeFileWrite
    
    push esi
    mov edi, OFFSET tempBuffer
    mov ecx, 100
    xor al, al


clearBufferLoop:
    mov BYTE PTR [edi], al
    inc edi
    loop clearBufferLoop
    pop esi
    
    push esi
    imul esi, 21
    lea ebx, [highScoreNames + esi]
    pop esi
    
    mov edi, OFFSET tempBuffer
    mov ecx, 0
    
copyNameToBuffer:
    mov al, BYTE PTR [ebx]
    cmp al, 0
    je nameEndReached
    mov BYTE PTR [edi], al
    inc ebx
    inc edi
    inc ecx
    cmp ecx, 20
    jl copyNameToBuffer
    
nameEndReached:
    cmp ecx, 0
    jne nameNotEmpty
    
    mov edi, OFFSET tempBuffer
    mov BYTE PTR [edi], 'P'
    inc edi
    mov BYTE PTR [edi], 'l'
    inc edi
    mov BYTE PTR [edi], 'a'
    inc edi
    mov BYTE PTR [edi], 'y'
    inc edi
    mov BYTE PTR [edi], 'e'
    inc edi
    mov BYTE PTR [edi], 'r'
    inc edi
    
nameNotEmpty:
    mov BYTE PTR [edi], ','
    inc edi
    
    push esi
    push edi
    
    mov eax, DWORD PTR [highScoreValues + esi*4]
    
    mov ebx, 10
    mov ecx, 0
    
    cmp eax, 0
    jne pushDigitsLoop
    
    mov BYTE PTR [edi], '0'
    inc edi
    jmp digitsComplete
    
pushDigitsLoop:
    cmp eax, 0
    je popDigitsLoop
    
    xor edx, edx
    div ebx
    push edx
    inc ecx
    jmp pushDigitsLoop
    
popDigitsLoop:
    cmp ecx, 0
    je digitsComplete
    
    pop eax
    add al, '0'
    mov BYTE PTR [edi], al
    inc edi
    dec ecx
    jmp popDigitsLoop
    
digitsComplete:
    pop edi           
    
findEnd:
    cmp BYTE PTR [edi], 0
    je foundEnd
    inc edi
    jmp findEnd
    
foundEnd:
    pop esi
    
    mov BYTE PTR [edi], 13
    inc edi
    mov BYTE PTR [edi], 10
    inc edi
    
    mov ecx, edi
    sub ecx, OFFSET tempBuffer
    
    push esi
    mov eax, fileHandle
    mov edx, OFFSET tempBuffer
    call WriteToFile
    pop esi
    
    inc esi
    jmp writeNextScore
    
closeFileWrite:
    mov eax, fileHandle
    call CloseFile
    
writeError:
    ret
WriteHighScores ENDP

LoadHighScores PROC
    mov esi, 0
    
clearLoop:
    cmp esi, 5
    jge clearDone
    
    mov DWORD PTR [highScoreValues + esi*4], 0
    
    push esi
    imul esi, 21
    lea edi, [highScoreNames + esi]
    
    mov ecx, 21

clearNameLoop:
    mov BYTE PTR [edi], 0
    inc edi
    loop clearNameLoop
    
    pop esi
    inc esi
    jmp clearLoop
    
clearDone:
    mov edx, OFFSET highScoreFile
    call OpenInputFile
    cmp eax, INVALID_HANDLE_VALUE
    je noFileFound
    
    mov fileHandle, eax
    
    mov eax, fileHandle
    mov edx, OFFSET tempBuffer
    mov ecx, 100
    call ReadFromFile
    mov bytesRead, eax
    
    mov eax, fileHandle
    call CloseFile
    
    cmp bytesRead, 0
    jle noFileFound
    
    mov esi, OFFSET tempBuffer
    mov edi, 0            
    
parseNextLine:
    cmp edi, 5
    jge parseDone
    
    mov al, BYTE PTR [esi]
    cmp al, 0
    je parseDone
    
    push edi
    imul edi, 21
    lea ebx, [highScoreNames + edi]
    pop edi
    
    push edi                
    
readNameChar:
    mov al, BYTE PTR [esi]
    cmp al, ','
    je startReadScore
    cmp al, 0
    je parseDone
    cmp al, 13
    je parseDone
    cmp al, 10
    je parseDone
    
    mov BYTE PTR [ebx], al
    inc esi
    inc ebx
    jmp readNameChar
    
startReadScore:
    mov BYTE PTR [ebx], 0      
    inc esi                 
    
    xor eax, eax
    mov ebx, 10
    
readScoreChar:
    mov cl, BYTE PTR [esi]
    
    cmp cl, '0'
    jl endOfScore
    cmp cl, '9'
    jg endOfScore
    
    sub cl, '0'
    movzx ecx, cl
    
    mul ebx
    add eax, ecx
    inc esi
    jmp readScoreChar
    
endOfScore:
    pop edi                   
    mov DWORD PTR [highScoreValues + edi*4], eax
    
skipToNextLine:
    mov al, BYTE PTR [esi]
    cmp al, 0
    je parseDone
    cmp al, 13
    je foundCR
    cmp al, 10
    je foundLF
    inc esi
    jmp skipToNextLine
    
foundCR:
    inc esi
    mov al, BYTE PTR [esi]
    cmp al, 10
    jne nextEntry
    inc esi
    jmp nextEntry
    
foundLF:
    inc esi
    
nextEntry:
    inc edi
    jmp parseNextLine
    
parseDone:
noFileFound:
    ret
LoadHighScores ENDP

ParseHighScores PROC
    mov esi, OFFSET tempBuffer
    mov edi, 0                
    
parseLoop:
    cmp edi, 5
    jge parseDone
    
    mov al, BYTE PTR [esi]
    cmp al, 0
    je parseDone
    
    push edi
    imul edi, 21
    lea ebx, [highScoreNames + edi]
    pop edi
    
readName:
    mov al, BYTE PTR [esi]
    cmp al, ','
    je readScore
    cmp al, 0
    je parseDone
    cmp al, 13
    je parseDone
    cmp al, 10
    je parseDone
    mov BYTE PTR [ebx], al
    inc esi
    inc ebx
    jmp readName
    
readScore:
    mov BYTE PTR [ebx], 0    
    inc esi                  
    
    mov eax, 0
    mov ecx, 10
    
readScoreDigit:
    mov bl, BYTE PTR [esi]
    cmp bl, 13
    je storeScore
    cmp bl, 10
    je storeScore
    cmp bl, 0
    je storeScore
    cmp bl, ','
    je storeScore
    
    cmp bl, '0'
    jl storeScore
    cmp bl, '9'
    jg storeScore
    
    sub bl, '0'
    movzx ebx, bl
    
    imul eax, ecx
    add eax, ebx
    
    inc esi
    jmp readScoreDigit
    
storeScore:
    mov DWORD PTR [highScoreValues + edi*4], eax
    
skipNewlines:
    mov al, BYTE PTR [esi]
    cmp al, 13
    je skipThisChar
    cmp al, 10
    je skipThisChar
    jmp doneSkipping
    
skipThisChar:
    inc esi
    jmp skipNewlines
    
doneSkipping:
    inc edi
    jmp parseLoop
    
parseDone:
    ret
ParseHighScores ENDP

ConvertToString PROC    
    push ebx
    push ecx
    push edx
    push esi
    
    mov esi, edi    
    mov ebx, 10
    mov ecx, 0
    
    cmp eax, 0
    jne convertLoop
    
    mov BYTE PTR [edi], '0'
    inc edi
    mov eax, 1
    jmp convertDone
    
convertLoop:
    cmp eax, 0
    je reverseString
    
    xor edx, edx
    div ebx
    add dl, '0'
    push edx
    inc ecx
    jmp convertLoop
    
reverseString:
    cmp ecx, 0
    je convertDone
    
    pop eax
    mov BYTE PTR [edi], al
    inc edi
    dec ecx
    jmp reverseString
    
convertDone:
    mov BYTE PTR [edi], 0
    
    mov eax, edi
    sub eax, esi
    
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
ConvertToString ENDP


PlayJumpSound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_jump, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    
skipSound:
    ret
PlayJumpSound ENDP

PlayCoinSound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_coin, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    
skipSound:
    ret
PlayCoinSound ENDP

PlayPowerupSound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_powerup, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    
skipSound:
    ret
PlayPowerupSound ENDP

PlayEnemySound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_enemy, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    
skipSound:
    ret
PlayEnemySound ENDP

PlayBlockBreakSound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_block_break, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    
skipSound:
    ret
PlayBlockBreakSound ENDP

PlayFlagpoleSound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_flagpole, NULL, SND_FILENAME OR SND_ASYNC
    
skipSound:
    ret
PlayFlagpoleSound ENDP

PlayVictorySound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_victory, NULL, SND_FILENAME OR SND_ASYNC
    
skipSound:
    ret
PlayVictorySound ENDP

PlaySecretSound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR secret, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    
skipSound:
    ret
PlaySecretSound ENDP


PlayTitleMusic PROC
    cmp soundEnabled, 0
    je skipMusic
    
    INVOKE mciSendStringA, ADDR mciStopAll, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR mciCloseAll, NULL, 0, NULL
    
    INVOKE mciSendStringA, ADDR mciOpenTitle, ADDR mciReturnString, 128, NULL
    INVOKE mciSendStringA, ADDR mciPlayTitle, NULL, 0, NULL
    
skipMusic:
    ret
PlayTitleMusic ENDP

StopTitleMusic PROC
    INVOKE mciSendStringA, ADDR mciStopTitle, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR mciCloseTitle, NULL, 0, NULL
    ret
StopTitleMusic ENDP

PlayLevel1Music PROC
    cmp soundEnabled, 0
    je skipMusic
    
    INVOKE mciSendStringA, ADDR mciStopAll, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR mciCloseAll, NULL, 0, NULL
    
    INVOKE mciSendStringA, ADDR mciOpenLevel1, ADDR mciReturnString, 128, NULL
    INVOKE mciSendStringA, ADDR mciPlayLevel1, NULL, 0, NULL
    
skipMusic:
    ret
PlayLevel1Music ENDP

StopLevel1Music PROC
    INVOKE mciSendStringA, ADDR mciStopLevel1, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR mciCloseLevel1, NULL, 0, NULL
    ret
StopLevel1Music ENDP

StopAllMusic PROC
    INVOKE mciSendStringA, ADDR mciStopAll, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR mciCloseAll, NULL, 0, NULL
    ret
StopAllMusic ENDP

PlayGameOverSound PROC
    cmp soundEnabled, 0
    je skipSound
    
    INVOKE PlaySoundA, ADDR sfx_gameover, NULL, SND_FILENAME OR SND_ASYNC
    
skipSound:
    ret
PlayGameOverSound ENDP

ActivateCoinMagnet PROC
    cmp coin_magnet_active, 1
    je already_active
    
    mov coin_magnet_active, 1
    mov coin_magnet_time_left, 5
    mov coin_magnet_frame_counter, 0
    
    call PlayPowerupSound
    
already_active:
    ret
ActivateCoinMagnet ENDP

UpdateCoinMagnet PROC
    cmp coin_magnet_active, 0
    je magnet_not_active
    
    inc coin_magnet_frame_counter
    cmp coin_magnet_frame_counter, 20
    jl magnet_not_active
    
    mov coin_magnet_frame_counter, 0
    cmp coin_magnet_time_left, 0
    jle deactivate_magnet
    dec coin_magnet_time_left
    jmp magnet_not_active
    
deactivate_magnet:
    mov coin_magnet_active, 0
    mov coin_sound_index, 0
    
magnet_not_active:
    ret
UpdateCoinMagnet ENDP

PlayCoinSoundSequence PROC
    cmp soundEnabled, 0
    je skipSound
    
    mov al, coin_sound_index
    cmp al, 0
    je play_do
    cmp al, 1
    je play_re
    cmp al, 2
    je play_mi
    cmp al, 3
    je play_fa
    cmp al, 4
    je play_so
    
play_do:
    INVOKE PlaySoundA, ADDR sfx_coin_do, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    mov coin_sound_index, 1
    jmp skipSound
    
play_re:
    INVOKE PlaySoundA, ADDR sfx_coin_re, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    mov coin_sound_index, 2
    jmp skipSound
    
play_mi:
    INVOKE PlaySoundA, ADDR sfx_coin_mi, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    mov coin_sound_index, 3
    jmp skipSound
    
play_fa:
    INVOKE PlaySoundA, ADDR sfx_coin_fa, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    mov coin_sound_index, 4
    jmp skipSound
    
play_so:
    INVOKE PlaySoundA, ADDR sfx_coin_so, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    mov coin_sound_index, 0
    
skipSound:
    ret
PlayCoinSoundSequence ENDP

CheckUltraBlastSpawn PROC
    cmp current_level, 2
    je skip_ultra_spawn
    
    cmp score_threshold_reached, 1
    je already_spawned
    
    mov eax, score
    cmp eax, 3000
    jl not_ready
    
    mov score_threshold_reached, 1
    mov ultra_blast_powerup_spawned, 1
    mov ultra_blast_powerup_active, 1
    mov ultra_blast_powerup_x, 60
    mov ultra_blast_powerup_y, 0
    
    call PlayUltraSpawnSound
    
already_spawned:
not_ready:
skip_ultra_spawn:
    ret
CheckUltraBlastSpawn ENDP

UpdateUltraBlastPowerup PROC
    cmp ultra_blast_powerup_active, 0
    je powerup_not_active
    
    movzx eax, ultra_blast_powerup_y
    cmp al, 24
    jge powerup_landed
    
    inc ultra_blast_powerup_y
    jmp powerup_not_active
    
powerup_landed:
    mov ultra_blast_powerup_y, 24
    
powerup_not_active:
    ret
UpdateUltraBlastPowerup ENDP

DrawUltraBlastPowerup PROC
    cmp ultra_blast_powerup_active, 0
    je skip_draw_ultra
    
    mov dl, ultra_blast_powerup_x
    mov dh, ultra_blast_powerup_y
    call Gotoxy
    
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, 'U'
    call WriteChar
    
    inc dl
    call Gotoxy
    mov al, 'B'
    call WriteChar
    
    mov eax, white + (blue * 16)
    call SetTextColor
    
skip_draw_ultra:
    ret
DrawUltraBlastPowerup ENDP

EraseUltraBlastPowerup PROC
    cmp ultra_blast_powerup_active, 0
    je skip_erase_ultra
    
    mov dl, ultra_blast_powerup_x
    mov dh, ultra_blast_powerup_y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, ultra_blast_powerup_x
    mov xPos, al
    mov al, ultra_blast_powerup_y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseUltra1WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseUltra1WithPlatform
    mov al, ' '
    call WriteChar
    jmp eraseUltra2
    
eraseUltra1WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp eraseUltra2
    
eraseUltra1WithPlatform:
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
eraseUltra2:
    mov dl, ultra_blast_powerup_x
    inc dl
    mov dh, ultra_blast_powerup_y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, ultra_blast_powerup_x
    inc al
    mov xPos, al
    mov al, ultra_blast_powerup_y
    mov yPos, al
    
    call IsPositionPipe
    cmp al, 1
    je eraseUltra2WithPipe
    
    call IsPositionPlatform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseUltra2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skip_erase_ultra
    
eraseUltra2WithPipe:
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    mov eax, green + (green * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp skip_erase_ultra
    
eraseUltra2WithPlatform:
    mov eax, yellow + (yellow * 16)
    call SetTextColor
    mov al, '='
    call WriteChar
    mov eax, white + (blue * 16)
    call SetTextColor
    
skip_erase_ultra:
    ret
EraseUltraBlastPowerup ENDP

CheckUltraBlastCollection PROC
    cmp ultra_blast_powerup_active, 0
    je no_ultra_collision
    
    cmp ultra_blast_powerup_collected, 1
    je no_ultra_collision
    
    movzx eax, xPos
    movzx ebx, ultra_blast_powerup_x
    sub eax, ebx
    
    cmp eax, 0
    jge ultra_x_positive
    neg eax

ultra_x_positive:
    cmp eax, 3
    jg no_ultra_collision
    
    movzx eax, yPos
    movzx ebx, ultra_blast_powerup_y
    sub eax, ebx
    
    cmp eax, 0
    jge ultra_y_positive
    neg eax

ultra_y_positive:
    cmp eax, 2
    jg no_ultra_collision
    
    mov ultra_blast_powerup_active, 0
    mov ultra_blast_powerup_collected, 1
    mov blast_animation_active, 1
    mov blast_animation_counter, 0
    mov blast_frame_counter, 0
    
    call PlayUltraCollectSound
    
no_ultra_collision:
    ret
CheckUltraBlastCollection ENDP

ExecuteUltraBlast PROC
    cmp blast_animation_active, 0
    je no_blast_active
    
    inc blast_frame_counter
    cmp blast_frame_counter, 5
    jl no_blast_active
    
    mov blast_frame_counter, 0
    inc blast_animation_counter
    
    mov al, blast_animation_counter
    cmp al, 1
    je blast_frame_1
    cmp al, 2
    je blast_frame_2
    cmp al, 3
    je blast_frame_3
    cmp al, 4
    je blast_frame_4
    cmp al, 5
    je blast_frame_5
    cmp al, 6
    je blast_frame_6
    jmp end_blast
    
blast_frame_1:
    call PlayBlastSound
    call KillAllEnemies
    call FlashScreen
    jmp no_blast_active
    
blast_frame_2:
    call FlashScreen
    jmp no_blast_active
    
blast_frame_3:
    call CollectAllCoins
    call FlashScreen
    jmp no_blast_active
    
blast_frame_4:
    call DestroyAllBlocks
    call FlashScreen
    jmp no_blast_active
    
blast_frame_5:
    call FlashScreen
    jmp no_blast_active
    
blast_frame_6:
    call FlashScreen
    jmp no_blast_active
    
end_blast:
    mov blast_animation_active, 0
    mov blast_animation_counter, 0
    call ClrScr
    mov eax, white + (blue * 16)
    call SetTextColor
    call DrawGround
    call DrawPlatforms
    call DrawPipes
    call DrawClouds
    call DrawBushes
    call DrawPole
    call DrawCoins
    call DrawMysteryBlocks
    
no_blast_active:
    ret
ExecuteUltraBlast ENDP

FlashScreen PROC
    mov al, blast_animation_counter
    and al, 1
    
    cmp al, 0
    je flash_red
    
    call ClrScr
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dl, 35
    mov dh, 12
    call Gotoxy
    mov edx, OFFSET ultra_blast_char
    call WriteString
    
    mov dl, 30
    mov dh, 14
    call Gotoxy
    mov al, 'B'
    call WriteChar
    mov al, 'L'
    call WriteChar
    mov al, 'A'
    call WriteChar
    mov al, 'S'
    call WriteChar
    mov al, 'T'
    call WriteChar
    mov al, '!'
    call WriteChar
    
    mov eax, white + (blue * 16)
    call SetTextColor
    jmp flash_done
    
flash_red:
    call ClrScr
    mov eax, red + (black * 16)
    call SetTextColor
    
    mov dl, 35
    mov dh, 12
    call Gotoxy
    mov edx, OFFSET ultra_blast_char
    call WriteString
    
    mov dl, 30
    mov dh, 14
    call Gotoxy
    mov al, 'B'
    call WriteChar
    mov al, 'L'
    call WriteChar
    mov al, 'A'
    call WriteChar
    mov al, 'S'
    call WriteChar
    mov al, 'T'
    call WriteChar
    mov al, '!'
    call WriteChar
    
    mov eax, white + (blue * 16)
    call SetTextColor
    
flash_done:
    ret
FlashScreen ENDP

KillAllEnemies PROC
    cmp goomba1_alive, 1
    jne check_goomba2_kill
    mov goomba1_alive, 0
    add score, 100
    
check_goomba2_kill:
    cmp goomba2_alive, 1
    jne check_goomba3_kill
    mov goomba2_alive, 0
    add score, 100
    
check_goomba3_kill:
    cmp goomba3_alive, 1
    jne check_koopa1_kill
    mov goomba3_alive, 0
    add score, 100
    
check_koopa1_kill:
    cmp koopa1Alive, 1
    jne check_koopa2_kill
    mov koopa1Alive, 0
    add score, 100
    
check_koopa2_kill:
    cmp koopa2Alive, 1
    jne check_koopa3_kill
    mov koopa2Alive, 0
    add score, 100
    
check_koopa3_kill:
    cmp koopa3Alive, 1
    jne kill_enemies_done
    mov koopa3Alive, 0
    add score, 100
    
kill_enemies_done:
    mov shell1Active, 0
    mov shell2Active, 0
    mov shell3Active, 0
    ret
KillAllEnemies ENDP

CollectAllCoins PROC
    movzx ecx, numCoins
    mov esi, 0
    
collect_coin_loop:
    lea ebx, coinCollected
    add ebx, esi
    mov al, BYTE PTR [ebx]
    cmp al, 1
    je skip_this_coin
    
    mov BYTE PTR [ebx], 1
    inc coins
    add score, 300
    
skip_this_coin:
    inc esi
    dec ecx
    cmp ecx, 0
    jne collect_coin_loop
    
    ret
CollectAllCoins ENDP

DestroyAllBlocks PROC
    movzx ecx, numMysteryBlocks
    mov esi, 0
    
destroy_block_loop:
    lea ebx, mysteryBlockHit
    add ebx, esi
    mov BYTE PTR [ebx], 1
    
    inc esi
    dec ecx
    cmp ecx, 0
    jne destroy_block_loop
    
    mov mushroomActive, 0
    mov starActive, 0
    mov fireFlowerActive, 0
    
    ret
DestroyAllBlocks ENDP

PlayUltraSpawnSound PROC
    cmp soundEnabled, 0
    je skip_spawn_sound
    
    INVOKE PlaySoundA, ADDR sfx_ultra_spawn, NULL, SND_FILENAME OR SND_ASYNC
    
skip_spawn_sound:
    ret
PlayUltraSpawnSound ENDP

PlayUltraCollectSound PROC
    cmp soundEnabled, 0
    je skip_collect_sound
    
    INVOKE PlaySoundA, ADDR sfx_ultra_collect, NULL, SND_FILENAME OR SND_ASYNC
    
skip_collect_sound:
    ret
PlayUltraCollectSound ENDP

PlayBlastSound PROC
    cmp soundEnabled, 0
    je skip_blast_sound
    
    INVOKE PlaySoundA, ADDR sfx_blast, NULL, SND_FILENAME OR SND_ASYNC OR SND_NOSTOP
    
skip_blast_sound:
    ret
PlayBlastSound ENDP

DrawLevel2Platforms PROC
    mov eax, gray + (black * 16)
    call SetTextColor
    
    movzx ecx, level2_num_ceiling_blocks
    mov esi, 0
    
draw_ceiling_loop:
    push ecx
    push esi
    
    lea ebx, level2_ceiling_height
    add ebx, esi
    movzx ecx, BYTE PTR [ebx]
    
    mov ebx, 1
    
draw_ceiling_column:
    push ecx
    push ebx
    push esi
    
    lea eax, level2_ceiling_x
    add eax, [esp]
    movzx edx, BYTE PTR [eax]
    
    lea eax, level2_ceiling_width
    add eax, [esp]
    movzx ecx, BYTE PTR [eax]
    
    pop esi
    mov dh, bl
    
draw_ceiling_row:
    push ecx
    push edx
    call Gotoxy
    mov al, 219
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop draw_ceiling_row
    
    pop ebx
    pop ecx
    inc ebx
    loop draw_ceiling_column
    
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne draw_ceiling_loop
    
    movzx ecx, level2_num_towers
    mov esi, 0
    
draw_tower_loop:
    push ecx
    push esi
    
    lea ebx, level2_tower_height
    add ebx, esi
    movzx ecx, BYTE PTR [ebx]
    
    mov ebx, 29
    
draw_tower_column:
    push ecx
    push ebx
    push esi
    
    lea eax, level2_tower_x
    add eax, [esp]
    movzx edx, BYTE PTR [eax]
    
    lea eax, level2_tower_width
    add eax, [esp]
    movzx ecx, BYTE PTR [eax]
    
    pop esi
    mov dh, bl
    
draw_tower_row:
    push ecx
    push edx
    call Gotoxy
    mov al, 219
    call WriteChar
    pop edx
    pop ecx
    inc dl
    loop draw_tower_row
    
    pop ebx
    pop ecx
    dec ebx
    loop draw_tower_column
    
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne draw_tower_loop

    mov eax, red + (black * 16)
call SetTextColor

mov ecx, 8
mov esi, 0

draw_lava_loop:
push ecx
push esi

lea ebx, level2_tower_x
add ebx, esi
movzx edx, BYTE PTR [ebx]

lea ebx, level2_tower_width
add ebx, esi
movzx ebx, BYTE PTR [ebx]
add edx, ebx

lea ebx, level2_tower_x
add ebx, esi
inc esi
cmp esi, 8
jge skip_lava_draw

lea ebx, level2_tower_x
add ebx, esi
movzx ecx, BYTE PTR [ebx]

sub ecx, edx

mov dh, 29

draw_lava_row:
push ecx
push edx
call Gotoxy
mov al, 219
call WriteChar
pop edx
pop ecx
inc dl
loop draw_lava_row

skip_lava_draw:
pop esi
pop ecx
inc esi
dec ecx
cmp ecx, 0
jne draw_lava_loop
    
    mov eax, white + (black * 16)
    call SetTextColor
    ret
DrawLevel2Platforms ENDP

CheckLevel2PlatformCollision PROC
    mov al, 0
    
    movzx ecx, level2_num_towers
    mov esi, 0
    
check_tower_loop:
    push ecx
    push esi
    
    lea ebx, level2_tower_x
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, level2_tower_width
    add eax, esi
    movzx eax, BYTE PTR [eax]
    add eax, ebx
    dec eax
    
    movzx edx, xPos
    cmp edx, ebx
    jl check_next_tower
    cmp edx, eax
    jg check_next_tower
    
    lea ebx, level2_tower_height
    add ebx, [esp]
    movzx ebx, BYTE PTR [ebx]
    
    mov eax, 30
    sub eax, ebx
    dec eax
    
    movzx edx, yPos
    
    mov cl, al
    sub cl, 3
    cmp dl, cl
    jl check_next_tower
    
    cmp dl, al
    jg check_next_tower
    
    mov bl, al
    
    pop esi
    pop ecx
    mov al, 1
    ret
    
check_next_tower:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne check_tower_loop
    
    movzx ecx, level2_num_ceiling_blocks
    mov esi, 0
    
check_ceiling_loop:
    push ecx
    push esi
    
    lea ebx, level2_ceiling_x
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, level2_ceiling_width
    add eax, esi
    movzx eax, BYTE PTR [eax]
    add eax, ebx
    dec eax
    
    movzx edx, xPos
    cmp edx, ebx
    jl check_next_ceiling
    cmp edx, eax
    jg check_next_ceiling
    
    lea ebx, level2_ceiling_height
    add ebx, [esp]
    movzx ebx, BYTE PTR [ebx]
    
    movzx edx, yPos
    mov cl, bl
    sub cl, 3
    cmp dl, cl
    jl check_next_ceiling
    cmp dl, bl
    jg check_next_ceiling
    
    mov bl, bl
    
    pop esi
    pop ecx
    mov al, 1
    ret
    
check_next_ceiling:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne check_ceiling_loop
    
    mov al, 0
    ret
CheckLevel2PlatformCollision ENDP

CheckLevel2CeilingCollision PROC
    mov al, 0
    
    movzx ecx, level2_num_ceiling_blocks
    mov esi, 0
    
check_ceiling_block_loop:
    push ecx
    push esi
    
    lea ebx, level2_ceiling_x
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, level2_ceiling_width
    add eax, esi
    movzx eax, BYTE PTR [eax]
    add eax, ebx
    dec eax
    
    movzx edx, xPos
    cmp edx, ebx
    jl check_ceiling_next_block
    cmp edx, eax
    jg check_ceiling_next_block
    
    lea ebx, level2_ceiling_height
    add ebx, [esp]
    movzx ebx, BYTE PTR [ebx]
    
    movzx edx, yPos
    cmp edx, ebx
    jl check_ceiling_next_block
    add ebx, 1
    cmp edx, ebx
    jg check_ceiling_next_block
    
    pop esi
    pop ecx
    mov al, 1
    ret
    
check_ceiling_next_block:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne check_ceiling_block_loop
    
    movzx ecx, level2_num_towers
    mov esi, 0
    
check_ceiling_tower_loop:
    push ecx
    push esi
    
    lea ebx, level2_tower_x
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, level2_tower_width
    add eax, esi
    movzx eax, BYTE PTR [eax]
    add eax, ebx
    dec eax
    
    movzx edx, xPos
    cmp edx, ebx
    jl check_ceiling_next_tower
    cmp edx, eax
    jg check_ceiling_next_tower
    
    lea ebx, level2_tower_height
    add ebx, [esp]
    movzx ebx, BYTE PTR [ebx]
    
    mov eax, 30
    sub eax, ebx
    
    movzx edx, yPos
    cmp edx, eax
    jl check_ceiling_next_tower
    add eax, 1
    cmp edx, eax
    jg check_ceiling_next_tower
    
    pop esi
    pop ecx
    mov al, 1
    ret
    
check_ceiling_next_tower:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne check_ceiling_tower_loop
    
    mov al, 0
    ret
CheckLevel2CeilingCollision ENDP

IsPositionLevel2Platform PROC
    mov al, 0
    
    movzx ecx, level2_num_ceiling_blocks
    mov esi, 0
    
check_pos_ceiling_loop:
    push ecx
    push esi
    
    lea ebx, level2_ceiling_x
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, level2_ceiling_width
    add eax, esi
    movzx eax, BYTE PTR [eax]
    add eax, ebx
    dec eax
    
    movzx edx, xPos
    cmp edx, ebx
    jl check_pos_next_ceiling
    cmp edx, eax
    jg check_pos_next_ceiling
    
    lea ebx, level2_ceiling_height
    add ebx, [esp]
    movzx ebx, BYTE PTR [ebx]
    
    movzx edx, yPos
    cmp edx, ebx
    jl check_pos_next_ceiling
    
    add ebx, 1
    cmp edx, ebx
    jge check_pos_next_ceiling
    
    pop esi
    pop ecx
    mov al, 1
    ret
    
check_pos_next_ceiling:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne check_pos_ceiling_loop
    
    movzx ecx, level2_num_towers
    mov esi, 0
    
check_pos_tower_loop:
    push ecx
    push esi
    
    lea ebx, level2_tower_x
    add ebx, esi
    movzx ebx, BYTE PTR [ebx]
    
    lea eax, level2_tower_width
    add eax, esi
    movzx eax, BYTE PTR [eax]
    add eax, ebx
    dec eax
    
    movzx edx, xPos
    cmp edx, ebx
    jl check_pos_next_tower
    cmp edx, eax
    jg check_pos_next_tower
    
    lea ebx, level2_tower_height
    add ebx, [esp]
    movzx ebx, BYTE PTR [ebx]
    
    mov eax, 30
    sub eax, ebx
    dec eax
    
    movzx edx, yPos
    cmp edx, eax
    jl check_pos_next_tower
    
    add eax, 2
    cmp edx, eax
    jge check_pos_next_tower
    
    pop esi
    pop ecx
    mov al, 1
    ret
    
check_pos_next_tower:
    pop esi
    pop ecx
    inc esi
    dec ecx
    cmp ecx, 0
    jne check_pos_tower_loop
    
    mov al, 0
    ret
IsPositionLevel2Platform ENDP

DrawLevel2Enemies PROC
    cmp level2_goomba1_alive, 0
    je skipDrawL2G1
    mov dl, level2_goomba1X
    mov dh, level2_goomba1Y
    call Gotoxy
    mov eax, brown + (black * 16)
    call SetTextColor
    mov al, 'G'
    call WriteChar

skipDrawL2G1:
    cmp level2_goomba2_alive, 0
    je skipDrawL2G2
    mov dl, level2_goomba2X
    mov dh, level2_goomba2Y
    call Gotoxy
    mov eax, brown + (black * 16)
    call SetTextColor
    mov al, 'G'
    call WriteChar

skipDrawL2G2:
    cmp level2_koopa1Alive, 0
    je skipDrawL2K1
    mov dl, level2_koopa1X
    mov dh, level2_koopa1Y
    call Gotoxy
    mov eax, green + (black * 16)
    call SetTextColor
    cmp level2_koopa1State, 1
    je drawL2K1Walking
    mov al, 'S'
    call WriteChar
    jmp skipDrawL2K1
drawL2K1Walking:
    mov al, 'K'
    call WriteChar

skipDrawL2K1:
    cmp level2_koopa2Alive, 0
    je skipDrawL2K2
    mov dl, level2_koopa2X
    mov dh, level2_koopa2Y
    call Gotoxy
    mov eax, green + (black * 16)
    call SetTextColor
    cmp level2_koopa2State, 1
    je drawL2K2Walking
    mov al, 'S'
    call WriteChar
    jmp skipDrawL2K2
drawL2K2Walking:
    mov al, 'K'
    call WriteChar

skipDrawL2K2:
    mov eax, white + (black * 16)
    call SetTextColor
    ret
DrawLevel2Enemies ENDP

EraseLevel2Enemies PROC
    cmp level2_goomba1_alive, 0
    je skipEraseL2G1
    mov dl, level2_goomba1X
    mov dh, level2_goomba1Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, level2_goomba1X
    mov xPos, al
    mov al, level2_goomba1Y
    mov yPos, al
    
    call IsPositionLevel2Platform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseL2G1WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseL2G1
    
eraseL2G1WithPlatform:
    mov eax, gray + (black * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (black * 16)
    call SetTextColor

skipEraseL2G1:
    cmp level2_goomba2_alive, 0
    je skipEraseL2G2
    mov dl, level2_goomba2X
    mov dh, level2_goomba2Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, level2_goomba2X
    mov xPos, al
    mov al, level2_goomba2Y
    mov yPos, al
    
    call IsPositionLevel2Platform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseL2G2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseL2G2
    
eraseL2G2WithPlatform:
    mov eax, gray + (black * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (black * 16)
    call SetTextColor

skipEraseL2G2:
    cmp level2_koopa1Alive, 0
    je skipEraseL2K1
    mov dl, level2_koopa1X
    mov dh, level2_koopa1Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, level2_koopa1X
    mov xPos, al
    mov al, level2_koopa1Y
    mov yPos, al
    
    call IsPositionLevel2Platform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseL2K1WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseL2K1
    
eraseL2K1WithPlatform:
    mov eax, gray + (black * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (black * 16)
    call SetTextColor

skipEraseL2K1:
    cmp level2_koopa2Alive, 0
    je skipEraseL2K2
    mov dl, level2_koopa2X
    mov dh, level2_koopa2Y
    call Gotoxy
    
    mov al, xPos
    mov bl, yPos
    push eax
    push ebx
    
    mov al, level2_koopa2X
    mov xPos, al
    mov al, level2_koopa2Y
    mov yPos, al
    
    call IsPositionLevel2Platform
    mov cl, al
    
    pop ebx
    pop eax
    mov yPos, bl
    mov xPos, al
    
    cmp cl, 1
    je eraseL2K2WithPlatform
    mov al, ' '
    call WriteChar
    jmp skipEraseL2K2
    
eraseL2K2WithPlatform:
    mov eax, gray + (black * 16)
    call SetTextColor
    mov al, 219
    call WriteChar
    mov eax, white + (black * 16)
    call SetTextColor

skipEraseL2K2:
    ret
EraseLevel2Enemies ENDP

UpdateLevel2Enemies PROC
    cmp level2_goomba1_alive, 0
    je skipUpdateL2G1
    movsx eax, level2_goomba1_direction
    movsx ebx, level2_goomba1X
    add ebx, eax
    movzx ecx, level2_goomba1_min_x
    cmp bl, cl
    jle reverseL2G1
    movzx ecx, level2_goomba1_max_x
    cmp bl, cl
    jge reverseL2G1
    mov level2_goomba1X, bl
    jmp skipUpdateL2G1
reverseL2G1:
    neg level2_goomba1_direction

skipUpdateL2G1:
    cmp level2_goomba2_alive, 0
    je skipUpdateL2G2
    movsx eax, level2_goomba2_direction
    movsx ebx, level2_goomba2X
    add ebx, eax
    movzx ecx, level2_goomba2_min_x
    cmp bl, cl
    jle reverseL2G2
    movzx ecx, level2_goomba2_max_x
    cmp bl, cl
    jge reverseL2G2
    mov level2_goomba2X, bl
    jmp skipUpdateL2G2
reverseL2G2:
    neg level2_goomba2_direction

skipUpdateL2G2:
    cmp level2_koopa1Alive, 0
    je skipUpdateL2K1
    cmp level2_koopa1State, 0
    je skipUpdateL2K1
    movsx eax, level2_koopa1Dir
    movsx ebx, level2_koopa1X
    add ebx, eax
    movzx ecx, level2_koopa1_min_x
    cmp bl, cl
    jle reverseL2K1
    movzx ecx, level2_koopa1_max_x
    cmp bl, cl
    jge reverseL2K1
    mov level2_koopa1X, bl
    jmp skipUpdateL2K1
reverseL2K1:
    neg level2_koopa1Dir

skipUpdateL2K1:
    cmp level2_koopa2Alive, 0
    je skipUpdateL2K2
    cmp level2_koopa2State, 0
    je skipUpdateL2K2
    movsx eax, level2_koopa2Dir
    movsx ebx, level2_koopa2X
    add ebx, eax
    movzx ecx, level2_koopa2_min_x
    cmp bl, cl
    jle reverseL2K2
    movzx ecx, level2_koopa2_max_x
    cmp bl, cl
    jge reverseL2K2
    mov level2_koopa2X, bl
    jmp skipUpdateL2K2
reverseL2K2:
    neg level2_koopa2Dir

skipUpdateL2K2:
    ret
UpdateLevel2Enemies ENDP

CheckLevel2EnemyCollision PROC
    cmp level2_goomba1_alive, 0
    je checkL2G2
    movzx eax, xPos
    movzx ebx, level2_goomba1X
    sub eax, ebx
    cmp eax, 0
    jge l2g1Pos
    neg eax
l2g1Pos:
    cmp eax, 2
    jg checkL2G2
    movzx eax, yPos
    movzx ebx, level2_goomba1Y
    cmp verticalSpeed, 0
    jle checkL2G1Side
    sub eax, ebx
    cmp eax, -2
    jl checkL2G2
    cmp eax, 2
    jg checkL2G2
    jmp defeatL2G1
checkL2G1Side:
    cmp eax, ebx
    jne checkL2G2
    jmp respawnMarioL2
defeatL2G1:
    mov level2_goomba1_alive, 0
    add score, 100
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkL2G2

checkL2G2:
    cmp level2_goomba2_alive, 0
    je checkL2K1
    movzx eax, xPos
    movzx ebx, level2_goomba2X
    sub eax, ebx
    cmp eax, 0
    jge l2g2Pos
    neg eax
l2g2Pos:
    cmp eax, 2
    jg checkL2K1
    movzx eax, yPos
    movzx ebx, level2_goomba2Y
    cmp verticalSpeed, 0
    jle checkL2G2Side
    sub eax, ebx
    cmp eax, -2
    jl checkL2K1
    cmp eax, 2
    jg checkL2K1
    jmp defeatL2G2
checkL2G2Side:
    cmp eax, ebx
    jne checkL2K1
    jmp respawnMarioL2
defeatL2G2:
    mov level2_goomba2_alive, 0
    add score, 100
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkL2K1

checkL2K1:
    cmp level2_koopa1Alive, 0
    je checkL2K2
    movzx eax, xPos
    movzx ebx, level2_koopa1X
    sub eax, ebx
    cmp eax, 0
    jge l2k1Pos
    neg eax
l2k1Pos:
    cmp eax, 2
    jg checkL2K2
    movzx eax, yPos
    movzx ebx, level2_koopa1Y
    cmp verticalSpeed, 0
    jle checkL2K1Side
    sub eax, ebx
    cmp eax, -2
    jl checkL2K2
    cmp eax, 2
    jg checkL2K2
    cmp level2_koopa1State, 1
    je turnL2K1ToShell
    jmp killL2K1
turnL2K1ToShell:
    mov level2_koopa1State, 0
    add score, 100
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkL2K2
killL2K1:
    mov level2_koopa1Alive, 0
    add score, 200
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp checkL2K2
checkL2K1Side:
    cmp eax, ebx
    jne checkL2K2
    jmp respawnMarioL2

checkL2K2:
    cmp level2_koopa2Alive, 0
    je noCollisionL2
    movzx eax, xPos
    movzx ebx, level2_koopa2X
    sub eax, ebx
    cmp eax, 0
    jge l2k2Pos
    neg eax
l2k2Pos:
    cmp eax, 2
    jg noCollisionL2
    movzx eax, yPos
    movzx ebx, level2_koopa2Y
    cmp verticalSpeed, 0
    jle checkL2K2Side
    sub eax, ebx
    cmp eax, -2
    jl noCollisionL2
    cmp eax, 2
    jg noCollisionL2
    cmp level2_koopa2State, 1
    je turnL2K2ToShell
    jmp killL2K2
turnL2K2ToShell:
    mov level2_koopa2State, 0
    add score, 100
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp noCollisionL2
killL2K2:
    mov level2_koopa2Alive, 0
    add score, 200
    mov verticalSpeed, -3
    call PlayEnemySound
    jmp noCollisionL2
checkL2K2Side:
    cmp eax, ebx
    jne noCollisionL2
    jmp respawnMarioL2

respawnMarioL2:
    cmp marioState, 1
    jne respawnSmallMarioL2
    mov marioState, 0
    mov verticalSpeed, -2
    jmp noCollisionL2
respawnSmallMarioL2:
    dec lives
    call PlayEnemySound
    cmp lives, 0
    jg continueRespawnL2
    mov game_over_flag, 1
    jmp noCollisionL2
continueRespawnL2:
    mov xPos, 5
    mov yPos, 18
    mov isJumping, 0
    mov verticalSpeed, 0

noCollisionL2:
    ret
CheckLevel2EnemyCollision ENDP

DrawLevel2MysteryBlocks PROC
    mov esi, 0
drawL2BlockLoop:
    cmp esi, 6
    jge doneL2Blocks
    lea ebx, level2_mysteryHit
    add ebx, esi
    mov al, BYTE PTR [ebx]
    push eax
    push esi
    cmp esi, 0
    je drawBlock1
    cmp esi, 1
    je drawBlock2
    cmp esi, 2
    je drawBlock3
    cmp esi, 3
    je drawBlock4
    cmp esi, 4
    je drawBlock5
    cmp esi, 5
    je drawBlock6
    jmp nextL2Block
drawBlock1:
    movzx edx, level2_mystery1X
    movzx ebx, level2_mystery1Y
    jmp drawThisBlock
drawBlock2:
    movzx edx, level2_mystery2X
    movzx ebx, level2_mystery2Y
    jmp drawThisBlock
drawBlock3:
    movzx edx, level2_mystery3X
    movzx ebx, level2_mystery3Y
    jmp drawThisBlock
drawBlock4:
    movzx edx, level2_mystery4X
    movzx ebx, level2_mystery4Y
    jmp drawThisBlock
drawBlock5:
    movzx edx, level2_mystery5X
    movzx ebx, level2_mystery5Y
    jmp drawThisBlock
drawBlock6:
    movzx edx, level2_mystery6X
    movzx ebx, level2_mystery6Y
    jmp drawThisBlock
drawThisBlock:
    mov dh, bl
    mov dl, dl
    call Gotoxy
    mov al, byte ptr [esp + 4]
    cmp al, 1
    je setL2GrayColor
    mov eax, magenta + (black * 16)
    call SetTextColor
    jmp drawL2BlockChars
setL2GrayColor:
    mov eax, gray + (black * 16)
    call SetTextColor
drawL2BlockChars:
    mov al, byte ptr [esp + 4]
    cmp al, 1
    je drawL2X
    mov al, '?'
    call WriteChar
    mov al, '?'
    call WriteChar
    jmp nextL2Block
drawL2X:
    mov al, 'X'
    call WriteChar
    mov al, 'X'
    call WriteChar
nextL2Block:
    pop esi
    pop eax
    inc esi
    jmp drawL2BlockLoop
doneL2Blocks:
    mov eax, white + (black * 16)
    call SetTextColor
    ret
DrawLevel2MysteryBlocks ENDP

EraseLevel2MysteryBlocks PROC
    mov esi, 0
eraseL2BlockLoop:
    cmp esi, 6
    jge doneEraseL2Blocks
    push esi
    cmp esi, 0
    je eraseBlock1
    cmp esi, 1
    je eraseBlock2
    cmp esi, 2
    je eraseBlock3
    cmp esi, 3
    je eraseBlock4
    cmp esi, 4
    je eraseBlock5
    cmp esi, 5
    je eraseBlock6
    jmp nextEraseL2Block
eraseBlock1:
    movzx edx, level2_mystery1X
    movzx ebx, level2_mystery1Y
    jmp eraseThisBlock
eraseBlock2:
    movzx edx, level2_mystery2X
    movzx ebx, level2_mystery2Y
    jmp eraseThisBlock
eraseBlock3:
    movzx edx, level2_mystery3X
    movzx ebx, level2_mystery3Y
    jmp eraseThisBlock
eraseBlock4:
    movzx edx, level2_mystery4X
    movzx ebx, level2_mystery4Y
    jmp eraseThisBlock
eraseBlock5:
    movzx edx, level2_mystery5X
    movzx ebx, level2_mystery5Y
    jmp eraseThisBlock
eraseBlock6:
    movzx edx, level2_mystery6X
    movzx ebx, level2_mystery6Y
    jmp eraseThisBlock
eraseThisBlock:
    mov dh, bl
    mov dl, dl
    call Gotoxy
    mov al, ' '
    call WriteChar
    mov al, ' '
    call WriteChar
nextEraseL2Block:
    pop esi
    inc esi
    jmp eraseL2BlockLoop
doneEraseL2Blocks:
    ret
EraseLevel2MysteryBlocks ENDP

CheckLevel2MysteryBlockCollision PROC
    cmp verticalSpeed, 0
    jge noL2BlockHit
    mov esi, 0
checkL2BlockLoop:
    cmp esi, 6
    jge noL2BlockHit
    lea ebx, level2_mysteryHit
    add ebx, esi
    mov al, BYTE PTR [ebx]
    cmp al, 1
    je skipL2BlockCheck
    push esi
    cmp esi, 0
    je checkBlock1
    cmp esi, 1
    je checkBlock2
    cmp esi, 2
    je checkBlock3
    cmp esi, 3
    je checkBlock4
    cmp esi, 4
    je checkBlock5
    cmp esi, 5
    je checkBlock6
    jmp skipL2BlockCheckPop
checkBlock1:
    movzx ebx, level2_mystery1X
    movzx ecx, level2_mystery1Y
    jmp checkThisBlock
checkBlock2:
    movzx ebx, level2_mystery2X
    movzx ecx, level2_mystery2Y
    jmp checkThisBlock
checkBlock3:
    movzx ebx, level2_mystery3X
    movzx ecx, level2_mystery3Y
    jmp checkThisBlock
checkBlock4:
    movzx ebx, level2_mystery4X
    movzx ecx, level2_mystery4Y
    jmp checkThisBlock
checkBlock5:
    movzx ebx, level2_mystery5X
    movzx ecx, level2_mystery5Y
    jmp checkThisBlock
checkBlock6:
    movzx ebx, level2_mystery6X
    movzx ecx, level2_mystery6Y
    jmp checkThisBlock
checkThisBlock:
    movzx edx, xPos
    cmp edx, ebx
    jl skipL2BlockCheckPop
    add ebx, 1
    cmp edx, ebx
    jg skipL2BlockCheckPop
    add ecx, 1
    movzx edx, yPos
    cmp edx, ecx
    jne skipL2BlockCheckPop
    pop esi
    lea ebx, level2_mysteryHit
    add ebx, esi
    mov BYTE PTR [ebx], 1
    cmp esi, 1
    je spawnL2FF1
    cmp esi, 3
    je spawnL2FF2
    cmp esi, 4
    je spawnL2FF3
    jmp l2BlockHitDone
spawnL2FF1:
    mov level2_fireFlower1Active, 1
    mov al, level2_mystery2X
    mov level2_fireFlower1X, al
    mov al, level2_mystery2Y
    dec al
    mov level2_fireFlower1Y, al
    call PlaySecretSound
    jmp l2BlockHitDone
spawnL2FF2:
    mov level2_fireFlower2Active, 1
    mov al, level2_mystery4X
    mov level2_fireFlower2X, al
    mov al, level2_mystery4Y
    dec al
    mov level2_fireFlower2Y, al
    call PlaySecretSound
    jmp l2BlockHitDone
spawnL2FF3:
    mov level2_fireFlower3Active, 1
    mov al, level2_mystery5X
    mov level2_fireFlower3X, al
    mov al, level2_mystery5Y
    dec al
    mov level2_fireFlower3Y, al
    call PlaySecretSound
l2BlockHitDone:
    call PlayBlockBreakSound
    mov verticalSpeed, 1
    jmp noL2BlockHit
skipL2BlockCheckPop:
    pop esi
skipL2BlockCheck:
    inc esi
    jmp checkL2BlockLoop
noL2BlockHit:
    ret
CheckLevel2MysteryBlockCollision ENDP

DrawLevel2FireFlowers PROC
    cmp level2_fireFlower1Active, 0
    je skipL2FF1
    mov dl, level2_fireFlower1X
    mov dh, level2_fireFlower1Y
    call Gotoxy
    mov eax, red + (black * 16)
    call SetTextColor
    mov al, 'F'
    call WriteChar
    inc dl
    call Gotoxy
    mov al, 'F'
    call WriteChar
skipL2FF1:
    cmp level2_fireFlower2Active, 0
    je skipL2FF2
    mov dl, level2_fireFlower2X
    mov dh, level2_fireFlower2Y
    call Gotoxy
    mov eax, red + (black * 16)
    call SetTextColor
    mov al, 'F'
    call WriteChar
    inc dl
    call Gotoxy
    mov al, 'F'
    call WriteChar
skipL2FF2:
    cmp level2_fireFlower3Active, 0
    je skipL2FF3
    mov dl, level2_fireFlower3X
    mov dh, level2_fireFlower3Y
    call Gotoxy
    mov eax, red + (black * 16)
    call SetTextColor
    mov al, 'F'
    call WriteChar
inc dl
call Gotoxy
mov al, 'F'
call WriteChar
skipL2FF3:
mov eax, white + (black * 16)
call SetTextColor
ret
DrawLevel2FireFlowers ENDP
EraseLevel2FireFlowers PROC
cmp level2_fireFlower1Active, 0
je skipEraseL2FF1
mov dl, level2_fireFlower1X
mov dh, level2_fireFlower1Y
call Gotoxy
mov al, ' '
call WriteChar
mov al, ' '
call WriteChar
skipEraseL2FF1:
cmp level2_fireFlower2Active, 0
je skipEraseL2FF2
mov dl, level2_fireFlower2X
mov dh, level2_fireFlower2Y
call Gotoxy
mov al, ' '
call WriteChar
mov al, ' '
call WriteChar
skipEraseL2FF2:
cmp level2_fireFlower3Active, 0
je skipEraseL2FF3
mov dl, level2_fireFlower3X
mov dh, level2_fireFlower3Y
call Gotoxy
mov al, ' '
call WriteChar
mov al, ' '
call WriteChar
skipEraseL2FF3:
ret
EraseLevel2FireFlowers ENDP
CheckLevel2FireFlowerCollision PROC
cmp level2_fireFlower1Active, 0
je checkL2FF2
movzx eax, xPos
movzx ebx, level2_fireFlower1X
sub eax, ebx
cmp eax, 0
jge l2ff1XPos
neg eax
l2ff1XPos:
cmp eax, 3
jg checkL2FF2
movzx eax, yPos
movzx ebx, level2_fireFlower1Y
sub eax, ebx
cmp eax, 0
jge l2ff1YPos
neg eax
l2ff1YPos:
cmp eax, 2
jg checkL2FF2
mov level2_fireFlower1Active, 0
mov marioFireMode, 1
mov fireballsLeft, 3
add score, 1000
call PlayPowerupSound
checkL2FF2:
cmp level2_fireFlower2Active, 0
je checkL2FF3
movzx eax, xPos
movzx ebx, level2_fireFlower2X
sub eax, ebx
cmp eax, 0
jge l2ff2XPos
neg eax
l2ff2XPos:
cmp eax, 3
jg checkL2FF3
movzx eax, yPos
movzx ebx, level2_fireFlower2Y
sub eax, ebx
cmp eax, 0
jge l2ff2YPos
neg eax
l2ff2YPos:
cmp eax, 2
jg checkL2FF3
mov level2_fireFlower2Active, 0
mov marioFireMode, 1
mov fireballsLeft, 3
add score, 1000
call PlayPowerupSound
checkL2FF3:
cmp level2_fireFlower3Active, 0
je noL2FFCollision
movzx eax, xPos
movzx ebx, level2_fireFlower3X
sub eax, ebx
cmp eax, 0
jge l2ff3XPos
neg eax
l2ff3XPos:
cmp eax, 3
jg noL2FFCollision
movzx eax, yPos
movzx ebx, level2_fireFlower3Y
sub eax, ebx
cmp eax, 0
jge l2ff3YPos
neg eax
l2ff3YPos:
cmp eax, 2
jg noL2FFCollision
mov level2_fireFlower3Active, 0
mov marioFireMode, 1
mov fireballsLeft, 3
add score, 1000
call PlayPowerupSound
noL2FFCollision:
ret
CheckLevel2FireFlowerCollision ENDP

DrawBoss PROC
cmp bossAlive, 0
je skipDrawBoss
mov dl, bossX
mov dh, bossY
call Gotoxy
mov eax, red + (red * 16)
call SetTextColor
mov al, 'B'
call WriteChar
inc dl
call Gotoxy
mov al, 'B'
call WriteChar
mov dl, bossX
mov dh, bossY
inc dh
call Gotoxy
mov al, 'B'
call WriteChar
inc dl
call Gotoxy
mov al, 'B'
call WriteChar
skipDrawBoss:
mov eax, white + (black * 16)
call SetTextColor
ret
DrawBoss ENDP

EraseBoss PROC
    cmp bossAlive, 0
    je skipEraseBoss
    
    mov dl, bossX
    mov dh, bossY
    call Gotoxy
    mov al, ' '
    call WriteChar

    mov dl, bossX
    inc dl
    mov dh, bossY
    call Gotoxy
    mov al, ' '
    call WriteChar

    mov dl, bossX
    mov dh, bossY
    inc dh
    call Gotoxy
    mov al, ' '
    call WriteChar

    mov dl, bossX
    inc dl
    mov dh, bossY
    inc dh
    call Gotoxy
    mov al, ' '
    call WriteChar

skipEraseBoss:
    ret
EraseBoss ENDP


UpdateBoss PROC
cmp bossAlive, 0
je skipBossUpdate
inc bossFrameCounter
cmp bossFrameCounter, 3
jl checkBossFire
mov bossFrameCounter, 0
movsx eax, bossDir
movsx ebx, bossX
add ebx, eax
movzx ecx, bossMinX
cmp bl, cl
jle reverseBossX
movzx ecx, bossMaxX
cmp bl, cl
jge reverseBossX
mov bossX, bl
jmp checkBossY
reverseBossX:
neg bossDir
checkBossY:
mov eax, 5
call RandomRange
cmp eax, 0
jne checkBossFire
movsx eax, bossVertDir
cmp eax, 0
jne moveBossY
mov eax, 3
call RandomRange
cmp eax, 0
je setBossUp
cmp eax, 1
je setBossDown
jmp checkBossFire
setBossUp:
mov bossVertDir, -1
jmp checkBossFire
setBossDown:
mov bossVertDir, 1
jmp checkBossFire
moveBossY:
movsx eax, bossVertDir
movsx ebx, bossY
add ebx, eax
movzx ecx, bossMinY
cmp bl, cl
jle stopBossY
movzx ecx, bossMaxY
cmp bl, cl
jge stopBossY
mov bossY, bl
jmp checkBossFire
stopBossY:
mov bossVertDir, 0
checkBossFire:
inc bossFireCounter
cmp bossFireCounter, 40
jl skipBossUpdate
mov bossFireCounter, 0
cmp bossFire1Active, 0
je useBossFire1
cmp bossFire2Active, 0
je useBossFire2
jmp skipBossUpdate
useBossFire1:
mov bossFire1Active, 1
mov al, bossX
mov bossFire1X, al
mov al, bossY
mov bossFire1Y, al
mov bossFire1Dir, -1
call PlayBlockBreakSound
jmp skipBossUpdate
useBossFire2:
mov bossFire2Active, 1
mov al, bossX
mov bossFire2X, al
mov al, bossY
mov bossFire2Y, al
mov bossFire2Dir, -1
call PlayBlockBreakSound
skipBossUpdate:
ret
UpdateBoss ENDP
UpdateBossFire PROC
cmp bossFire1Active, 0
je checkBossFire2
movsx eax, bossFire1Dir
mov ebx, 3
imul eax, ebx
movsx ebx, bossFire1X
add ebx, eax
cmp bl, 0
jl deactivateBossFire1
mov bossFire1X, bl
jmp checkBossFire2
deactivateBossFire1:
mov bossFire1Active, 0
checkBossFire2:
cmp bossFire2Active, 0
je skipBossFireUpdate
movsx eax, bossFire2Dir
mov ebx, 3
imul eax, ebx
movsx ebx, bossFire2X
add ebx, eax
cmp bl, 0
jl deactivateBossFire2
mov bossFire2X, bl
jmp skipBossFireUpdate
deactivateBossFire2:
mov bossFire2Active, 0
skipBossFireUpdate:
ret
UpdateBossFire ENDP
DrawBossFire PROC
cmp bossFire1Active, 0
je skipBossFire1
mov dl, bossFire1X
mov dh, bossFire1Y
call Gotoxy
mov eax, yellow + (black * 16)
call SetTextColor
mov al, 'F'
call WriteChar
skipBossFire1:
cmp bossFire2Active, 0
je skipBossFire2
mov dl, bossFire2X
mov dh, bossFire2Y
call Gotoxy
mov eax, yellow + (black * 16)
call SetTextColor
mov al, 'F'
call WriteChar
skipBossFire2:
mov eax, white + (black * 16)
call SetTextColor
ret
DrawBossFire ENDP
EraseBossFire PROC
cmp bossFire1Active, 0
je skipEraseBossFire1
mov dl, bossFire1X
mov dh, bossFire1Y
call Gotoxy
mov al, ' '
call WriteChar
skipEraseBossFire1:
cmp bossFire2Active, 0
je skipEraseBossFire2
mov dl, bossFire2X
mov dh, bossFire2Y
call Gotoxy
mov al, ' '
call WriteChar
skipEraseBossFire2:
ret
EraseBossFire ENDP
CheckBossFireCollision PROC
cmp bossFire1Active, 0
je checkBFire2
movzx eax, xPos
movzx ebx, bossFire1X
sub eax, ebx
cmp eax, 0
jge bfire1Pos
neg eax
bfire1Pos:
cmp eax, 2
jg checkBFire2
movzx eax, yPos
movzx ebx, bossFire1Y
sub eax, ebx
cmp eax, 0
jge bfire1YPos
neg eax
bfire1YPos:
cmp eax, 2
jg checkBFire2
mov bossFire1Active, 0
jmp marioHitByBoss
checkBFire2:
cmp bossFire2Active, 0
je noBossFireHit
movzx eax, xPos
movzx ebx, bossFire2X
sub eax, ebx
cmp eax, 0
jge bfire2Pos
neg eax
bfire2Pos:
cmp eax, 2
jg noBossFireHit
movzx eax, yPos
movzx ebx, bossFire2Y
sub eax, ebx
cmp eax, 0
jge bfire2YPos
neg eax
bfire2YPos:
cmp eax, 2
jg noBossFireHit
mov bossFire2Active, 0
jmp marioHitByBoss
marioHitByBoss:
dec lives
call PlayEnemySound
cmp lives, 0
jg respawnFromBoss
mov game_over_flag, 1
jmp noBossFireHit
respawnFromBoss:
mov xPos, 5
mov yPos, 18
mov isJumping, 0
mov verticalSpeed, 0
mov marioFireMode, 0
mov fireballsLeft, 0
noBossFireHit:
ret
CheckBossFireCollision ENDP
CheckBossFireballHit PROC
cmp bossAlive, 0
je noBossHit
cmp fireball1Active, 0
je checkFB2Boss
movzx eax, fireball1X
movzx ebx, bossX
sub eax, ebx
cmp eax, 0
jge fb1bossPos
neg eax
fb1bossPos:
cmp eax, 3
jg checkFB2Boss
movzx eax, fireball1Y
movzx ebx, bossY
sub eax, ebx
cmp eax, 0
jge fb1bossYPos
neg eax
fb1bossYPos:
cmp eax, 2
jg checkFB2Boss
mov fireball1Active, 0
dec bossHealth
add score, 500
call PlayEnemySound
cmp bossHealth, 0
jg checkFB2Boss
mov bossAlive, 0
add score, 5000
jmp noBossHit
checkFB2Boss:
cmp fireball2Active, 0
je noBossHit
movzx eax, fireball2X
movzx ebx, bossX
sub eax, ebx
cmp eax, 0
jge fb2bossPos
neg eax
fb2bossPos:
cmp eax, 3
jg noBossHit
movzx eax, fireball2Y
movzx ebx, bossY
sub eax, ebx
cmp eax, 0
jge fb2bossYPos
neg eax
fb2bossYPos:
cmp eax, 2
jg noBossHit
mov fireball2Active, 0
dec bossHealth
add score, 500
call PlayEnemySound
cmp bossHealth, 0
jg noBossHit
mov bossAlive, 0
add score, 5000
noBossHit:
ret
CheckBossFireballHit ENDP
DrawAxe PROC
cmp bossAlive, 1
je skipAxe
cmp axeCollected, 1
je skipAxe
mov dl, axeX
mov dh, axeY
call Gotoxy
mov eax, yellow + (black * 16)
call SetTextColor
mov al, 'A'
call WriteChar
mov al, 'X'
call WriteChar
mov al, 'E'
call WriteChar
mov eax, white + (black * 16)
call SetTextColor
skipAxe:
ret
DrawAxe ENDP
EraseAxe PROC
cmp bossAlive, 1
je skipEraseAxe
cmp axeCollected, 1
je skipEraseAxe
mov dl, axeX
mov dh, axeY
call Gotoxy
mov al, ' '
call WriteChar
mov al, ' '
call WriteChar
mov al, ' '
call WriteChar
skipEraseAxe:
ret
EraseAxe ENDP


PlayLevel2Music PROC
    cmp soundEnabled, 0
    je skipMusic
    
    INVOKE mciSendStringA, ADDR mciStopAll, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR mciCloseAll, NULL, 0, NULL
    
    INVOKE mciSendStringA, ADDR mciOpenLevel4, ADDR mciReturnString, 128, NULL
    INVOKE mciSendStringA, ADDR mciPlayLevel4, NULL, 0, NULL
    
skipMusic:
    ret
PlayLevel2Music ENDP

StopLevel2Music PROC
    INVOKE mciSendStringA, ADDR mciStopLevel4, NULL, 0, NULL
    INVOKE mciSendStringA, ADDR mciCloseLevel4, NULL, 0, NULL
    ret
StopLevel2Music ENDP


DrawPrincessSavedSplash PROC
    mov dl,20
    mov dh,4
    call Gotoxy
    mov edx, OFFSET princessSavedSplash1
    call WriteString
    
    mov dl,20
    mov dh,5
    call Gotoxy
    mov edx, OFFSET princessSavedSplash2
    call WriteString
    
    mov dl,20
    mov dh,6
    call Gotoxy
    mov edx, OFFSET princessSavedSplash3
    call WriteString
    
    mov dl,20
    mov dh,7
    call Gotoxy
    mov edx, OFFSET princessSavedSplash4
    call WriteString
    
    mov dl,20
    mov dh,8
    call Gotoxy
    mov edx, OFFSET princessSavedSplash5
    call WriteString
    
    mov dl,20
    mov dh,9
    call Gotoxy
    mov edx, OFFSET princessSavedSplash6
    call WriteString
    
    mov dl,25
    mov dh,11
    call Gotoxy
    mov edx, OFFSET princessSavedSplash7
    call WriteString
    
    mov dl,25
    mov dh,12
    call Gotoxy
    mov edx, OFFSET princessSavedSplash8
    call WriteString
    
    mov dl,25
    mov dh,13
    call Gotoxy
    mov edx, OFFSET princessSavedSplash9
    call WriteString
    
    mov dl,25
    mov dh,14
    call Gotoxy
    mov edx, OFFSET princessSavedSplash10
    call WriteString
    
    mov dl,25
    mov dh,15
    call Gotoxy
    mov edx, OFFSET princessSavedSplash11
    call WriteString
    
    mov dl,25
    mov dh,16
    call Gotoxy
    mov edx, OFFSET princessSavedSplash12
    call WriteString
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    
    mov dl,35
    mov dh,19
    call Gotoxy
    mov edx, OFFSET congratulationsMsg
    call WriteString
    
    mov dl,30
    mov dh,21
    call Gotoxy
    mov edx, OFFSET princessSavedMsg
    call WriteString
    
    mov eax, cyan + (black * 16)
    call SetTextColor
    
    mov dl,40
    mov dh,24
    call Gotoxy
    mov edx, OFFSET yourScoreMsg
    call WriteString
    mov eax, score
    call WriteDec
    
    mov eax, white + (black * 16)
    call SetTextColor
    
    mov dl,28
    mov dh,27
    call Gotoxy
    mov edx, OFFSET levelCompleteMsg2
    call WriteString
    
    ret
DrawPrincessSavedSplash ENDP

PrincessSavedScreen PROC
    call StopAllMusic
    call PlayVictorySound

    mov eax, 0 + (black * 16)
    call SetTextColor
    call ClrScr
    
    mov ecx, 30

clearPrincessScreenLoop:
    push ecx
    mov dh, cl
    dec dh
    mov dl, 0
    call Gotoxy    
    mov ecx, 120

printBlackSpacesPrincess:
    mov al, ' '
    call WriteChar
    loop printBlackSpacesPrincess
    
    pop ecx
    loop clearPrincessScreenLoop

princessSavedColorCycle:
    mov eax, magenta + (black * 16)
    call SetTextColor
    call DrawPrincessSavedSplash
    mov eax, 300
    call Delay
    call CheckPrincessInput
    cmp al, 1
    je setPrincessMenuChoice
    
    mov eax, yellow + (black * 16)
    call SetTextColor
    call DrawPrincessSavedSplash
    mov eax, 300
    call Delay
    call CheckPrincessInput
    cmp al, 1
    je setPrincessMenuChoice
    
    mov eax, cyan + (black * 16)
    call SetTextColor
    call DrawPrincessSavedSplash
    mov eax, 300
    call Delay
    call CheckPrincessInput
    cmp al, 1
    je setPrincessMenuChoice
    
    mov eax, lightGreen + (black * 16)
    call SetTextColor
    call DrawPrincessSavedSplash
    mov eax, 300
    call Delay
    call CheckPrincessInput
    cmp al, 1
    je setPrincessMenuChoice
    
    mov eax, white + (black * 16)
    call SetTextColor
    call DrawPrincessSavedSplash
    mov eax, 300
    call Delay
    call CheckPrincessInput
    cmp al, 1
    je setPrincessMenuChoice
    
    jmp princessSavedColorCycle

setPrincessMenuChoice:
    mov level_complete_choice, 2
    mov eax, white + (black * 16)
    call SetTextColor
    ret
PrincessSavedScreen ENDP

CheckPrincessInput PROC
    mov al, 0
    call ReadKey
    
    cmp al, 13
    je inputEnterPrincess
    
    mov al, 0
    ret

inputEnterPrincess:
    mov al, 1
    ret
CheckPrincessInput ENDP

CheckAxeCollection PROC
cmp bossAlive, 1
je noAxeCollect
cmp axeCollected, 1
je noAxeCollect
movzx eax, xPos
movzx ebx, axeX
sub eax, ebx
cmp eax, 0
jge axeXPos
neg eax
axeXPos:
cmp eax, 4
jg noAxeCollect
movzx eax, yPos
movzx ebx, axeY
sub eax, ebx
cmp eax, 0
jge axeYPos
neg eax
axeYPos:
cmp eax, 2
jg noAxeCollect
mov axeCollected, 1
call SaveHighScore
mov levelComplete, 1
noAxeCollect:
ret
CheckAxeCollection ENDP




END main