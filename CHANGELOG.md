# 1.2.0 
## 06/12/2026 
- Fixed wounds randomly flashing.
- Newly made parts of the body are cached as bitmaps.
- Fixed melee weapons flashing when starting to block whilst walking.
- Fixed how blocking a melee attacks makes the weapon start flashing.
- Fixed how some melee attacks make the weapon invisible, and change visibility of the wrong hands, whilst not setting the correct hand skins.
- Fixed how some animations have the wrong hand skins(switching weapons).
## 07/12/2026
- Fixed how sometimes damage of body and head are not set correctly for a frame when moving and looking at opposite side & when dying.
- Fixed shirt/armour frame flashing in certain cases.
- Fixed zombies having flashing head injuries during menu and gameplay(still other bugs related to zombies).
- Fixed second hand flashing on some animations and when holding 2 handed weapon.
## 08/12/2026
- Fixed mouth flashing.
- Implemented off-screen culling characters.
## 09/12/2026 
- Implemented smart culling on characters, where non-needed gotoAndStops do not run at all when the unit is invisible.
- Implemented off-screen culling for non-rasterized particles.
- Characters/Particles off-screen will not have their z value modified.
- Fixed converted zombies having wrong hand sprite skin.
- Fixed obstacles(like spikes) not updating their frames.
## 10/12/2026 
- Fixed a bug where NaN headSpray value caused the head injuries of zombies(and rarely of normal units) to flash.
- Fixed zombies start-up animation having wrong hand skin caused by cached frame being undefined.
## 11/12/2026
- Fixed flashing second hand in menus when holding a 2 handed gun. 
# 1.3.0
## 11/12/2026
- Fixed a bug that caused continous search of colliders even if not needed to.
- Caching the correct body parts rather than everything.
- Changed some setting from null to deleting it entirely.
## 12/12/2026 
- Disabled some unnecessary mouse click checks.
- Tacbar is now invisile rather than having alpha set to 0.
- Replaced many new Object()s with a single static Object. Should lower the GC.
- Instead of having multiple onEnterFrame instances for MadnessParticle, having MadWorld handle everything is much simpler.
## 13/12/2026
- Added a variable called updateFunction for particles and characters, which is set in the places where onEnterFrame was being set.
- Disabled smoothing for dead bodies. Caused unnecessary filters that ate at CPU time.
- Fixed infinite rotation change for bodies caused by recoil.
## 14/12/2026
- Disabled head caching(-1.21ms).
- Stop the skins of characters from playing by default(-1.91ms).
- Fixed ordering of obstacle visibility updater.
- Caching as bitmap decals on obstacles.
- Replaced splice with a faster way in MadWorld.
- Check for the bounds of floors and walls before the actual collisions.
## 15/12/2026
- Improved depth setting function.
## 22/12/2026
- Improved room bound checks operations.
- Improved performance of checkAttackHit().