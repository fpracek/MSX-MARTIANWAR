//─────────────────────────────────────────────────────────────────────────────
//  MARTIAN WAR 2024 Fausto Pracek (fpracek@gmail.com)
//─────────────────────────────────────────────────────────────────────────────

// FILE: martian.h

void main();                                                    // Entry point
void InitScreen();                                              // Screen setup
void LoadTiles();                                               // Load tiles definition
void GameScreenRedraw();                                        // Game screen redraw
void PutHumanOnScreen(u8 id, u8 shape);                         // Put static human at position
void PrintTileAt(u8 x, u8 y, u8 tile);                          // Print a tale into VDP layout location
void InitVDP();                                                 // VDP initialization
void LoadSprites();                                             // Load sprites
void PutSprite(u8 x, u8 y, u8 id);                              // Display sprite on screen
u8 GameLoop(u8 selectedLevel);                                  // Game loop
u8 GetControllerDirection();                                    // Get controllers direction
bool CheckControllerTriggerButtonPressed();                     // Get controller trigger button pressed
void TimerReset();                                              // Timer reset
void VSyncCallback();                                           // TIMI hook callback
void WaitVBlank();                                              // Wait for V-Blank period
void RemoveMartianShips();                                      // Remove martian ships sprites from display
u8 GetFirstMartianHideShip();                                   // Return first not hide martian ship ID
u8 GetMartianShipsOnScreen();                                   // Return how many martian ships are present on display
void ShowPresentation();                                        // Show presentation
void PrintTextAt(u8 x, u8 y, const c8* str);                    // Print text at position
void LevelSelection();                                          // Level selection
void PrintNumberAt(u8 x, u8 y, u8 value);                       // Print number at position
void ChangeNumberFontOffset(bool status);                       // Change number font offest
void RunningHumanLoop(signed char direction,u8 finalPosition);  // Running human loop
void InvertAlphabetCharsMode();                                 // Invert alphabet characters mode
