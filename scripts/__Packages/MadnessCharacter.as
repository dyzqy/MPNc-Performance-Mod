class MadnessCharacter extends MovieClip
{
   var targetsHit;
   var targetsTac;
   var myLockList;
   var resurrectFlashColor;
   var onEnterFrame;
   var myDataRef;
   var myRoster;
   var myFaction;
   var onMouseDown;
   var onMouseUp;
   var myMission;
   var myLeader;
   var mySpeed;
   var myTacBar;
   var myMash;
   var myHealth;
   var mySubStatus;
   var mySprite;
   var mySubWalk;
   var mySubIdle;
   var myPulseNumber;
   var doorLockBoost;
   var myTactics;
   var myTacMod;
   var myTacticsMax;
   var slowMoActive;
   var hittingObstacle;
   var myWidth;
   var intendedTarget;
   var targetPickup;
   var targetApproach;
   var myAccel;
   var intendedX;
   var intendedY;
   var myLastRoom;
   var intendedRoom;
   var stairsAdjustMove;
   var targetObstacle;
   var myAttackTarget;
   var targetActivator;
   var myColorTransform;
   var myColor;
   var whipRange;
   var myBlasts;
   var myHealthMax;
   var myStatusTEXT;
   var myMissionTEXT;
   var targetLockTEXT;
   var pathFindTEXT;
   var nameTEXT;
   var targetDoor;
   var autoX;
   var autoY;
   var intendedRot;
   var myDash;
   var grappleTimer;
   var targetEnemy;
   var magicLevel;
   var myHeight;
   var myDepth;
   var myReload;
   var myBlood;
   var traitBravery;
   var traitCover;
   var traitDistracted;
   var traitTriggerFinger;
   var traitCombatSkill;
   var bulletCheckDistance;
   var bulletRotation;
   static var allRosters;
   static var aimingSprite;
   static var damageDifficultyMod = new Number();
   static var playerLives = new Number();
   var amPlayer = new Boolean();
   var wounded = new Number();
   var tacRerchargeDelay = 90;
   var tacTimer = new Number();
   var tacDisplayTimer = new Number();
   var myHeadArmor = new Number();
   var myBodyArmor = new Number();
   var meleeHealth = new Number();
   var meleeHealthTimer = new Number();
   var grappleTimerMax = 100;
   var magicChargeTimer = -1;
   var magicLevel2Threshold = 5;
   var headSpray = 0;
   var bodySpray = 0;
   var headDamage = 0;
   var bodyDamage = 0;
   var headBloodTimer = 0;
   var noDamage = false;
   var deadMan = false;
   var amInjured = false;
   var amBleeding = false;
   var myWeapon = new Number();
   var myHat = new Number();
   var myMask = new Number();
   var myMouth = new Number();
   var myShirt = new Number();
   var recoilTimer = new Number();
   var deathTimer = new Number();
   var blocking = false;
   var pickupTimer = new Number();
   var aimTimer = -1;
   var aimFlashTimer = 50;
   var resurrectFlashTimer = 0;
   var magicFlashTimer = 0;
   var lastHitTimer = new Number();
   var emptyClipTimer = new Number();
   var mySpeedRight = new Number();
   var mySpeedDown = new Number();
   var myStatus = new String();
   // 22/11/2026 dyzqy: A Boolean is faster to check than a String!
   var isFacingRight:Boolean = false;
   var facingOpposite = false;
   var myGameSpeed = new Number();
   var slowmoSpeedMod = new Number();
   var actionSlowdown = false;
   var amDodging = false;
   var backtrackTimer = new Number();
   var heavySpeedMod = new Number();
   var lastStairsAngle = new Number();
   var moveLeft = false;
   var moveRight = false;
   var moveUp = false;
   var moveDown = false;
   var toggleAction = false;
   var toggleGuard = false;
   var toggleReload = false;
   var togglePickup = false;
   var toggleSlowmo = false;
   var mouseTimer = -1;
   var mouseTime2x = 9;
   var mouseClick = false;
   var mouseReleaseTimer = 2;
   var mouseHold = false;
   var mouse2x = false;
   var myAimX = new Number();
   var myAimY = new Number();
   var mouseLock = false;
   var actionTimer = new Number();
   var swapTimer = new Number();
   var rofTimer = new Number();
   var meleeCombos = new Number();
   var meleeComboTimer = new Number();
   var smgAimTimer = 1;
   var rofAdjust = new Number();
   var shootWaitBuffer = 30;
   var rofLastFrame = 1;
   var reloadTimer = -1;
   var dashTimer = -1;
   var dashTimeEnable = 6;
   var lifeSpan = new Number();
   var invincibleTimer = new Number();
   var slowmoTimer = new Number();
   var doorLock = false;
   var pathFind = false;
   var targetLock = false;
   var ignoreRooms = false;
   var interactTarget = undefined;
   var interactType = new String();
   var myRoom = new Object();
   var targetX = new Number();
   var targetY = new Number();
   var advanceX = new Number();
   var advanceY = new Number();
   var missionTimer = 99999999999;
   var shotTimer = 99999999999;
   var inRange = false;
   var shootReady = false;
   var myMorale = new Number();
   var awake = true;
   var freakOutTimer = new Number();
   var myAimAI = new Number();
   var totalFrameDamage = new Number();
   var thrownHook = false;
   var updateFunction:Function;
   static var point:Object = new Object();
   function MadnessCharacter()
   {
      super();
      this.targetsHit = new Array();
      this.targetsTac = new Array();
      this.myLockList = new Array();
      this.resurrectFlashColor = new Array();
      // 13/12/2026 dyzqy: Replaced onEnterFrame event with a loop in MadWorld
      // this.onEnterFrame = this.tick;
      this.updateFunction = this.tick;
      MadWorld.allCharacters.push(this);
   }
   function init(inRef, inRosterRef, inFaction, inPlayer, inRoster, myDoor, myStartX, myStartY)
   {
      this.myDataRef = inRef;
      this.myDataRef.mySprite = this;
      this.myRoster = inRosterRef;
      this.myFaction = inFaction;
      this.amPlayer = inPlayer;
      if(this.amPlayer)
      {
         this.onMouseDown = this.mouseDown;
         this.onMouseUp = this.mouseUp;
      }
      if(this.myDataRef.amZombie)
      {
         this.myMission = "patrol";
      }
      else if(this.myRoster == MadnessRoster.playerRoster)
      {
         this.myMission = "patrol";
         if(MadnessGameSelect.gameMode == "arena")
         {
            this.myMission = "engage";
         }
         if(MadnessRoster.playerRoster.teamLeader.mySprite.lifeSpan > 90)
         {
            this.myMission = "engage";
         }
      }
      else
      {
         this.myMission = "follow";
      }
      this.myLeader = this.myRoster.teamLeader.mySprite;
      this._x = myStartX;
      this._y = myStartY;
      if(this.myDataRef.loggedX != undefined)
      {
         this._x = this.myDataRef.loggedX;
      }
      if(this.myDataRef.loggedY != undefined)
      {
         this._y = this.myDataRef.loggedY;
      }
      this.refreshStats();
      if(myDoor.myDir == "right" || myDoor.myDir == "left")
      {
         // TODO: Implement the same system in myDoor.myDir
         this.isFacingRight = (myDoor.myDir == "right");
      }
      else if(SwainMath.randomNumber(0,1) == 0)
      {
         this.isFacingRight = true;
      }
      else
      {
         this.isFacingRight = false;
      }
      if(this.isFacingRight)
      {
         this.myAimX = this._x + 50;
         this.mySpeedRight = this.mySpeed;
      }
      else
      {
         this.isFacingRight = false;
         this.myAimX = this._x - 50;
         this.mySpeedRight = - this.mySpeed;
         this._xscale = -100;
      }
      this.myAimY = this._y - 50;
      this.rofTimer = 9999;
      this.myWeapon = this.myDataRef.myWeapon;
      this.myRoom = this._parent.determineRoom(this._x,this._y);
      this._alpha = 100;
      this.myTacBar._alpha = 0;
      this.tacTimer = this.tacRerchargeDelay;
      this.myMash._alpha = 0;
      this.myMash.gotoAndStop(1);
      this.myMash._visible = false;
      if(this.myHealth <= 0 && this.myDataRef.noPaint)
      {
         this.myStatus = this.myDataRef.lastStatus;
         this.mySubStatus = this.myDataRef.lastSubStatus;
         this.isFacingRight = this.myDataRef.lastFacing;
         this.gotoAndStop(this.myStatus + this.mySubStatus);
         // 13/12/2026 dyzqy: TODO: Figure out what to do with this...
         // this.mySprite.onEnterFrame = this.amDead;
         this.gotoAndStop(this._totalframes);
         this.cacheAsBitmap = true;
         this.mySprite.gotoAndStop(this.mySprite._totalframes);
         this.killMe();
      }
      this.headSpray = this.myDataRef.headSpray;
      this.bodySpray = this.myDataRef.bodySpray;
      if(this.amPlayer)
      {
      }
      this.myStatus = "run";
      if(this.myDataRef.amZombie || this.myDataRef.amAbom)
      {
         this.mySubWalk = String(SwainMath.randomNumber(1,3));
         this.mySubIdle = String(SwainMath.randomNumber(1,3));
         this.gotoAndStop("run_zombie_" + this.mySubWalk);
      }
      else
      {
         this.gotoAndStop("run");
      }
      MadnessCharacter.adjustSprite(this);
      this._xscale = MadnessCharacter.setPerspectiveScale(this._x,this._y,this.myRoom);
      this._xscale *= this.myDataRef.myScale;
      this._yscale = this._xscale;
      MadnessCharacter.setMyDepth(this,this._yscale);
      if(this.myDataRef.myBoss != "")
      {
         this.bossEvents("start");
      }
      if(this.myRoster == MadnessRoster.playerRoster || this.myDataRef.myBoss != "")
      {
         this.myDataRef.amSurprised = false;
      }
      this.myPulseNumber = SwainMath.randomNumber(1,30);
      // 30/11/2026 dyzqy: Disables mouse checks for the movieclip and its children.
      this.enabled = false;
      // 12/12/2026 dyzqy: Disabled mouse checks for more movieclips I forgot to account for :)
      this.myTacBar.enabled = false;
      this.myMash.enabled = false;
      this.mySprite.enabled = false;
   }
   function pauseTick()
   {
      this.mySprite.stop();
      if(!this._parent.paused)
      {
         // 13/12/2026 dyzqy: Replaced onEnterFrame event with a loop in MadWorld
         // this.onEnterFrame = this.tick;
         this.updateFunction = this.tick;
      }
   }
   var lastTargetFrame:String = undefined;
   var lastOrientation:Boolean;
   var lastOppositeFacing:Boolean;
   var lastVisibility:Boolean;
   function tick()
   {
      if(this._parent.paused)
      {
         // this.onEnterFrame = this.pauseTick;
         // this.updateFunction = this.pauseTick;
         return;
      }
      if(this.myRoom == -1)
      {
         trace("ERROR! Character without room!");
         // trace("ERROR! Character without room!");
         // trace("ERROR! Character without room!");
         // trace("ERROR! Character without room!");
      }
      if(this.amPlayer && this.inputAllowed())
      {
         this.playerControls();
      }
      else if(!MadnessTransition.transitionLock && this.inputAllowed() && !this.myDataRef.standStill)
      {
         MadnessAI.setActions(this);
      }
      if(this._alpha < 100)
      {
         this._alpha += 20;
      }
      this.lifeSpan = this.lifeSpan + 1;
      if(this.freakOutTimer > 0)
      {
         this.freakOutTimer = this.freakOutTimer - 1;
      }
      this.determineGameSpeed();
      if(this.doorLock)
      {
         this.doorLockBoost = 1.3;
         if(this.myDataRef.bossFlee != undefined)
         {
            this.doorLockBoost *= 2;
         }
      }
      else
      {
         this.doorLockBoost = 1;
      }
      if(this.emptyClipTimer > 0 && this.amPlayer)
      {
         this.emptyClipTimer -= 1 + this.myGameSpeed;
      }
      if(this.mouseTimer > -1 && this.mouseTimer <= this.mouseTime2x)
      {
         this.mouseTimer = this.mouseTimer + 1;
      }
      else
      {
         this.mouseTimer = -1;
         if(!this.mouseHold)
         {
            this.mouse2x = false;
         }
      }
      if(this.mouseTimer > 0 || this.mouseTimer == -1)
      {
         this.mouseClick = false;
      }
      this.mouseReleaseTimer = this.mouseReleaseTimer + 1;
      this.bossEvents("tick");
      this.breakdownAutoMove();
      this.breakdownStatusActions();
      this.breakdownAttack();
      if(this.myHealth <= 0)
      {
         this.tacTimer = 0;
         this.myTactics = 0;
      }
      if(this.tacTimer == 0 && this.myStatus == "idle" && MadnessDataFile.havePerk("perkDodge1",this.myDataRef) && !this.targetLock)
      {
         this.myStatus = "tactics";
      }
      if(!this.amDodging && !this.blocking)
      {
         if(this.tacTimer < this.tacRerchargeDelay - Math.floor(10 * this.myTacMod))
         {
            this.tacTimer += 1 + this.myGameSpeed;
            if(this.myHealth > 0 && this.myTactics > 0)
            {
               this.tacDisplayTimer = 20;
            }
         }
         else
         {
            this.myTactics += (1 + this.myGameSpeed) * 0.05 * this.myTacMod;
            if(this.myTactics > this.myTacticsMax)
            {
               this.myTactics = this.myTacticsMax;
            }
         }
      }
      if(this.myTacticsMax > 0)
      {
         // 21/11/2026 dyzqy: You don't really need to check and do expensive operations every single frame, do you?
         if(this.tacDisplayTimer > 0)
         {
            var _loc2_ = 1;
            while(_loc2_ <= 4)
            {
               var dotClip = this.myTacBar["dot" + String(_loc2_)];
               var dotFrame = (this.myTactics > this.myTacticsMax - this.myTacticsMax / 4 * _loc2_) ? 2 : 1;
               if(dotClip._currentframe != dotFrame) dotClip.gotoAndStop(dotFrame);
               _loc2_ = _loc2_ + 1;
            }
         }
      }
      else
      {
         this.myTacBar._visible = false;
      }
      if(this.tacDisplayTimer > 0)
      {
         if(this.myTactics < this.myTacticsMax && this.myHealth > 0 && this.myTactics > 0)
         {
            this.tacDisplayTimer -= 0.5;
         }
         else
         {
            this.tacDisplayTimer -= 1;
         }
      }
      if((this.myHealth <= 0 || this.myTactics == 0) && this.tacDisplayTimer > 10)
      {
         this.tacDisplayTimer = 10;
      }
      // 12/12/2026 dyzqy: No need to keep it visible if the alpha is 0!
      if (this.tacDisplayTimer <= 0)
      {
         this.myTacBar._visible = false;
      }
      else
      {
         this.myTacBar._visible = true;
         if(this.tacDisplayTimer < 10)
         {
            this.myTacBar._alpha = this.tacDisplayTimer * 10;
         }
         else
         {
            this.myTacBar._alpha = 100;
         }
      }
      if(this.slowMoActive)
      {
         this.myDataRef.mySlowMo -= 1;
         if(this.myDataRef.mySlowMo <= 0)
         {
            this.myDataRef.mySlowMo = 0;
            this.slowMoActive = false;
         }
      }
      else if(this.myDataRef.mySlowMo > this.myDataRef.mySlowMoMax)
      {
         this.myDataRef.mySlowMo = this.myDataRef.mySlowMoMax;
      }
      this._x += this.mySpeedRight * this.myDataRef.mySpeedBoost * this.slowmoSpeedMod * this.doorLockBoost * this.heavySpeedMod;
      this._y += this.mySpeedDown * this.myDataRef.mySpeedBoost * this.slowmoSpeedMod * this.doorLockBoost * this.heavySpeedMod;
      this.hittingObstacle = false;
      // 30/11/2026 dyzqy: Improving the performance
      if(this.myStatus != "cover" && !this.targetLock)
      {
         _loc2_ = 0;
         while(_loc2_ < MadnessObstacle.allObstacles.length)
         {
            var obstacle = MadnessObstacle.allObstacles[_loc2_];
            if(!obstacle.myDataRef.noClip)
            {
               if(this._x < obstacle._x + obstacle.myWidth / 2 + this.myWidth / 2 && this._x > obstacle._x - obstacle.myWidth / 2 - this.myWidth / 2 && this._y < obstacle._y + obstacle.myDepth / 2 && this._y > obstacle._y - obstacle.myDepth / 2)
               {
                  this.hittingObstacle = true;
                  if(this._x - this.mySpeedRight * this.slowmoSpeedMod * this.doorLockBoost <= obstacle._x - obstacle.myWidth / 2 - this.myWidth / 2 || this._x - this.mySpeedRight * this.slowmoSpeedMod * this.doorLockBoost >= obstacle._x + obstacle.myWidth / 2 + this.myWidth / 2)
                  {
                     if(this._x - this.mySpeedRight * this.slowmoSpeedMod * this.doorLockBoost < obstacle._x)
                     {
                        this._x = obstacle._x - obstacle.myWidth / 2 - this.myWidth / 2 - 1;
                     }
                     else
                     {
                        this._x = obstacle._x + obstacle.myWidth / 2 + this.myWidth / 2 + 1;
                     }
                  }
                  if(this._y - this.mySpeedDown * this.slowmoSpeedMod * this.doorLockBoost <= obstacle._y - obstacle.myDepth / 2 || this._y - this.mySpeedDown * this.slowmoSpeedMod * this.doorLockBoost >= obstacle._y + obstacle.myDepth / 2)
                  {
                     if(this._y - this.mySpeedDown * this.slowmoSpeedMod * this.doorLockBoost < obstacle._y)
                     {
                        this._y = obstacle._y - obstacle.myDepth / 2 - 1;
                     }
                     else
                     {
                        this._y = obstacle._y + obstacle.myDepth / 2 + 1;
                     }
                  }
                  // 30/11/2026 dyzqy: This can never be reached because there is a check for !this.targetLock
                  // if(this.intendedTarget == this.targetPickup && this.intendedTarget != undefined && this.targetLock)
                  // {
                  //    this.initiatePickup();
                  // }
                  if(this.moveRight || this.moveLeft)
                  {
                     if(this._x == obstacle._x + obstacle.myWidth / 2 + this.myWidth / 2 + 1 || this._x == obstacle._x - obstacle.myWidth / 2 - this.myWidth / 2 - 1)
                     {
                        this._y += 4 * this.slowmoSpeedMod * this.doorLockBoost;
                        this.mySpeedDown += 0.1;
                     }
                  }
                  if(!this.amPlayer)
                  {
                     if(this.moveUp || this.moveDown)
                     {
                        if(this._y == obstacle._y + obstacle.myDepth / 2 + 1 || this._y == obstacle._y - obstacle.myDepth / 2 - 1)
                        {
                           if(this.isFacingRight)
                           {
                              this._x += 4 * this.slowmoSpeedMod * this.doorLockBoost;
                           }
                           else
                           {
                              this._x -= 4 * this.slowmoSpeedMod * this.doorLockBoost;
                           }
                        }
                     }
                  }
                  if(this.pathFind && SwainMath.randomNumber(0,60) == 0)
                  {
                     this.pathFind = false;
                  }
               }
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      // 11/12/2026 dyzqy: Fixed a bug that caused continous search of colliders even if not needed to.
      if(!this.targetLock && !this.targetApproach && this.myStatus != "dodge" && this.myRoster == MadnessRoster.playerRoster && (this.mySpeedRight != 0 || this.mySpeedDown != 0))
      {
         _loc2_ = 0;
         while(_loc2_ < this._parent.noColliders.length)
         {
            var noCollider = this._parent.noColliders[_loc2_];
            if(noCollider != this)
            {
               if(this._x < noCollider._x + noCollider.myWidth / 2 * (this._yscale / 100) + this.myWidth / 2 * (this._yscale / 100) && this._x > noCollider._x - noCollider.myWidth / 2 * (this._yscale / 100) - this.myWidth / 2 * (this._yscale / 100) && this._y < noCollider._y + noCollider.myDepth / 2 * (noCollider._yscale / 100) && this._y > noCollider._y - noCollider.myDepth / 2 * (noCollider._yscale / 100))
               {
                  if(this.mySpeedRight > 0 && this.moveRight && this._x < noCollider._x || this.mySpeedRight < 0 && this.moveLeft && this._x > noCollider._x)
                  {
                     this._x -= this.mySpeedRight * this.slowmoSpeedMod * this.doorLockBoost;
                     if(this.mySpeedDown == 0)
                     {
                        this.mySpeedRight = 0;
                     }
                  }
                  if(this.mySpeedDown > 0 && this.moveDown && this._y < noCollider._y || this.mySpeedDown < 0 && this.moveUp && this._y > noCollider._y)
                  {
                     this._y -= this.mySpeedDown * this.slowmoSpeedMod * this.doorLockBoost;
                     if(this.mySpeedRight == 0)
                     {
                        this.mySpeedDown = 0;
                     }
                  }
               }
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      if(this.myRoom != undefined)
      {
         if(this.myRoom.roomNumber != 0 && this._x < this.myRoom.myDL._x && this._x < this.myRoom.myUL._x)
         {
            this.myRoom = this._parent.myRooms[this.myRoom.roomNumber - 1];
         }
         if(this.myRoom.roomNumber != this._parent.myRooms.length - 1 && this._x > this.myRoom.myDR._x && this._x > this.myRoom.myUR._x)
         {
            this.myRoom = this._parent.myRooms[this.myRoom.roomNumber + 1];
         }
         if(this._y < this.myRoom.myUL._y && this._y < this.myRoom.myUR._y)
         {
            this._y += 5;
            this.mySpeedDown = 0;
         }
         if(this._y > this.myRoom.myDL._y && this._y > this.myRoom.myDR._y)
         {
            this._y -= 5;
            this.mySpeedDown = 0;
         }
         // 22/12/2026 dyzqy: Improved efficiency room bound checks operations.
         if(this.myRoom != undefined && (this.mySpeedRight != 0 || this.mySpeedDown != 0))
         {
            var edgeDx:Number;
            var edgeDy:Number;
            var topBoundY:Number;
            var bottomBoundY:Number;
            var leftBoundX:Number;
            var rightBoundX:Number;

            edgeDx = this.myRoom.myUR._x - this.myRoom.myUL._x;
            if(edgeDx != 0 && this._x > this.myRoom.myUL._x)
            {
               topBoundY = this.myRoom.myUL._y + (this._x - this.myRoom.myUL._x) * (this.myRoom.myUR._y - this.myRoom.myUL._y) / edgeDx;
               if(this._y < topBoundY)
               {
                  this._y = topBoundY;
                  this.mySpeedDown = 0;
                  if(this.intendedTarget == this.targetPickup && this.intendedTarget != undefined && this.targetLock)
                  {
                     this.initiatePickup();
                  }
                  if(this.intendedY != undefined)
                  {
                     this.intendedY = this._y;
                  }
               }
            }

            edgeDx = this.myRoom.myDR._x - this.myRoom.myDL._x;
            if(edgeDx != 0)
            {
               bottomBoundY = this.myRoom.myDL._y + (this._x - this.myRoom.myDL._x) * (this.myRoom.myDR._y - this.myRoom.myDL._y) / edgeDx;
               if(this._y > bottomBoundY)
               {
                  this._y = bottomBoundY;
                  this.mySpeedDown = 0;
                  if(this.intendedTarget == this.targetPickup && this.intendedTarget != undefined && this.targetLock)
                  {
                     this.initiatePickup();
                  }
                  if(this.intendedY != undefined)
                  {
                     this.intendedY = this._y;
                  }
               }
            }

            if(this.myRoom.roomNumber == 0)
            {
               edgeDy = this.myRoom.myUL._y - this.myRoom.myDL._y;
               if(edgeDy != 0)
               {
                  leftBoundX = this.myRoom.myDL._x + (this._y - this.myRoom.myDL._y) * (this.myRoom.myUL._x - this.myRoom.myDL._x) / edgeDy;
                  if(this._x < leftBoundX)
                  {
                     this._x = leftBoundX;
                     this.mySpeedRight = 0;
                     if(this.intendedTarget == this.targetPickup && this.intendedTarget != undefined && this.targetLock)
                     {
                        this.initiatePickup();
                     }
                     if(this.intendedX != undefined)
                     {
                        this.intendedX = this._x;
                     }
                  }
               }
            }
            
            if(this.myRoom.roomNumber == this._parent.myRooms.length - 1)
            {
               edgeDy = this.myRoom.myUR._y - this.myRoom.myDR._y;
               if(edgeDy != 0)
               {
                  rightBoundX = this.myRoom.myDR._x + (this._y - this.myRoom.myDR._y) * (this.myRoom.myUR._x - this.myRoom.myDR._x) / edgeDy;
                  if(this._x > rightBoundX)
                  {
                     this._x = rightBoundX;
                     this.mySpeedRight = 0;
                     if(this.intendedTarget == this.targetPickup && this.intendedTarget != undefined && this.targetLock)
                     {
                        this.initiatePickup();
                     }
                     if(this.intendedX != undefined)
                     {
                        this.intendedX = this._x;
                     }
                  }
               }
            }
         }
         if(this.mySpeedDown == 0 && this.mySpeedRight == 0 && !this.doorLock)
         {
            this.pathFind = false;
            this.ignoreRooms = false;
            if(!this.targetLock)
            {
               this.intendedX = undefined;
               this.intendedY = undefined;
            }
         }
      }
      this.myLastRoom = this.myRoom;
      if(this.mySpeedRight != 0 || this.mySpeedDown != 0)
      {
         this.myRoom = this._parent.determineRoom(this._x,this._y);
      }
      if(this.myRoom == undefined)
      {
         this.myRoom = this.myLastRoom;
      }
      this._xscale = MadnessCharacter.setPerspectiveScale(this._x,this._y,this.myRoom);
      this._xscale *= this.myDataRef.myScale;
      this._yscale = this._xscale;
      if(this.targetLock || this.pathFind)
      {
         if(this.interactType == "execute")
         {
            this.intendedX = this.interactTarget._x;
            this.intendedY = this.interactTarget._y;
            this.intendedRoom = this._parent.determineRoom(this.intendedX,this.intendedY);
         }
         if(this.interactType == "cover" && this.intendedTarget.inUse != undefined)
         {
            this.targetLock = false;
            this.pathFind = false;
         }
         if(this._x < this.intendedX + this.mySpeed * this.doorLockBoost + 1 && this._x > this.intendedX - this.mySpeed * this.doorLockBoost - 1 && this._y < this.intendedY + this.mySpeed * this.stairsAdjustMove * this.doorLockBoost + 1 && this._y > this.intendedY - this.mySpeed * this.stairsAdjustMove * this.doorLockBoost - 1)
         {
            if(this.doorLock)
            {
               if(this.myRoster == MadnessRoster.playerRoster)
               {
                  this._parent.endTimer = 1;
               }
               this.intendedTarget.addCharacter(this.myDataRef,"exit");
               if(this.myRoster.rosterName.substr(0,9) == "npcRoster")
               {
                  this.myRoster.removeCharacter(this.myDataRef);
               }
               this.removeMe();
            }
            else
            {
               if(this.interactType == "pickup")
               {
                  this.initiatePickup();
               }
               if(this.interactType == "execute")
               {
                  this.interactTarget.myStatus = "axed";
                  this.interactTarget.gotoAndStop("axed");
                  this.interactTarget.wounded = 0;
                  this.interactTarget._visible = false;
                  this.myStatus = "execute";
                  this.interactTarget.killMe();
                  if(this.interactTarget.isFacingRight)
                  {
                     this.isFacingRight = false;
                  }
                  else
                  {
                     this.isFacingRight = true;
                  }
                  this.mySpeedRight = 0;
                  this.mySpeedDown = 0;
                  this._x = this.intendedX;
                  this._y = this.intendedY;
               }
               if(this.interactType == "cover")
               {
                  this.targetObstacle = this.findClosestObstacle();
                  this.takeCover(this.targetObstacle);
               }
               if(this.interactType == "bodyshield")
               {
               }
               if(this.interactType == "activator")
               {
                  this.mySpeedRight = 0;
                  this.mySpeedDown = 0;
                  this.myStatus = "use";
                  this.isFacingRight = true;
               }
               this.interactType = "";
            }
            if(this.targetLock)
            {
               this._x = this.intendedX;
               this._y = this.intendedY;
               this.mySpeedDown = 0;
               this.mySpeedRight = 0;
            }
            this.targetLock = false;
            this.pathFind = false;
            this.bossEvents("go_to");
         }
      }
      if(this.myDataRef.amZombie)
      {
         if(PulseTimer.getActive(this.myPulseNumber,1) && this.myMission == "engage")
         {
            var _loc3_ = 1;
            _loc2_ = 0;
            while(_loc2_ < this.myRoster.myActiveMembers.length)
            {
               if(this.myRoster.myActiveMembers[_loc2_] != this.myDataRef && this.myRoster.myActiveMembers[_loc2_].mySprite.myMission == "engage")
               {
                  if(this.myRoster.myActiveMembers[_loc2_].mySpeedBoost > _loc3_)
                  {
                     this.myDataRef.mySpeedBoost = this.myRoster.myActiveMembers[_loc2_].mySpeedBoost;
                  }
                  _loc3_ += 0.2;
               }
               _loc2_ = _loc2_ + 1;
            }
            if(_loc3_ > 3)
            {
               _loc3_ = 2.5;
            }
            if(this.myDataRef.mySpeedBoost < _loc3_)
            {
               this.myDataRef.mySpeedBoost = _loc3_;
            }
            if(this.enemyInFront(this.myAttackTarget))
            {
               if(this.myDataRef.autoDash && this.myStatus == "run" || this.myDataRef.mySpeedBoost > 1.4 && this.myStatus == "run" && (this.myAttackTarget._x < this._x - 100 || this.myAttackTarget._x > this._x + 100))
               {
                  this.myStatus = "dash";
               }
            }
         }
      }
      if(this.myDataRef.amAbom)
      {
         if(this.myStatus == "run" && this.myMission == "engage")
         {
            if(this.enemyInFront(this.myAttackTarget))
            {
               if(this._x < this.myAttackTarget._x - 100 * this.myDataRef.myScale || this._x > this.myAttackTarget._x + 100 * this.myDataRef.myScale)
               {
                  this.myStatus = "dash";
               }
            }
         }
      }
      if(this.myStatus != "grapple" && this.myStatus != "knockback" && this.mySubStatus.substr(0,8) != "_wounded" && this.myStatus !== "backtrack" && this.myStatus != "cover" && this.myStatus.substr(0,5) != "dying" && this.myStatus.substr(0,4) != "dead" && this.myStatus.substr(0,5) != "dodge" && this.myStatus.substr(0,5) != "melee" && this.myStatus.substr(0,7) != "unarmed" && this.myStatus.substr(0,4) != "stun" && this.wounded == 0 && this.myStatus != "magic")
      {
         if(this.mySpeedRight < 0)
         {
            this.isFacingRight = false;
         }
         else if(this.mySpeedRight > 0)
         {
            this.isFacingRight = true;
         }
      }
      if(!this.isFacingRight)
      {
         this._xscale *= -1;
         this.myTacBar._xscale = -100;
      }
      else
      {
         this.myTacBar._xscale = 100;
      }
      if(!this.myDataRef.amSlow)
      {
         if(this._xscale < 0 && !this.facingOpposite || this._xscale > 0 && this.facingOpposite)
         {
            this._rotation = this.recoilTimer / 2;
         }
         else
         {
            this._rotation = (- this.recoilTimer) / 2;
         }
      }

      // 21/11/2026 dyzqy: No overlapping gotoAndStops, instead, save final value and make it *the* one!
      this.facingOpposite = false;
      var targetFrame = undefined;

      if(!this.myDataRef.amZombie && !this.myDataRef.amAbom)
      {
         if(this.myStatus == "cover" || this.myStatus == "block" || this.myStatus == "run" || this.myStatus == "idle" || this.myStatus == "tactics")
         {
            if(this.mySubStatus.substr(0,8) != "_wounded")
            {
               if(this.returnInvertValid())
               {
                  this.facingOpposite = true;
                  targetFrame = this.myStatus + "_turn";
               }
               else
               {
                  targetFrame = this.myStatus;
               }
            }
         }
         else if(this.myStatus == "dash")
         {
            if(this.mySpeedRight > 0 && this.mySpeedRight > this.mySpeed || this.mySpeedRight < 0 && this.mySpeedRight < - this.mySpeed)
            {
               if(this.returnInvertValid())
               {
                  this.facingOpposite = true;
                  targetFrame = "dash_turn";
               }
               else
               {
                  targetFrame = "dash";
               }
            }
            else if(this.returnInvertValid())
            {
               this.facingOpposite = true;
               targetFrame = "run_turn";
            }
            else
            {
               targetFrame = "run";
            }
         }
      }
      else
      {
         if(this.myStatus == "idle")
         {
            if(this.myDataRef.myWeapons[this.myWeapon] == undefined)
            {
               targetFrame = this.myStatus + "_zombie_" + this.mySubIdle;
            }
            else if(this.myDataRef.myWeapons[this.myWeapon].melee)
            {
               targetFrame = this.myStatus + "_zombie_melee1";
            }
            else
            {
               targetFrame = this.myStatus + "_zombie_gun1";
            }
         }
         else if(this.myStatus == "run")
         {
            if(this.myDataRef.myWeapons[this.myWeapon] == undefined)
            {
               targetFrame = this.myStatus + "_zombie_" + this.mySubWalk;
            }
            else if(this.myDataRef.myWeapons[this.myWeapon].melee)
            {
               targetFrame = this.myStatus + "_zombie_melee1";
            }
            else
            {
               targetFrame = this.myStatus + "_zombie_gun1";
            }
         }
         else if(this.myStatus == "dash")
         {
            targetFrame = this.myStatus + "_zombie_1";
         }
      }

      if(this.myStatus == "dead")
      {
         targetFrame = "dead" + this.mySubStatus;
      }
      else if(this.myStatus.substr(0,7) == "wounded")
      {
         if(this.wounded == 1)
         {
            targetFrame = "wounded_fall";
         }
         else if(this.wounded == 2)
         {
            if(this.mySpeedRight != 0)
            {
               targetFrame = "wounded_move";
            }
            else
            {
               targetFrame = "wounded_idle";
            }
         }
      }
      else if(this.myStatus.substr(0,5) == "melee" || this.myStatus.substr(0,7) == "unarmed" || this.myStatus.substr(0,7) == "execute" || this.myStatus.substr(0,4) == "axed" || this.myStatus.substr(0,4) == "stun" || this.myStatus == "recover")
      {
         targetFrame = this.myStatus;
      }
      else if(this.myStatus == "startup")
      {
         targetFrame = this.mySubStatus;
      }
      else if(this.myStatus == "surrender" || this.myStatus == "dodge" || this.myStatus == "incap" || this.myStatus == "knockback" || this.myStatus == "restrained" || this.myStatus == "grapple")
      {
         targetFrame = this.myStatus + this.mySubStatus;
      }
      else if(this.myStatus == "use")
      {
         targetFrame = this.targetActivator.myAnimation;
      }
      else if(this.myStatus == "swap" || this.myStatus == "backtrack" || this.myStatus == "pickup")
      {
         targetFrame = this.myStatus;
      }
      else if(this.myStatus == "magic")
      {
         targetFrame = "magic" + this.mySubStatus;
      }

      if((this.myStatus == "run" || this.myStatus == "idle" || this.myStatus == "backtrack") && this.mySubStatus.substr(0,8) == "_wounded")
      {
         this.facingOpposite = false;
         targetFrame = this.myStatus + this.mySubStatus;
      }

      if((this.myStatus == "use" || this.myStatus == "recover" || this.myStatus == "tactics" || this.myStatus.substr(0,7) == "execute" || this.myStatus.substr(0,5) == "melee" || this.myStatus.substr(0,7) == "unarmed" || this.myStatus.substr(0,7) == "deflect" || this.myStatus.substr(0,4) == "stun" || this.myStatus == "swap" || this.myStatus == "pickup" || this.myStatus == "magic" || this.myStatus == "knockback" || this.myStatus == "startup") && this.mySprite._currentframe >= this.mySprite._totalframes - 1)
      {
         if(this.myStatus.substr(0,7) == "execute")
         {
            this.clearLockedAction("execute");
         }
         this.myStatus = "idle";
         targetFrame = "idle";
      }

      // 08/12/2026 dyzqy: Offscreen culling implemented.
      MadWorld.updateVisibility(this);

      if(targetFrame != undefined && targetFrame != this.lastTargetFrame)
      {
         this.lastTargetFrame = targetFrame;
         this.gotoAndStop(targetFrame);
         // 04/11/2026 dyzqy: Only when changing the frame do we need to set the frames of all other things
         MadnessCharacter.adjustSprite(this);
      }
      else
      {
         // 05/12/2026 dyzqy: separated handling of sprites that need to be ran every single frame, occasionally, and only when needed
         MadnessCharacter.adjustSpriteUpdate(this);
      }

      this.aimFlashTimer = this.aimFlashTimer + 1;
      if(this.aimFlashTimer <= 5)
      {
         var _loc5_ = this.aimFlashTimer;
         if(_loc5_ <= -10)
         {
            _loc5_ += 15;
         }
         else if(_loc5_ <= -5)
         {
            _loc5_ += 10;
         }
         else if(_loc5_ <= 0)
         {
            _loc5_ += 5;
         }
         this.myColorTransform = {rb:290 - _loc5_ * 40,gb:0,bb:0};
         this.myColor.setTransform(this.myColorTransform);
      }
      if(this.aimFlashTimer < 6 && this.myStatus != "idle" && this.myStatus != "run" && this.myStatus != "backtrack" && this.myStatus != "tactics" && this.myStatus != "dash" && this.myStatus != "restrained" && this.myStatus != "grapple" && this.myStatus != "knockback")
      {
         this.aimFlashTimer = 6;
      }
      if(this.aimFlashTimer == 6)
      {
         this.myColorTransform = {rb:0,gb:0,bb:0};
         this.myColor.setTransform(this.myColorTransform);
      }
      if(this.magicFlashTimer > 0)
      {
         this.magicFlashTimer = this.magicFlashTimer - 1;
         this.myColorTransform = {rb:- this.magicFlashTimer * 10,gb:- this.magicFlashTimer * 10,bb:- this.magicFlashTimer * 10};
         this.myColor.setTransform(this.myColorTransform);
      }
      if(this.resurrectFlashTimer > 0)
      {
         this.resurrectFlashTimer = this.resurrectFlashTimer - 1;
         this.myColorTransform = {rb:this.resurrectFlashTimer * this.resurrectFlashColor[0],gb:this.resurrectFlashTimer * this.resurrectFlashColor[1],bb:this.resurrectFlashTimer * this.resurrectFlashColor[2]};
         this.myColor.setTransform(this.myColorTransform);
         if(this.resurrectFlashTimer > 15 && SwainMath.randomNumber(0,1) == 0 && this.myDataRef.headGearResurrect)
         {
            var _loc4_ = 0;
            while(_loc4_ == 0)
            {
               _loc4_ = SwainMath.randomNumber(-1,1);
            }
            // 12/12/2026 dyzqy: Replace Object with a static var!
            MadnessCharacter.point.x = this.mySprite.myHead._x;
            MadnessCharacter.point.y = this.mySprite.myHead._y + 26;
            this.mySprite.localToGlobal(MadnessCharacter.point);
            this._parent.globalToLocal(MadnessCharacter.point);
            this._parent.createParticle("spark" + SwainMath.randomNumber(1,2),"sparks",MadnessCharacter.point.x,MadnessCharacter.point.y,SwainMath.randomNumber(10,50) / 10 * _loc4_,SwainMath.randomNumber(-240,-150) / 10,SwainMath.randomNumber(-180,180),SwainMath.randomNumber(-900,900) / 10,0.9,this._y + SwainMath.randomNumber(-5,5),100,100,false,90);
         }
      }
      if(this.rofTimer == 1 && !this.myDataRef.myWeapons[this.myWeapon].melee && !this.whipRange)
      {
         _loc2_ = 0;
         while(_loc2_ < this.myBlasts.length)
         {
            this._parent.makeBullet(this,this.myBlasts[_loc2_].myRot,this.myBlasts[_loc2_].myLength,this.myBlasts[_loc2_].myX,this.myBlasts[_loc2_].myY,null,null,this.myDataRef.myWeapons[this.myWeapon].myTracer);
            _loc2_ = _loc2_ + 1;
         }
      }
      if(this.amPlayer && !this.thrownHook && this.myDataRef.myWeapons[this.myWeapon] == undefined && (this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack") && PulseTimer.getActive(this.myPulseNumber,10) && !this.targetLock)
      {
         this.targetPickup = this.findClosestPickup(true);
      }
      else if(this.amPlayer && this.myStatus != "idle" && this.myStatus != "run" && this.myStatus != "backtrack" && this.myStatus != "pickup" && this.myStatus != "dash")
      {
         this.targetPickup = undefined;
      }
      // 09/12/2026 dyzqy: if the character was previously invisible, we need to update their depth(Z coordinate)
      if(this.mySpeedDown != 0 || (this._visible && !this.lastVisibility))
      {
         MadnessCharacter.setMyDepth(this,this._yscale);
      }
      this.lastVisibility = this._visible;
      if(this.myDataRef.amInvincible)
      {
         this.myHealth = this.myDataRef.myHealthMax;
      }
      this.applyDeath();
      if(this.myStatus == "dead")
      {
         if(this.mySprite._currentframe == this.mySprite._totalframes)
         {
            // 11/12/2026 dyzqy: Deleting instead of making it null is the actual right approach.
            delete this.mySprite.onEnterFrame;
            this.killMe();
            if(this.amPlayer)
            {
               this._parent.playerDies();
               if(!MadnessLevel.levelFailed && MadnessGameSelect.gameMode == "story")
               {
                  trace(" **** DEAD **** " + this.mySprite._currentframe + " is my character\'s sprite frame");
                  this.invincibleTimer = 60;
                  this.headDamage = 0;
                  this.bodyDamage = 0;
                  if(this.headSpray > 3)
                  {
                     this.headSpray = 3;
                  }
                  if(this.bodySpray > 3)
                  {
                     this.bodySpray = 3;
                  }
                  this.myHealth = this.myHealthMax;
                  this.amBleeding = false;
                  this.myStatus = "recover";
                  this.gotoAndStop(this.myStatus);
                  this.deadMan = false;
                  this.myWidth = this.myDataRef.myWidth;
                  this.noDamage = false;
               }
            }
            else
            {
               if(this.myDataRef.noPaint)
               {
                  this.mySprite.stop();
                  this.myDataRef.lastStatus = this.myStatus;
                  this.myDataRef.lastSubStatus = this.mySubStatus;
                  this.myDataRef.lastFacing = this.isFacingRight;
                  this.cacheAsBitmap = true;
                  // 12/12/2026 dyzqy: Deleting the event after the character died :p
                  // delete this.onEnterFrame;
                  // 13/12/2026 dyzqy: Replaced onEnterFrame event with a loop in MadWorld
                  this.updateFunction = null;
                  return true;
               }
               this.paintMe();
            }
         }
      }
      this.myDataRef.myHealth = this.myHealth;
      this.myDataRef.myTactics = this.myTactics;
      this.myDataRef.loggedX = this._x;
      this.myDataRef.loggedY = this._y;
      if((this.headDamage >= 3 && this.myHealth <= 0 || this.amBleeding) && this.mySubStatus != "_magic1")
      {
         // 12/12/2026 dyzqy: Replace Object with a static var!
         MadnessCharacter.point.x = this.mySprite.myHead._x;
         MadnessCharacter.point.y = this.mySprite.myHead._y + 26;
         this.mySprite.localToGlobal(MadnessCharacter.point);
         this._parent.globalToLocal(MadnessCharacter.point);
         this.makeSparks(MadnessCharacter.point.x,MadnessCharacter.point.y,this._y,"drops_" + this.myDataRef.myBlood);
      }
      this.totalFrameDamage = 0;
      // this.myStatusTEXT.text = this.myStatus;
      // this.myMissionTEXT.text = this.myMission;
      // this.targetLockTEXT.text = this.targetLock;
      // this.pathFindTEXT.text = this.pathFind;
      // this.nameTEXT.text = this._name;
   }
   function breakdownAutoMove()
   {
      if(this.amPlayer && !MadnessLevel.levelVictory && !this.targetLock && this.toggleGuard && !this.thrownHook && !this.blocking && (this.myStatus == "run" || this.myStatus == "idle" || this.myStatus == "dash" || this.myStatus == "backtrack"))
      {
         var _loc5_ = false;
         if(!_loc5_ && !this.amPressingMove())
         {
            var _loc4_ = 0;
            while(_loc4_ < MadnessActivator.allActivators.length)
            {
               this.targetActivator = MadnessActivator.allActivators[_loc4_];
               if(!this.targetActivator.activated)
               {
                  if(this._x < this.targetActivator._x + 80 && this._x > this.targetActivator._x - 80 && this._y < this.targetActivator._y + 50 && this._y > this.targetActivator._y - 50)
                  {
                     this.attractToMC(this.targetActivator,"activator");
                     _root.myGameSpeed = 1;
                     this.slowMoActive = false;
                     this.toggleGuard = false;
                     _loc5_ = true;
                     break;
                  }
               }
               _loc4_ = _loc4_ + 1;
            }
         }
         if(!_loc5_ && !MadnessActivator.bombActive)
         {
            _loc4_ = 0;
            while(_loc4_ < MadnessDoors.allDoors.length)
            {
               this.targetDoor = MadnessDoors.allDoors[_loc4_];
               if(!this.targetDoor.amLocked)
               {
                  if((this.targetDoor.myDataRef.myConnection != undefined || this.targetDoor.myDataRef.myObjective != undefined) && this.lifeSpan > 12 && this.targetDoor.mySprites.length == 0 && !this._parent.roomLock)
                  {
                     if(this._x < this.targetDoor._x + 90 && this._x > this.targetDoor._x - 90 && this._y < this.targetDoor._y + 50 && this._y > this.targetDoor._y - 50)
                     {
                        this._parent.exitDoor = this.targetDoor;
                        _root.myGameSpeed = 1;
                        this.slowMoActive = false;
                        this._parent.playerAim._visible = false;
                        this.toggleGuard = false;
                        var _loc3_ = 0;
                        while(_loc3_ < this.myRoster.myActiveMembers.length)
                        {
                           if(this.myRoster.myActiveMembers[_loc3_].mySprite != undefined)
                           {
                              this.myRoster.myActiveMembers[_loc3_].mySprite.attractToDoor(this.targetDoor);
                           }
                           _loc3_ = _loc3_ + 1;
                        }
                        _loc5_ = true;
                        break;
                     }
                  }
               }
               _loc4_ = _loc4_ + 1;
            }
         }
      }
      if(this.targetLock || this.pathFind)
      {
         this.targetApproach = false;
         if(this.ignoreRooms || this.myRoom == this.intendedRoom || this._x > this.intendedX - 80 && this._x < this.intendedX + 80 && (this._y > this.intendedY - 80 && this._y < this.intendedY + 80))
         {
            this.autoX = this.intendedX;
            this.autoY = this.intendedY;
         }
         else if(this.intendedRoom.roomNumber > this.myRoom.roomNumber)
         {
            this.autoX = (this.myRoom.myUR._x + this.myRoom.myDR._x) / 2 + 20;
            this.autoY = (this.myRoom.myUR._y + this.myRoom.myDR._y) / 2;
         }
         else
         {
            this.autoX = (this.myRoom.myUL._x + this.myRoom.myDL._x) / 2 - 20;
            this.autoY = (this.myRoom.myUL._y + this.myRoom.myDL._y) / 2;
         }
         this.moveUp = false;
         this.moveDown = false;
         this.moveRight = false;
         this.moveLeft = false;
         if(this._x < this.autoX - this.mySpeed * this.doorLockBoost)
         {
            this.moveRight = true;
         }
         else if(this._x > this.autoX + this.mySpeed * this.doorLockBoost)
         {
            this.moveLeft = true;
         }
         if(this._y < this.autoY - this.mySpeed * this.stairsAdjustMove * this.doorLockBoost)
         {
            this.moveDown = true;
         }
         else if(this._y > this.autoY + this.mySpeed * this.stairsAdjustMove * this.doorLockBoost)
         {
            this.moveUp = true;
         }
         if(!this.moveRight && !this.moveLeft && !this.moveUp && !this.moveDown && !this.doorLock)
         {
            this.pathFind = false;
         }
      }
      else if(this.targetApproach)
      {
         if(this.intendedX - this._x > 5 || this.intendedX - this._x < -5)
         {
            this.mySpeedRight = (this.intendedX - this._x) / 6;
         }
         if(this.intendedY - this._y > 5 || this.intendedY - this._y < -5)
         {
            this.mySpeedDown = (this.intendedY - this._y) / 6;
         }
         if(this.intendedX - this._x < 5 && this.intendedX - this._x > -5 && this.intendedY - this._y < 5 && this.intendedY - this._y > -5)
         {
            this.targetApproach = false;
         }
      }
      if(this.myStatus.substr(0,5) != "melee" && this.myStatus.substr(0,7) != "unarmed" && this.myStatus != "cover")
      {
         this.targetApproach = false;
      }
   }
   function breakdownStatusActions()
   {
      if(this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack")
      {
         if((this.amPlayer || this.myMission == "engage" || this.myDataRef.myStartup == "startup_bottle") && this.myDataRef.myStartup != undefined && !MadnessTransition.transitionLock)
         {
            this.myStatus = "startup";
            this.mySubStatus = this.myDataRef.myStartup;
            this.myDataRef.myStartup = undefined;
            if(!this.amPlayer && this.myAttackTarget != undefined)
            {
               if(!this.myAttackTarget._x > this._x)
               {
                  this.isFacingRight = true;
               }
               else
               {
                  this.isFacingRight = false;
               }
            }
         }
      }
      if(this.toggleSlowmo && this.myDataRef.myMagic == undefined && this.myHealth > 0 && this.myDataRef.mySlowMo > 0 && (this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack" || this.myStatus == "block" || this.myStatus == "dash" || this.myStatus.substr(0,5) == "melee" || this.myStatus.substr(0,7) == "unarmed") || this.toggleSlowmo && _root.myGameSpeed == 0)
      {
         if(this.slowmoTimer == 0)
         {
            this.slowmoTimer = 1;
            if(this.slowMoActive)
            {
               this.slowMoActive = false;
            }
            else
            {
               this.slowMoActive = true;
            }
         }
      }
      else
      {
         this.slowmoTimer = 0;
      }
      if(this.myDataRef == MadnessRoster.playerRoster.teamLeader && (this.myStatus.substr(0,4) == "stun" || this.myStatus == "dead" || this.myStatus == "knockback"))
      {
         this.slowMoActive = false;
      }
      if(this.myDataRef == MadnessRoster.playerRoster.teamLeader)
      {
         if(this.slowMoActive)
         {
            _root.myGameSpeed = 0;
         }
         else
         {
            _root.myGameSpeed = 1;
         }
      }
      if(this.myStatus == "recover")
      {
         this.mySpeedDown = 0;
         this.mySpeedRight = 0;
      }
      else
      {
         this.invincibleTimer -= 1 + this.myGameSpeed;
      }
      if(this.myStatus == "surrender")
      {
         if(this.myAttackTarget != undefined)
         {
            if(this.myAttackTarget._x > this._x)
            {
               this.isFacingRight = true;
            }
            else
            {
               this.isFacingRight = false;
            }
         }
      }
      if((this.myStatus == "block" || this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack" || this.myStatus == "dash") && this.rofTimer > 10)
      {
         if(this.togglePickup && !this.thrownHook && this.pickupTimer == 0)
         {
            if(this.myDataRef.myWeapons[this.myWeapon] == undefined)
            {
               if(this.targetPickup != undefined)
               {
                  this.targetPickup = this.findClosestPickup(true);
                  if(this.targetPickup != undefined)
                  {
                     this.attractToMC(this.targetPickup,"pickup");
                  }
               }
            }
            else if(this.myDataRef.myWeapons[this.myWeapon].amHeavy)
            {
               this.dropGun();
               this.myStatus = "stun1";
               this.gotoAndStop(this.myStatus);
            }
            else
            {
               this.myStatus = "melee_throw1";
               this.rofTimer = 1;
               this.rofLastFrame = 1;
               if(this.myAimX < this._x)
               {
                  this.isFacingRight = false;
               }
               else
               {
                  this.isFacingRight = true;
               }
            }
         }
         else if(this.toggleGuard)
         {
            if(this.myDataRef.myWeapons[this.myWeapon].melee)
            {
               if(!this.blocking)
               {
                  // 06/12/2026 dyzqy: Fixes the one frame of "not blocking" which makes the melee weapon sprite flash
                  if(this.moveRight || this.moveLeft || this.moveUp || this.moveDown)
                  {
                     this.actionTimer = 99;
                  }
                  else
                  {
                     this.actionTimer = 1;
                  }
               }
               else
               {
                  this.actionTimer += 1 + this.myGameSpeed;
                  this.myStatus = "block";
               }
               this.blocking = true;
            }
            else
            {
               if(this.myDataRef.myWeapons[this.myWeapon] == undefined)
               {
                  this.targetObstacle = undefined;
               }
               else
               {
                  this.targetObstacle = this.findClosestObstacle();
               }
               if(this.targetObstacle != undefined && this.amPlayer)
               {
                  this.takeCover(this.targetObstacle);
                  if(this.amPlayer)
                  {
                     KeyManager.lockKeys();
                  }
               }
               else
               {
                  this.myTactics -= 6;
                  this.tacTimer = 0;
                  if(this.myTactics < 0)
                  {
                     this.myTactics = 0;
                  }
                  this.myStatus = "dodge";
                  this.actionTimer = 0;
                  this.actionSlowdown = false;
                  this.mySubStatus = "_leap";
                  if(this.myAimX < this._x && this.isFacingRight || this.myAimX > this._x && !this.isFacingRight)
                  {
                     this.mySubStatus += "Back";
                  }
                  else
                  {
                     this.mySubStatus += "Front";
                  }
                  this.intendedX = this.myAimX;
                  this.intendedY = this.myAimY;
                  if(this.amPlayer)
                  {
                     this.intendedRot = SwainMath.calculate_rotation(this._x,this._y,this.intendedX,this.intendedY);
                  }
                  else
                  {
                     this.intendedRot = SwainMath.randomNumber(-180,180);
                  }
                  this.amDodging = true;
               }
            }
         }
         else
         {
            this.blocking = false;
            if(this.myStatus == "block")
            {
               this.myStatus = "idle";
            }
            if(this.toggleAction && !this.thrownHook && (this.myWeapon == 1 || MadnessDataFile.havePerk("perkSidearm1",this.myDataRef) || this.myDataRef.myWeapons[1] != undefined) && (this.myDataRef.myWeapons[0] != undefined || this.myDataRef.myWeapons[1] != undefined))
            {
               this.myStatus = "swap";
               this.actionTimer = 0;
               if(this.amPlayer)
               {
                  if(this.myDataRef.myWeapons[1 - this.myWeapon].melee)
                  {
                     this.playSound("swapmelee");
                  }
                  else if(this.myDataRef.myWeapons[1 - this.myWeapon] != undefined)
                  {
                     this.playSound("swapgun");
                  }
               }
            }
         }
         if(this.togglePickup)
         {
            this.pickupTimer = this.pickupTimer + 1;
         }
         else
         {
            this.pickupTimer = 0;
         }
      }
      else
      {
         this.blocking = false;
         if(this.myStatus == "block")
         {
            this.myStatus = "idle";
         }
      }
      if(this.myStatus == "cover")
      {
         if(this.targetObstacle._x > this._x)
         {
            this.isFacingRight = true;
         }
         else
         {
            this.isFacingRight = false;
         }
         if(this.amPlayer && (this.moveUp || this.moveDown || this.moveRight || this.moveLeft) || this.toggleGuard)
         {
            if(this.toggleGuard && this.amPlayer)
            {
               KeyManager.lockKeys();
            }
            this.myStatus = "idle";
            this.targetObstacle.inUse = undefined;
            this.targetObstacle = undefined;
         }
      }
      else
      {
         this.targetObstacle = undefined;
      }
      if(this.myStatus == "dodge")
      {
         if(this.actionTimer == 0 && this.mySprite._currentframe < this.mySprite._totalframes)
         {
            this.mySpeedRight = SwainMath.get_position(this._x,this._y,this.intendedRot,this.mySpeed * 1.2,"x") - this._x;
            if(this.mySpeedRight > 0 && this.mySpeedRight < 6)
            {
               this.mySpeedRight = 5.5;
            }
            if(this.mySpeedRight < 0 && this.mySpeedRight > -6)
            {
               this.mySpeedRight = -5.5;
            }
            this.mySpeedDown = SwainMath.get_position(this._x,this._y,this.intendedRot,this.mySpeed * 1.2 * 0.5,"y") - this._y;
         }
         else
         {
            if(this.mySubStatus.substr(0,5) == "_leap")
            {
               if(this.myDataRef.myDodge != undefined)
               {
                  this.mySubStatus = "_" + this.myDataRef.myDodge;
               }
               else if(this.myDataRef.myWeapons[this.myWeapon].amHeavy)
               {
                  this.mySubStatus = "_clumsy";
               }
               else if(MadnessDataFile.havePerk("perkDodge3",this.myDataRef))
               {
                  this.mySubStatus = "_flip";
               }
               else if(MadnessDataFile.havePerk("perkDodge2",this.myDataRef))
               {
                  this.mySubStatus = "_max";
               }
               else
               {
                  this.mySubStatus = "_clumsy";
               }
               if(this.mySpeedRight < 0 && this.isFacingRight || this.mySpeedRight > 0 && !this.isFacingRight)
               {
                  this.mySubStatus += "Back";
               }
               else
               {
                  this.mySubStatus += "Front";
               }
            }
            this.actionTimer = 1;
            if(this.actionSlowdown)
            {
               this.mySpeedDown *= 0.89;
               if(this.mySpeedDown < 1 && this.mySpeedDown > -1)
               {
                  this.mySpeedDown = 0;
               }
               this.mySpeedRight *= 0.89;
               if(this.mySpeedRight < 1 && this.mySpeedRight > -1)
               {
                  this.mySpeedRight = 0;
               }
            }
            if(this.actionSlowdown && this.mySprite._currentframe == this.mySprite._totalframes)
            {
               this.myStatus = "idle";
               this.mySubStatus = "";
            }
         }
      }
      else
      {
         this.amDodging = false;
      }
      if(this.myStatus == "swap" || this.myStatus == "surrender" || this.myStatus == "startup" || this.myStatus == "pickup" || this.myStatus == "magic")
      {
         if(this.mySpeedDown > 0)
         {
            this.mySpeedDown -= this.myAccel * this.slowmoSpeedMod;
            if(this.mySpeedDown < 0)
            {
               this.mySpeedDown = 0;
            }
         }
         if(this.mySpeedDown < 0)
         {
            this.mySpeedDown += this.myAccel * this.slowmoSpeedMod;
            if(this.mySpeedDown > 0)
            {
               this.mySpeedDown = 0;
            }
         }
         if(this.mySpeedRight > 0)
         {
            this.mySpeedRight -= this.myAccel * this.slowmoSpeedMod;
            if(this.mySpeedRight < 0)
            {
               this.mySpeedRight = 0;
            }
         }
         if(this.mySpeedRight < 0)
         {
            this.mySpeedRight += this.myAccel * this.slowmoSpeedMod;
            if(this.mySpeedRight > 0)
            {
               this.mySpeedRight = 0;
            }
         }
      }
      if(this.myStatus == "action")
      {
         this.actionTimer += 1 + this.myGameSpeed;
         this.mySpeedDown = 0;
         this.mySpeedRight = 0;
         if(this.mySprite._currentframe == this.mySprite._totalframes || this.actionTimer > 10 && (this.moveRight || this.moveDown))
         {
            this.myStatus = "idle";
         }
      }
      if(this.myStatus.substr(0,7) == "wounded" && this.wounded == 2)
      {
         this.mySpeedRight = 0;
         this.mySpeedDown = 0;
         if(this.moveRight)
         {
            this.mySpeedRight = 1;
         }
         if(this.moveLeft)
         {
            this.mySpeedRight = -1;
         }
         if(this.moveDown)
         {
            this.mySpeedDown = 0.3;
         }
         if(this.moveUp)
         {
            this.mySpeedDown = -0.3;
         }
      }
      if(this.myStatus.substr(0,4) == "axed")
      {
         this.mySpeedRight = 0;
         this.mySpeedDown = 0;
      }
      if(this.myStatus == "dead")
      {
         if(this.mySubStatus.substr(0,7) == "_stairs")
         {
            if(this.myRoom.amStairs)
            {
               if(this.mySpeedDown < 0)
               {
                  this.mySpeedDown = 0;
               }
               if(this.myRoom.downAngle < 90)
               {
                  if(this.mySpeedRight > 0)
                  {
                     this.mySpeedRight = 0;
                  }
                  if(this.mySpeedRight > -7)
                  {
                     this.mySpeedRight -= 0.5 * this.slowmoSpeedMod;
                  }
                  if(this.mySpeedDown < 7)
                  {
                     this.mySpeedDown += 0.5 * this.slowmoSpeedMod;
                  }
               }
               else
               {
                  if(this.mySpeedRight < 0)
                  {
                     this.mySpeedRight = 0;
                  }
                  if(this.mySpeedRight < 7)
                  {
                     this.mySpeedRight += 0.5 * this.slowmoSpeedMod;
                  }
                  if(this.mySpeedDown < 7)
                  {
                     this.mySpeedDown += 0.5 * this.slowmoSpeedMod;
                  }
               }
               this.lastStairsAngle = this.myRoom.downAngle;
            }
            else
            {
               this.mySpeedDown = 0;
               if(this.isFacingRight && this.lastStairsAngle < 90 || !this.isFacingRight && this.lastStairsAngle >= 90)
               {
                  this.mySubStatus = "_landed3";
               }
               else
               {
                  this.mySubStatus = "_landed" + SwainMath.randomNumber(1,2);
               }
               this.applyDeath();
            }
         }
         else
         {
            if(this.mySubStatus.substr(0,8) == "_stagger")
            {
               this.actionSlowdown = true;
            }
            if(this.mySpeedDown > 0)
            {
               this.mySpeedDown -= 0.65 * this.slowmoSpeedMod;
               if(this.mySpeedDown < 0)
               {
                  this.mySpeedDown = 0;
               }
            }
            if(this.mySpeedDown < 0)
            {
               this.mySpeedDown += 0.65 * this.slowmoSpeedMod;
               if(this.mySpeedDown > 0)
               {
                  this.mySpeedDown = 0;
               }
            }
            if(this.actionSlowdown)
            {
               if(this.mySpeedRight > 0)
               {
                  this.mySpeedRight -= 0.65 * this.slowmoSpeedMod;
                  if(this.mySpeedRight < 0)
                  {
                     this.mySpeedRight = 0;
                  }
               }
               if(this.mySpeedRight < 0)
               {
                  this.mySpeedRight += 0.65 * this.slowmoSpeedMod;
                  if(this.mySpeedRight > 0)
                  {
                     this.mySpeedRight = 0;
                  }
               }
            }
         }
      }
      if(this.myStatus == "incap")
      {
      }
      if(this.myStatus.substr(0,7) == "execute")
      {
         this.mySpeedRight = 0;
         this.mySpeedDown = 0;
      }
      if(this.myStatus == "knockback")
      {
         if(this.actionSlowdown)
         {
            this.mySpeedRight *= 0.92;
            if(this.mySpeedRight < 1 && this.mySpeedRight > -1)
            {
               this.mySpeedRight = 0;
            }
         }
         this.mySpeedDown = 0;
      }
      if(this.myStatus.substr(0,5) == "melee" || this.myStatus.substr(0,4) == "stun" || this.myStatus == "block" || this.myStatus.substr(0,7) == "unarmed" || this.myStatus == "cover")
      {
         if(this.mySpeedDown > 0)
         {
            this.mySpeedDown -= this.myAccel * this.slowmoSpeedMod / 4;
            if(this.mySpeedDown < 0)
            {
               this.mySpeedDown = 0;
            }
         }
         if(this.mySpeedDown < 0)
         {
            this.mySpeedDown += this.myAccel * this.slowmoSpeedMod / 4;
            if(this.mySpeedDown > 0)
            {
               this.mySpeedDown = 0;
            }
         }
         if(this.mySpeedRight > 0)
         {
            this.mySpeedRight -= this.myAccel * this.slowmoSpeedMod / 4;
            if(this.mySpeedRight < 0)
            {
               this.mySpeedRight = 0;
            }
         }
         if(this.mySpeedRight < 0)
         {
            this.mySpeedRight += this.myAccel * this.slowmoSpeedMod / 4;
            if(this.mySpeedRight > 0)
            {
               this.mySpeedRight = 0;
            }
         }
         if(this.myStatus == "block" && (this.moveRight || this.moveLeft || this.moveUp || this.moveDown))
         {
            this.myStatus = "idle";
         }
      }
      if(this.meleeHealthTimer > 0)
      {
         this.meleeHealthTimer -= 1 + _root.myGameSpeed;
         if(this.meleeHealthTimer <= 0)
         {
            this.meleeHealthTimer = 0;
            this.meleeHealth = this.myDataRef.meleeHealth;
         }
      }
      if(this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack" || this.myStatus == "tactics")
      {
         if(this.mySubStatus.substr(0,8) != "_wounded")
         {
            this.mySubStatus = "";
         }
         this.stairsAdjustMove = 0.65;
         if(this.myRoom.amStairs && (this.moveRight || this.moveLeft))
         {
            this.stairsAdjustMove = SwainMath.getRotDistance(90,this.myRoom.downAngle) / 50;
         }
         if(this.moveDown)
         {
            this.mySpeedDown += this.myAccel * this.stairsAdjustMove * this.slowmoSpeedMod;
         }
         else if(this.moveUp)
         {
            this.mySpeedDown -= this.myAccel * this.stairsAdjustMove * this.slowmoSpeedMod;
         }
         else if(this.myStatus != "tactics")
         {
            if(this.mySpeedDown > 0)
            {
               this.mySpeedDown -= this.myAccel * this.slowmoSpeedMod;
               if(this.mySpeedDown < 0)
               {
                  this.mySpeedDown = 0;
               }
            }
            if(this.mySpeedDown < 0)
            {
               this.mySpeedDown += this.myAccel * this.slowmoSpeedMod;
               if(this.mySpeedDown > 0)
               {
                  this.mySpeedDown = 0;
               }
            }
         }
         if(this.myStatus != "tactics")
         {
            if(this.mySpeedDown > this.mySpeed * this.stairsAdjustMove)
            {
               this.mySpeedDown = this.mySpeed * this.stairsAdjustMove;
            }
            if(this.mySpeedDown < (- this.mySpeed) * this.stairsAdjustMove)
            {
               this.mySpeedDown = (- this.mySpeed) * this.stairsAdjustMove;
            }
         }
         if(this.moveRight)
         {
            this.mySpeedRight += this.myAccel * this.slowmoSpeedMod;
         }
         else if(this.moveLeft)
         {
            this.mySpeedRight -= this.myAccel * this.slowmoSpeedMod;
         }
         else
         {
            if(this.mySpeedRight > 0)
            {
               this.mySpeedRight -= this.myAccel * this.slowmoSpeedMod;
               if(this.mySpeedRight < 0)
               {
                  this.mySpeedRight = 0;
               }
            }
            if(this.mySpeedRight < 0)
            {
               this.mySpeedRight += this.myAccel * this.slowmoSpeedMod;
               if(this.mySpeedRight > 0)
               {
                  this.mySpeedRight = 0;
               }
            }
         }
         if(this.mySpeedRight > this.mySpeed)
         {
            this.mySpeedRight = this.mySpeed;
         }
         if(this.mySpeedRight < - this.mySpeed)
         {
            this.mySpeedRight = - this.mySpeed;
         }
         if(this.myStatus != "backtrack")
         {
            this.backtrackTimer = 0;
         }
         if(this.mySpeedRight == 0 && this.mySpeedDown == 0)
         {
            this.backtrackTimer = 0;
            if(this.myStatus != "tactics")
            {
               this.myStatus = "idle";
            }
         }
         else if(this.myStatus != "tactics")
         {
            if(!this.myDataRef.amZombie && !this.myDataRef.amAbom && (this.backtrackTimer < 10 || SwainMath.randomNumber(0,4 * (2 - this.myGameSpeed)) != 0) && (this.mySpeedRight > 0 && !this.isFacingRight && this.myAimX < this._x || this.mySpeedRight < 0 && this.isFacingRight && this.myAimX > this._x))
            {
               this.myStatus = "backtrack";
               if(this.reloadTimer == -1)
               {
                  this.backtrackTimer += 1 + this.myGameSpeed;
               }
            }
            else
            {
               this.myStatus = "run";
            }
         }
      }
      if(this.myStatus == "idle" || this.myStatus == "backtrack" || this.myStatus == "run" || this.myStatus.substr(0,7) == "unarmed" || this.myStatus.substr(0,5) == "melee")
      {
         if(this.dashTimer > 0)
         {
            this.dashTimer = this.dashTimer + 1;
         }
         if(this.dashTimer > this.dashTimeEnable * 100)
         {
            if((this.moveRight || this.moveLeft) && this.dashTimer <= this.dashTimeEnable * 101)
            {
            }
         }
         if(!this.moveRight && !this.moveLeft && this.dashTimer == -1)
         {
            this.dashTimer = 0;
         }
         if((this.moveRight || this.moveLeft) && this.dashTimer == 0)
         {
            this.dashTimer = 1;
         }
         if(this.dashTimer > 0 && this.dashTimer < this.dashTimeEnable * 50 && !this.moveRight && !this.moveLeft)
         {
            this.dashTimer = this.dashTimeEnable * 50;
         }
         if(this.dashTimer > this.dashTimeEnable * 50 && this.dashTimer < this.dashTimeEnable * 51 && (this.moveRight || this.moveLeft) && this.myRoster == MadnessRoster.playerRoster)
         {
            this.myStatus = "dash";
         }
         if(this.dashTimer > this.dashTimeEnable && this.dashTimer < this.dashTimeEnable * 50 || this.dashTimer > this.dashTimeEnable * 51 && this.dashTimer < this.dashTimeEnable * 100 || this.dashTimer > this.dashTimeEnable * 101)
         {
            this.dashTimer = -1;
         }
      }
      if(this.myStatus == "dash")
      {
         this.dashTimer = -1;
         this.stairsAdjustMove = 0.25;
         if(this.myRoom.amStairs && (this.moveRight || this.moveLeft))
         {
            this.stairsAdjustMove = SwainMath.getRotDistance(90,this.myRoom.downAngle) / 35;
         }
         if(this.moveDown)
         {
            this.mySpeedDown += this.myAccel * this.stairsAdjustMove * this.slowmoSpeedMod;
         }
         else if(this.moveUp)
         {
            this.mySpeedDown -= this.myAccel * this.stairsAdjustMove * this.slowmoSpeedMod;
         }
         else
         {
            if(this.mySpeedDown > 0)
            {
               this.mySpeedDown -= this.myAccel * this.slowmoSpeedMod;
               if(this.mySpeedDown < 0)
               {
                  this.mySpeedDown = 0;
               }
            }
            if(this.mySpeedDown < 0)
            {
               this.mySpeedDown += this.myAccel * this.slowmoSpeedMod;
               if(this.mySpeedDown > 0)
               {
                  this.mySpeedDown = 0;
               }
            }
         }
         if(this.mySpeedDown > this.mySpeed * this.stairsAdjustMove)
         {
            this.mySpeedDown = this.mySpeed * this.stairsAdjustMove;
         }
         if(this.mySpeedDown < (- this.mySpeed) * this.stairsAdjustMove)
         {
            this.mySpeedDown = (- this.mySpeed) * this.stairsAdjustMove;
         }
         if(this.moveLeft)
         {
            this.mySpeedRight -= this.myAccel * this.slowmoSpeedMod;
         }
         else if(this.moveRight)
         {
            this.mySpeedRight += this.myAccel * this.slowmoSpeedMod;
         }
         else
         {
            this.myStatus = "idle";
         }
         if(this.mySpeedRight > this.mySpeed * this.myDash)
         {
            this.mySpeedRight = this.mySpeed * this.myDash;
         }
         if(this.mySpeedRight < (- this.mySpeed) * this.myDash)
         {
            this.mySpeedRight = (- this.mySpeed) * this.myDash;
         }
         if(this.myDataRef.amZombie && this.myDataRef.myWeapons[this.myWeapon] != undefined)
         {
            this.dropGun();
            MadnessCharacter.adjustSprite(this);
         }
      }
      if(this.myStatus == "restrained")
      {
         if(this.moveDown || this.moveRight || this.moveLeft || this.moveUp || this.toggleAction || this.toggleGuard || this.mouseClick || this.togglePickup || this.toggleSlowmo)
         {
            if(this.amPlayer)
            {
               KeyManager.lockKeys();
            }
            this.grappleTimer -= 10;
            if(this.myDataRef.grabBreaker)
            {
               this.grappleTimer -= 15;
            }
         }
         var _loc3_ = 0;
         while(_loc3_ < MadnessCharacter.allRosters.length)
         {
            if(MadnessCharacter.allRosters[_loc3_].teamFaction != this.myRoster.teamFaction)
            {
               var _loc4_ = 0;
               while(_loc4_ < MadnessCharacter.allRosters[_loc3_].myActiveMembers.length)
               {
                  if(MadnessCharacter.allRosters[_loc3_].myActiveMembers[_loc4_].mySprite.myAttackTarget == this && MadnessCharacter.allRosters[_loc3_].myActiveMembers[_loc4_].mySprite.myStatus == "grapple")
                  {
                     _loc3_ = 9999;
                     _loc4_ = 9999;
                     break;
                  }
                  if(_loc3_ == MadnessCharacter.allRosters.length - 1 && _loc4_ == MadnessCharacter.allRosters[_loc3_].myActiveMembers.length - 1)
                  {
                     this.myStatus = "idle";
                  }
                  _loc4_ = _loc4_ + 1;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         if(this.grappleTimer <= 0)
         {
            this.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
            this.playSound("blunt");
         }
         if(this.myMash._alpha < 100 && this.amPlayer)
         {
            this.myMash._alpha += 20;
            if(this.myMash._alpha > 0 && !this.myMash._visible)
            {
               this.myMash.gotoAndPlay(1);
               this.myMash._visible = true;
            }
         }
         this.mySpeedDown = 0;
         this.mySpeedRight = 0;
      }
      else if(this.myMash._alpha > 0)
      {
         this.myMash._alpha -= 20;
         if(this.myMash._alpha <= 0)
         {
            this.myMash._alpha = 0;
            // 24/11/2026 dyzqy: If it is invisible, there is no need to change its current frame!
            // this.myMash.gotoAndStop(1);
            this.myMash._visible = false;
         }
      }
      if(this.myStatus == "grapple")
      {
         this.mySpeedRight = (this.intendedX - this._x) * 0.1;
         this.mySpeedDown = (this.intendedY - this._y) * 0.1;
         if(this.myAttackTarget._x > this._x)
         {
            this.isFacingRight = true;
         }
         else
         {
            this.isFacingRight = false;
         }
         if(this.myAttackTarget.myStatus != "restrained")
         {
            if(this.myAttackTarget.myStatus == "dead" || this.myAttackTarget == undefined)
            {
               this.myStatus = "idle";
            }
            else if(this.targetEnemy.myStatus.substr(0,10) == "stun_parry" && this.targetEnemy.myDataRef.statSTR > this.myDataRef.statSTR + 5)
            {
               this.applyKnockback(this.targetEnemy,3 + this.targetEnemy.myDataRef.statSTR / 8,false);
            }
            else
            {
               this.myStatus = "stun" + SwainMath.randomNumber(1,7);
            }
         }
         else
         {
            this.myAttackTarget.grappleTimer += 0.5;
            if(this.myAttackTarget.grappleTimer > this.myAttackTarget.grappleTimerMax)
            {
               this.myAttackTarget.grappleTimer = this.myAttackTarget.grappleTimerMax;
            }
         }
      }
      if(this.reloadTimer > -1)
      {
         this.reloadTimer += 1 + this.myGameSpeed;
         if(this.myDataRef.myWeapons[this.myWeapon].myCat == "pistol" || this.myDataRef.myWeapons[this.myWeapon].myCat == "revolver")
         {
            if(MadnessDataFile.havePerk("perkPistolReload",this.myDataRef))
            {
               this.reloadTimer = this.reloadTimer + 1;
            }
         }
         else if(this.myDataRef.myWeapons[this.myWeapon].myCat == "smg")
         {
            if(MadnessDataFile.havePerk("perkSMGReload",this.myDataRef))
            {
               this.reloadTimer = this.reloadTimer + 1;
            }
         }
         if(this.myDataRef.myWeapons[this.myWeapon].myCat == "rifle")
         {
            if(MadnessDataFile.havePerk("perkRifleReload",this.myDataRef))
            {
               this.reloadTimer = this.reloadTimer + 1;
            }
         }
         if(this.myDataRef.myWeapons[this.myWeapon].myCat == "shotgun")
         {
            if(MadnessDataFile.havePerk("perkShotgunReload",this.myDataRef))
            {
               this.reloadTimer = this.reloadTimer + 1;
            }
         }
         if(this.reloadTimer >= this.mySprite.handShoot_front.myGun._totalframes && this.reloadTimer >= this.mySprite.handShoot_back.myGun._totalframes)
         {
            this.reloadTimer = -1;
            if(this.myDataRef.myWeapons[this.myWeapon].singleBulletClip)
            {
               this.myDataRef.myWeapons[this.myWeapon].myAmmo += 1;
               this.myDataRef.myWeapons[this.myWeapon].myClips -= 1;
               if(!this.mouseHold && this.myDataRef.myWeapons[this.myWeapon].myAmmo < this.myDataRef.myWeapons[this.myWeapon].myAmmoMax && this.myDataRef.myWeapons[this.myWeapon].myClips > 0)
               {
                  this.reloadTimer = 0;
                  this.rofLastFrame = 1;
               }
            }
            else if(this.myDataRef.myWeapons[this.myWeapon].myAmmo < this.myDataRef.myWeapons[this.myWeapon].myAmmoMax)
            {
               trace("WARNING! Reload on gun " + this.myDataRef.myWeapons[this.myWeapon].myType + " failed, backup initiated (DISABLED)");
            }
         }
         if(this.myStatus != "incap" && this.myStatus != "idle" && this.myStatus != "run" && this.myStatus != "backtrack" && this.myStatus != "dash" && this.myStatus != "cover" && this.myStatus != "tactics")
         {
            this.reloadTimer = -1;
         }
      }
      if(this.myDataRef.myWeapons[this.myWeapon].myClips > 0 && this.reloadTimer == -1 && (this.myStatus == "incap" || this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack" || this.myStatus == "dash" || this.myStatus == "cover") && (this.toggleReload || this.myDataRef.myWeapons[this.myWeapon].myAmmo == 0) && this.rofTimer > this.myDataRef.myWeapons[this.myWeapon].myROF && this.myDataRef.myWeapons[this.myWeapon].myAmmo < this.myDataRef.myWeapons[this.myWeapon].myAmmoMax)
      {
         this.reloadTimer = 0;
         this.rofLastFrame = 1;
      }
      if(this.myDataRef.myMagic != undefined && MadWorld.activeFactions.length > 1)
      {
      }
      if(this.myDataRef.myMagic != undefined && this.myDataRef.mySlowMo >= 20 && (this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack" || this.myStatus == "dash"))
      {
         if(this.toggleSlowmo && this.magicChargeTimer < this.magicLevel2Threshold)
         {
            this.magicChargeTimer = this.magicChargeTimer + 1;
         }
         else if(this.magicChargeTimer > -1)
         {
            if(this.magicChargeTimer >= this.magicLevel2Threshold)
            {
               this.magicLevel = 2;
            }
            else
            {
               this.magicLevel = 1;
            }
            if(this.myAimX < this._x)
            {
               this.isFacingRight = false;
            }
            else
            {
               this.isFacingRight = true;
            }
            this.facingOpposite = false;
            this.myStatus = "magic";
            this.mySubStatus = "_" + this.myDataRef.myMagic + "_" + String(this.magicLevel);
            this.magicChargeTimer = -1;
            this.myDataRef.mySlowMo -= 10 + this.magicLevel * 10;
            if(this.myDataRef.mySlowMo < 0)
            {
               this.myDataRef.mySlowMo = 0;
            }
            if(this.amPlayer)
            {
               KeyManager.lockKey("key_slowmo");
            }
         }
      }
   }
   function breakdownAttack()
   {
      this.lastHitTimer += 1 + this.myGameSpeed;
      if(this.amPlayer)
      {
         this.myAimAI = 0;
      }
      else
      {
         this.myAimAI += SwainMath.randomNumber(-100,100) / 100;
         if(this.myAimAI > (11 - this.myDataRef.traitCombatSkill) * 3)
         {
            this.myAimAI = (11 - this.myDataRef.traitCombatSkill) * 3;
         }
         if(this.myAimAI < (- (11 - this.myDataRef.traitCombatSkill)) * 3)
         {
            this.myAimAI = (- (11 - this.myDataRef.traitCombatSkill)) * 3;
         }
      }
      if(MadnessCharacter.aimingSprite._x == undefined && MadnessCharacter.aimingSprite != undefined)
      {
         this.aimTimer = -1;
         MadnessCharacter.aimingSprite = undefined;
      }
      if(!this.myDataRef.noAimShots && !this.myDataRef.noWieldGuns && this.myAttackTarget == MadnessRoster.playerRoster.teamLeader.mySprite && MadnessCharacter.aimingSprite == undefined && this.reloadTimer == -1 && !this.myDataRef.myWeapons[this.myWeapon].melee && this.myDataRef.myWeapons[this.myWeapon] != undefined && this.myDataRef.myWeapons[this.myWeapon].myAmmo > 0 && this.myRoster != MadnessRoster.playerRoster && this.mouseHold && this.myDataRef.myLevel > 0 && SwainMath.randomNumber(0,(11 - this.myDataRef.traitCombatSkill) * Math.abs(10 - this.myDataRef.myWeapons[this.myWeapon].myROF / 3)) <= 0)
      {
         if(SwainMath.get_distance(this,this.myAttackTarget) < this.myDataRef.myWeapons[this.myWeapon].myRange * 2 || this.myDataRef.noRange && SwainMath.get_distance(this,this.myAttackTarget) < 500)
         {
            if(!this.checkNoRangeMelee())
            {
               MadnessCharacter.aimingSprite = this;
               this.aimTimer = 60 + 220 / (this.myDataRef.myLevel * 3);
               this._parent.createAimReticle(this,this.myAttackTarget);
               this.aimFlash();
            }
         }
      }
      if(this.aimTimer > 0)
      {
         this.aimTimer -= 1 + this.myGameSpeed;
         if(this.aimTimer < 0)
         {
            this.aimTimer = 0;
         }
      }
      if(this.aimTimer > -1)
      {
         if(this.myAttackTarget != MadnessRoster.playerRoster.teamLeader.mySprite || this.myDataRef.myWeapons[this.myWeapon].melee || this.myDataRef.myWeapons[this.myWeapon] == undefined || this.reloadTimer != -1 || this.myStatus != "idle" && this.myStatus != "run" && this.myStatus != "dash" && this.myStatus != "backtrack" && this.myStatus != "tactics")
         {
            this.aimTimer = -1;
            MadnessCharacter.aimingSprite = undefined;
         }
      }
      this.rofTimer += 1 + this.myGameSpeed;
      if(this.slowMoActive && MadnessDataFile.havePerk("perkBulletTime3",this.myDataRef))
      {
         this.rofTimer = this.rofTimer + 1;
      }
      this.rofAdjust = 0;
      if(this.myDataRef.myWeapons[this.myWeapon].myCat == "pistol" || this.myDataRef.myWeapons[this.myWeapon].myCat == "revolver")
      {
         if(MadnessDataFile.havePerk("perkPistolROF2",this.myDataRef))
         {
            this.rofAdjust = this.rofAdjust + 1;
         }
         if(MadnessDataFile.havePerk("perkPistolROF1",this.myDataRef))
         {
            this.rofAdjust = this.rofAdjust + 1;
         }
      }
      if(this.myDataRef.myWeapons[this.myWeapon].myCat == "smg")
      {
         if(MadnessDataFile.havePerk("perkSMGROF",this.myDataRef))
         {
            this.rofAdjust = this.rofAdjust + 1;
         }
      }
      if(this.myDataRef.myWeapons[this.myWeapon].myCat == "shotgun" && this.myDataRef.myWeapons[this.myWeapon].havePump)
      {
         if(MadnessDataFile.havePerk("perkShotgunROF2",this.myDataRef))
         {
            this.rofAdjust += 7;
         }
         if(MadnessDataFile.havePerk("perkShotgunROF1",this.myDataRef))
         {
            this.rofAdjust += 7;
         }
      }
      if(this.rofTimer > this.myDataRef.myWeapons[this.myWeapon].myROF + 3)
      {
         this.smgAimTimer = 1;
      }
      if(MadnessDataFile.havePerk("perkSMGAim2",this.myDataRef) && this.myDataRef.myWeapons[this.myWeapon].myCat == "smg" && this.smgAimTimer > 0.1)
      {
         this.smgAimTimer -= 0.04;
      }
      else if(MadnessDataFile.havePerk("perkSMGAim1",this.myDataRef) && this.myDataRef.myWeapons[this.myWeapon].myCat == "smg" && this.smgAimTimer > 0.4)
      {
         this.smgAimTimer -= 0.02;
      }
      if(this.myStatus.substr(0,5) != "melee")
      {
         this.meleeComboTimer += 1 + this.myGameSpeed;
         if(this.meleeComboTimer > 4)
         {
            this.meleeCombos = 3;
         }
      }
      if(this.myMission == "follow" && this.myRoster.teamLeader == this.myDataRef)
      {
         this.myMission = "patrol";
      }
      if(this.myRoster.teamAttacker == this)
      {
         if(this.myDataRef.myWeapons[this.myWeapon].melee || this.myDataRef.myWeapons[this.myWeapon] == undefined || this.rofTimer >= this.myDataRef.myWeapons[this.myWeapon].myROF - this.rofAdjust)
         {
            this.myRoster.teamAttacker = undefined;
         }
      }
      if(this.reloadTimer == -1 && (this.rofTimer >= this.myDataRef.myWeapons[this.myWeapon].myROF - this.rofAdjust || this.myDataRef.myWeapons[this.myWeapon] == undefined) && (this.mouseHold && this.aimTimer == -1 || this.aimTimer == 0) && (this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "backtrack" || this.myStatus == "dash" || this.myStatus == "cover" || this.myStatus == "tactics" || this.myStatus == "incap") && this.mySubStatus.substr(0,8) != "_wounded" && (!this.myDataRef.myWeapons[this.myWeapon].melee && this.myDataRef.myWeapons[this.myWeapon] != undefined || (this.myDataRef.myWeapons[this.myWeapon] == undefined || this.myDataRef.myWeapons[this.myWeapon].melee) && (!this.moveUp && !this.moveDown && !this.moveRight && !this.moveLeft || (this.moveUp || this.moveDown || this.moveRight || this.moveLeft) && (this.mySpeedRight >= this.mySpeed * 0.7 || this.mySpeedRight <= (- this.mySpeed) * 0.7 || this.mySpeedDown >= this.mySpeed * this.stairsAdjustMove || this.mySpeedDown <= (- this
      .mySpeed) * this.stairsAdjustMove))))
      {
         this.whipRange = false;
         if(this.aimTimer == -1 && this.myDataRef.myWeapons[this.myWeapon].myCat != "melee" && this.myStatus != "incap" && this.myDataRef.myWeapons[this.myWeapon] != undefined)
         {
            this.whipRange = this.checkWhipRange();
         }
         if(this.myDataRef.myWeapons[this.myWeapon] == undefined || this.whipRange)
         {
            if(this.whipRange)
            {
               if(this.myDataRef.myCharacter == "mag")
               {
                  this.myStatus = "unarmed_mag_" + SwainMath.randomNumber(1,2);
                  ItemGenerator.changeUnarmedDamage(this.myDataRef,"unarmed_elite",false);
               }
               else if(this.myDataRef.amZombie || this.myDataRef.amAbom)
               {
                  this.myStatus = "unarmed_zombie_" + SwainMath.randomNumber(1,2);
               }
               else if(this.myDataRef.myWeapons[this.myWeapon].twoHand)
               {
                  this.myStatus = "melee_rifle";
               }
               else
               {
                  this.myStatus = "melee_pistol";
               }
               if(this.myAimX < this._x)
               {
                  this.isFacingRight = false;
               }
               else
               {
                  this.isFacingRight = true;
               }
            }
            else if(this.myStatus == "dash" && !this.myDataRef.amZombie && !this.myDataRef.amAbom)
            {
               this.myStatus = "melee_dash1";
            }
            else
            {
               if(this.myDataRef.amZombie)
               {
                  if(this.myStatus == "dash" && this.myDataRef.myScale == 1)
                  {
                     if(this.myDataRef.autoDash)
                     {
                        this.myStatus = "unarmed_dash_zombie1";
                     }
                     else
                     {
                        this.myStatus = "unarmed_dash_zombie2";
                     }
                  }
                  else if(this.myDataRef.myScale > 1 || this.myDataRef.myLevel > 6 && (this.myAttackTarget.myStatus == "restrained" || SwainMath.randomNumber(0,3) == 0))
                  {
                     this.myStatus = "unarmed_zombie_slam";
                  }
                  else
                  {
                     this.myStatus = "unarmed_zombie_" + SwainMath.randomNumber(1,2);
                  }
               }
               else if(this.myDataRef.amAbom)
               {
                  if(this.myStatus == "dash")
                  {
                     if(this.myDataRef.myScale > 1)
                     {
                        this.myStatus = "melee_dash_mag2";
                     }
                     else if(this.myDataRef.noHands)
                     {
                        this.myStatus = "melee_dash_abom1";
                     }
                     else
                     {
                        this.myStatus = "unarmed_dash_zombie2";
                     }
                  }
                  else if(this.myDataRef.myScale > 1)
                  {
                     this.myStatus = "unarmed_mag_3";
                  }
                  else if(this.myDataRef.noHands)
                  {
                     this.myStatus = "unarmed_abom" + SwainMath.randomNumber(1,2);
                  }
                  else
                  {
                     this.myStatus = "unarmed_zombie_" + SwainMath.randomNumber(1,2);
                  }
               }
               else if(this.myDataRef.improvedChump)
               {
                  this.myStatus = "unarmed_patient_1";
               }
               else if(MadnessDataFile.havePerk("perkUnarmedMoves3",this.myDataRef))
               {
                  if(SwainMath.randomNumber(0,2) == 0)
                  {
                     this.myStatus = "unarmed_brawl_" + SwainMath.randomNumber(1,4);
                  }
                  else if(SwainMath.randomNumber(0,1) == 0)
                  {
                     this.myStatus = "unarmed_savate_" + SwainMath.randomNumber(1,5);
                  }
                  else
                  {
                     this.myStatus = "unarmed_elite_" + SwainMath.randomNumber(1,5);
                  }
               }
               else if(MadnessDataFile.havePerk("perkUnarmedMoves2",this.myDataRef))
               {
                  if(SwainMath.randomNumber(0,1) == 0)
                  {
                     this.myStatus = "unarmed_brawl_" + SwainMath.randomNumber(1,4);
                  }
                  else
                  {
                     this.myStatus = "unarmed_savate_" + SwainMath.randomNumber(1,5);
                  }
               }
               else if(MadnessDataFile.havePerk("perkUnarmedMoves1",this.myDataRef))
               {
                  this.myStatus = "unarmed_brawl_" + SwainMath.randomNumber(1,4);
               }
               else
               {
                  this.myStatus = "unarmed_chump_" + SwainMath.randomNumber(1,2);
               }
               if(this.myAimX < this._x)
               {
                  this.isFacingRight = false;
               }
               else
               {
                  this.isFacingRight = true;
               }
            }
         }
         else if(this.myDataRef.myWeapons[this.myWeapon].melee)
         {
            if(this.myDataRef.amZombie || this.myDataRef.amAbom)
            {
               this.myStatus = "unarmed_zombie_melee1";
               if(this.myAimX < this._x)
               {
                  this.isFacingRight = false;
               }
               else
               {
                  this.isFacingRight = true;
               }
            }
            else if(this.myDataRef.myCharacter == "fatboy")
            {
               this.myStatus = "melee_slam";
               if(this.myAimX < this._x)
               {
                  this.isFacingRight = false;
               }
               else
               {
                  this.isFacingRight = true;
               }
            }
            else if(this.myStatus == "dash")
            {
               this.myStatus = "melee_dash2";
            }
            else
            {
               if(this.meleeCombos > 2)
               {
                  this.meleeCombos = 0;
               }
               this.meleeComboTimer = 0;
               if(MadnessDataFile.havePerk("perkMeleeMoves4",this.myDataRef))
               {
                  if(this.meleeCombos == 0)
                  {
                     this.myStatus = "melee_better" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 1)
                  {
                     this.myStatus = "melee_better" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 2)
                  {
                     this.myStatus = "melee_finish" + SwainMath.randomNumber(1,3);
                  }
               }
               else if(MadnessDataFile.havePerk("perkMeleeMoves3",this.myDataRef))
               {
                  if(this.meleeCombos == 0)
                  {
                     this.myStatus = "melee_better" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 1)
                  {
                     this.myStatus = "melee_better" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 2)
                  {
                     this.myStatus = "melee_better" + SwainMath.randomNumber(1,3);
                  }
               }
               else if(MadnessDataFile.havePerk("perkMeleeMoves2",this.myDataRef))
               {
                  if(this.meleeCombos == 0)
                  {
                     this.myStatus = "melee_basic" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 1)
                  {
                     this.myStatus = "melee_basic" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 2)
                  {
                     this.myStatus = "melee_better" + SwainMath.randomNumber(1,6);
                  }
               }
               else if(MadnessDataFile.havePerk("perkMeleeMoves1",this.myDataRef))
               {
                  if(this.meleeCombos == 0)
                  {
                     this.myStatus = "melee_basic" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 1)
                  {
                     this.myStatus = "melee_basic" + SwainMath.randomNumber(1,6);
                  }
                  if(this.meleeCombos == 2)
                  {
                     this.myStatus = "melee_basic" + SwainMath.randomNumber(1,6);
                  }
               }
               else
               {
                  this.meleeCombos = 2;
                  this.myStatus = "melee_chump" + SwainMath.randomNumber(1,2);
               }
               this.meleeCombos = this.meleeCombos + 1;
               if(this.myAimX < this._x)
               {
                  this.isFacingRight = false;
               }
               else
               {
                  this.isFacingRight = true;
               }
            }
         }
         else if(this.myDataRef.amZombie || this.myDataRef.amAbom)
         {
            this.myStatus = "unarmed_zombie_gun1";
            if(this.myAimX < this._x)
            {
               this.isFacingRight = false;
            }
            else
            {
               this.isFacingRight = true;
            }
         }
         else if(this.myDataRef.myWeapons[this.myWeapon].myAmmo > 0)
         {
            this.recoilTimer = this.myDataRef.myWeapons[this.myWeapon].myDamage * this.myDataRef.myWeapons[this.myWeapon].myShots;
            if(this.myDataRef.myWeapons[this.myWeapon].myCat != "shotgun" && this.myDataRef.myWeapons[this.myWeapon].myCat != "revolver" && this.myDataRef.myWeapons[this.myWeapon].myType != "m203")
            {
               this.ejectShell();
            }
            this.rofTimer = 1;
            this.rofLastFrame = 1;
            if(this.myDataRef.myWeapons[this.myWeapon].myDamageType == "grenade")
            {
               MadnessCharacter.adjustSprite(this);
               this.launchGrenade();
            }
            else
            {
               this.checkAttackHit("","",this.myDataRef.myWeapons[this.myWeapon]);
            }
            if(this.myRoster != MadnessRoster.playerRoster)
            {
               this.myRoster.teamAttacker = this;
               this.myRoster.teamFireScore += this.returnAttackScore();
            }
            if(this.myDataRef.myCharacter.substr(0,3) == "mag")
            {
               this.shakeyCam(6);
            }
            this.myDataRef.myWeapons[this.myWeapon].myAmmo -= 1;
            if(this.aimTimer == 0)
            {
               this.aimTimer = -1;
               MadnessCharacter.aimingSprite = undefined;
            }
            this.playSound(this.myDataRef.myWeapons[this.myWeapon].mySound);
         }
         else if(this.myDataRef.myWeapons[this.myWeapon].myAmmo == 0 && this.amPlayer && this.emptyClipTimer <= 0)
         {
            this.playSound("emptyclip");
            this.emptyClipTimer = this.myDataRef.myWeapons[this.myWeapon].myROF;
         }
         if(this.myDataRef.myWeapons[this.myWeapon] == undefined)
         {
            ItemGenerator.changeUnarmedDamage(this.myDataRef,this.myStatus,MadnessDataFile.havePerk("perkKnockdown2",this.myDataRef));
         }
         else
         {
            ItemGenerator.changeUnarmedDamage(this.myDataRef,"unarmed_brawl",false);
         }
      }
      var _loc2_ = 0;
      while(_loc2_ < this.targetsHit.length)
      {
         this.targetsHit[_loc2_].applyDeath();
         _loc2_ = _loc2_ + 1;
      }
      this.targetsHit = new Array();
      if(this.recoilTimer > 0)
      {
         this.recoilTimer *= 0.8;
         // 13/12/2026 dyzqy: This fixes infinite changing of recoilTimer which caused the rotation of body to change everytime, which THEN caused the rasterization to hit again.
         if (this.recoilTimer < 0.05)
         {
            this.recoilTimer = 0;
         }
      }
      if(this.myStatus == "grapple" && this.myAttackTarget.myStatus == "restrained")
      {
         if(this.myDataRef.amZombie)
         {
            this.myAttackTarget.myTactics -= this.myDataRef.myLevel * 0.07;
            this.myAttackTarget.tacTimer = 0;
            if(this.myAttackTarget.myTactics <= 0)
            {
               this.myAttackTarget.myHealth = 0;
               this.myAttackTarget.noDamage = true;
               this.myAttackTarget.myStatus = "stun_zombie_bite";
               this.myAttackTarget.dropGun();
               this.myStatus = "stun_grapple_zombie";
               this.gotoAndStop(this.myStatus);
            }
         }
         else if(this.myDataRef.amAbom)
         {
            // 28711/2026 dyzqy: else if instead of just if
            if(this.myAttackTarget.myHealth <= 0)
            {
               this.myAttackTarget.noDamage = true;
               this.myAttackTarget.mySubStatus = "_head" + SwainMath.randomNumber(1,4);
               this.myAttackTarget.myStatus = "idle";
               this.myAttackTarget.dropGun();
               this.myAttackTarget.applyDeath();
               this.myStatus = "idle";
               this.gotoAndStop(this.myStatus);
            }
         }
      }
   }
   function refreshStats()
   {
      this.myHealth = this.myDataRef.myHealth;
      this.myHealthMax = this.myDataRef.myHealthMax;
      this.myTactics = this.myDataRef.myTactics;
      this.myTacticsMax = this.myDataRef.myTacticsMax;
      this.mySpeed = this.myDataRef.mySpeed * this.myDataRef.modSpeed;
      this.myAccel = this.myDataRef.myAccel * this.myDataRef.modSpeed;
      this.myDash = this.myDataRef.myDash;
      this.myHeight = this.myDataRef.myHeight;
      this.myWidth = this.myDataRef.myWidth;
      this.myDepth = this.myDataRef.myDepth;
      this.myReload = this.myDataRef.myReload;
      this.myBlood = this.myDataRef.myBlood;
      this.myTacMod = this.myDataRef.modRecharge;
      this.meleeHealth = this.myDataRef.meleeHealth;
      this.refreshArmor();
      this.traitBravery = this.myDataRef.traitBravery;
      this.traitCover = this.myDataRef.traitCover;
      this.traitDistracted = this.myDataRef.traitDistracted;
      this.traitTriggerFinger = this.myDataRef.traitTriggerFinger;
      this.traitCombatSkill = this.myDataRef.traitCombatSkill;
   }
   function refreshArmor()
   {
      this.myHeadArmor = 0;
      this.myBodyArmor = 0;
      if(this.myDataRef.myHat[0].myArmor != undefined)
      {
         this.myHeadArmor += this.myDataRef.myHat[0].myArmor;
      }
      if(this.myDataRef.myMask[0].myArmor != undefined)
      {
         this.myHeadArmor += this.myDataRef.myMask[0].myArmor;
      }
      if(this.myDataRef.myMouth[0].myArmor != undefined)
      {
         this.myHeadArmor += this.myDataRef.myMouth[0].myArmor;
      }
      if(this.myDataRef.myShirt[0].myArmor != undefined)
      {
         this.myBodyArmor += this.myDataRef.myShirt[0].myArmor;
      }
   }
   function applyDeath()
   {
      if(this.myHealth <= 0)
      {
         if(!this.amPlayer && this.myDataRef.myBoss == "")
         {
            this.myDataRef.myHealth = this.myHealth;
         }
         if(this.myDataRef.myBoss != "")
         {
            this.bossEvents("kill_boss");
         }
         if(this.myStatus != "dead" && this.myStatus.substr(0,4) != "axed" && this.wounded < 1 && this.myStatus.substr(0,4) != "stun")
         {
            if(this.myDataRef.myScale > 2)
            {
               this.myWidth = this.myHeight *= 1.5;
            }
            else if(this.myWidth != this.myHeight)
            {
               this.myWidth = this.myHeight;
            }
            if(this.myRoom.amStairs)
            {
               this.myStatus = "dead";
               if(this.isFacingRight && this.myRoom.downAngle < 90 || !this.isFacingRight && this.myRoom.downAngle >= 90)
               {
                  this.mySubStatus = "_stairs2";
               }
               else
               {
                  this.mySubStatus = "_stairs1";
               }
            }
            else
            {
               this.myStatus = "dead";
               this.actionSlowdown = false;
            }
            if(this.myDataRef.fastDeath)
            {
               this.myDataRef.amSlow = false;
            }
            this.intendedTarget = undefined;
            this.pathFind = false;
            this.targetLock = false;
            if(this.myDataRef.myWeapons[this.myWeapon] != undefined)
            {
               this.dropGun();
            }
         }
      }
   }
   function killMe()
   {
      if(this.myDataRef.myObjective != undefined)
      {
         MadnessLevel.completeObjectiveCheck(this.myDataRef,"kill");
      }
      while(this.myDataRef.myEvents.length > 0)
      {
         if(this.myDataRef.myEvents[0].myType == "function")
         {
            this.myDataRef.myEvents[0].myAction();
         }
         this.myDataRef.myEvents.splice(0,1);
      }
      if(!this.amPlayer)
      {
         this.myRoster.removeCharacter(this.myDataRef);
      }
      if(!this.myDataRef.noPaint)
      {
         MadnessLevel.removeNPC(this._parent.myRoomRef,this.myDataRef);
      }
      if(this.myDataRef.myBoss == "")
      {
         this.deadMan = true;
      }
   }
   function paintMe()
   {
      this.myTacBar._visible = false;
      this._parent.drawToBitmap(this,"bmpBodies");
      this.removeMe();
   }
   function removeMe()
   {
      this.myDataRef.mySprite = undefined;
      this.removeMovieClip();
      false;
   }
   function playerControls()
   {
      this.moveUp = false;
      this.moveDown = false;
      this.moveLeft = false;
      this.moveRight = false;
      this.toggleAction = false;
      this.toggleGuard = false;
      this.toggleReload = false;
      this.togglePickup = false;
      this.toggleSlowmo = false;
      if(!MadnessTransition.transitionLock)
      {
         if(KeyManager.keyCounts.key_up > 0 && KeyManager.keyCounts.key_up > KeyManager.keyCounts.key_down)
         {
            this.moveUp = true;
         }
         if(KeyManager.keyCounts.key_down > 0 && KeyManager.keyCounts.key_down > KeyManager.keyCounts.key_up)
         {
            this.moveDown = true;
         }
         if(KeyManager.keyCounts.key_left > 0 && KeyManager.keyCounts.key_left > KeyManager.keyCounts.key_right)
         {
            this.moveLeft = true;
         }
         if(KeyManager.keyCounts.key_right > 0 && KeyManager.keyCounts.key_right > KeyManager.keyCounts.key_left)
         {
            this.moveRight = true;
         }
         if(KeyManager.keyCounts.key_action > 0)
         {
            this.toggleAction = true;
         }
         if(KeyManager.keyCounts.key_guard > 0)
         {
            this.toggleGuard = true;
         }
         if(KeyManager.keyCounts.key_reload > 0)
         {
            this.toggleReload = true;
         }
         if(KeyManager.keyCounts.key_pickup > 0)
         {
            this.togglePickup = true;
         }
         if(KeyManager.keyCounts.key_slowmo > 0)
         {
            this.toggleSlowmo = true;
         }
      }
      if(this.myDataRef.myWeapons[this.myWeapon] == undefined || this.rofTimer >= this.myDataRef.myWeapons[this.myWeapon].myROF - 1 || this.rofTimer <= 1)
      {
         this.myAimX = this._parent._xmouse;
         this.myAimY = this._parent._ymouse;
      }
      this._parent.playerAim._alpha = 50;
      var _loc2_ = SwainMath.get_distance2(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),this._parent._xmouse,this._parent._ymouse);
      var _loc4_ = 0;
      if(this.myDataRef.myWeapons[this.myWeapon].myCat == "smg")
      {
         if(MadnessDataFile.havePerk("perkSMGRange",this.myDataRef))
         {
            _loc4_ += 40;
         }
      }
      if(this.myDataRef.myWeapons[this.myWeapon].myCat == "rifle")
      {
         if(MadnessDataFile.havePerk("perkRifleRange1",this.myDataRef))
         {
            _loc4_ += 30;
         }
         if(MadnessDataFile.havePerk("perkRifleRange2",this.myDataRef))
         {
            _loc4_ += 30;
         }
      }
      if(this.myDataRef.myWeapons[this.myWeapon] == undefined && _loc2_ > this.myDataRef.myUnarmed.myRange)
      {
         _loc2_ = this.myDataRef.myUnarmed.myRange - 10;
      }
      else if(this.myDataRef.myWeapons[this.myWeapon].melee && _loc2_ > this.myDataRef.myWeapons[this.myWeapon].myRange - 10)
      {
         _loc2_ = this.myDataRef.myWeapons[this.myWeapon].myRange - 10;
      }
      else if(_loc2_ > this.myDataRef.myWeapons[this.myWeapon].myRange + this.myDataRef.modRange + 45 + _loc4_)
      {
         _loc2_ = this.myDataRef.myWeapons[this.myWeapon].myRange + this.myDataRef.modRange + 45 + _loc4_;
      }
      var _loc3_ = this.myDataRef.myWeapons[this.myWeapon].mySpread / 30 * 100 * (_loc2_ / 100);
      if(this.mySpeedRight == 0 && this.mySpeedDown == 0)
      {
         if(this.myDataRef.myWeapons[this.myWeapon].myCat == "rifle" && MadnessDataFile.havePerk("perkRifleAccuracy",this.myDataRef))
         {
            _loc3_ *= 0.3;
         }
         if(this.myDataRef.myWeapons[this.myWeapon].myCat == "pistol")
         {
            if(MadnessDataFile.havePerk("perkPistolAccuracy2",this.myDataRef))
            {
               _loc3_ *= 0.3;
            }
            else if(MadnessDataFile.havePerk("perkPistolAccuracy1",this.myDataRef))
            {
               _loc3_ *= 0.6;
            }
         }
      }
      this._parent.playerAim._x = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),this._parent._xmouse,this._parent._ymouse),_loc2_,"x");
      this._parent.playerAim._y = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),this._parent._xmouse,this._parent._ymouse),_loc2_,"y");
      this._parent.playerAim._rotation = SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight,this._parent.playerAim._x,this._parent.playerAim._y);
      this._parent.playerAim.aimLine._yscale = _loc2_;
      if(_loc3_ <= 33 && !this.myDataRef.myWeapons[this.myWeapon].melee && this.myDataRef.myWeapons[this.myWeapon] != undefined)
      {
         this._parent.playerAim.aimTarget._xscale = 100 * (_loc3_ / 33);
         if(this._parent.playerAim.aimTarget._xscale < 50)
         {
            this._parent.playerAim.aimTarget._xscale = 50;
         }
         this._parent.playerAim.aimTarget._yscale = this._parent.playerAim.aimTarget._xscale;
      }
      else
      {
         this._parent.playerAim.aimTarget._xscale = 100;
         this._parent.playerAim.aimTarget._yscale = this._parent.playerAim.aimTarget._xscale;
      }
      if(_loc3_ <= 33)
      {
         this._parent.playerAim.aimTarget.bracketLine._visible = false;
         this._parent.playerAim.aimTarget.bracketL._visible = false;
         this._parent.playerAim.aimTarget.bracketR._visible = false;
      }
      else
      {
         this._parent.playerAim.aimTarget.bracketLine._xscale = _loc3_;
         this._parent.playerAim.aimTarget.bracketLine._visible = true;
         this._parent.playerAim.aimTarget.bracketL._x = (- _loc3_) / 2;
         this._parent.playerAim.aimTarget.bracketL._visible = true;
         this._parent.playerAim.aimTarget.bracketR._x = _loc3_ / 2;
         this._parent.playerAim.aimTarget.bracketR._visible = true;
      }
   }
   function mouseDown()
   {
      if(!this._parent.paused && !this.targetLock && !this.mouseLock)
      {
         if(this.mouseTimer == -1)
         {
            this.mouseTimer = 0;
            this.mouse2x = false;
         }
         else
         {
            this.mouse2x = true;
         }
         this.mouseClick = true;
         this.mouseHold = true;
      }
   }
   function mouseUp()
   {
      if(!this._parent.paused)
      {
         this.mouseClick = false;
         this.mouseHold = false;
         this.mouseReleaseTimer = 0;
      }
      if(this.mouseLock)
      {
         this.mouseLock = false;
      }
   }
   function checkDamage(inWeapon, inAttacker, inHitX, inHitY, inRangeGood, inHeadshot)
   {
      var _loc12_ = inHeadshot;
      var _loc3_ = inWeapon.myDamage;
      if(_loc12_)
      {
         if(inWeapon.myType != "unarmed")
         {
            _loc3_ -= this.myDataRef.myNaturalArmorHead;
            if(_loc3_ < 1)
            {
               _loc3_ = 1;
            }
         }
         if(!MadnessDataFile.havePerk("perkArmorPierce",inAttacker.myDataRef) || this.myDataRef.myHat[0].myWeight == "heavy")
         {
            _loc3_ -= this.myHeadArmor;
         }
      }
      else
      {
         if(inWeapon.myType != "unarmed")
         {
            _loc3_ -= this.myDataRef.myNaturalArmorBody;
            if(_loc3_ < 1)
            {
               _loc3_ = 1;
            }
         }
         if(!MadnessDataFile.havePerk("perkArmorPierce",inAttacker.myDataRef) || this.myDataRef.myShirt[0].myWeight == "heavy")
         {
            _loc3_ -= this.myBodyArmor;
         }
      }
      if(inWeapon.myCat == "shotgun" && MadnessDataFile.havePerk("perkShotgunDamage",inAttacker.myDataRef) && SwainMath.get_distance(this,inAttacker) < 120)
      {
         _loc3_ *= 1.3;
      }
      if(!_loc12_ && this.myDataRef.amZombie && !inWeapon.melee)
      {
         _loc3_ *= 0.8;
      }
      if(this.myDataRef.amZombie && inWeapon.melee)
      {
         _loc3_ *= 1.4;
      }
      if(_loc3_ < 0)
      {
         _loc3_ = 0;
      }
      if(this.myRoster == MadnessRoster.playerRoster && MadnessGameSelect.gameMode == "story")
      {
         _loc3_ *= MadnessCharacter.damageDifficultyMod;
      }
      if(inAttacker.myDataRef != undefined)
      {
         if(inWeapon.myType == "melee")
         {
            _loc3_ *= inAttacker.myDataRef.modDmg;
         }
         if(inWeapon.myType == "unarmed")
         {
            _loc3_ *= inAttacker.myDataRef.modDmg / 3;
         }
      }
      if(!inRangeGood)
      {
         _loc3_ *= 0.5;
      }
      _loc3_ *= this.myDataRef.modArmor;
      if(MadnessDataFile.havePerk("perkStunProof1",this.myDataRef) && _loc3_ <= 6 && _loc3_ > 0)
      {
         _loc3_ = 1;
      }
      var _loc17_ = 1;
      if(!this.isFacingRight)
      {
         _loc17_ = -1;
      }
      // 12/12/2026 dyzqy: Replace Object with a static var!
      var _loc4_ = new Object();
      _loc4_.myAge = 0;
      var _loc18_ = SwainMath.randomNumber(120,200) / 100;
      if(this.myDataRef.amSpecial || inWeapon.myCat == "melee")
      {
         _loc18_ = 1;
      }
      if(inWeapon.myDamageType == "burn")
      {
         _loc4_.myType = inWeapon.myDamageType;
      }
      else
      {
         _loc4_.myType = inWeapon.myDamageType + "_" + this.myBlood;
      }
      _loc4_.myVariant = SwainMath.randomNumber(1,5);
      _loc4_.myScale = 1 / this.myDataRef.myScale;
      var _loc11_ = new Object();
      _loc11_.x = inHitX;
      _loc11_.y = inHitY;
      this._parent.localToGlobal(_loc11_);
      this.globalToLocal(_loc11_);
      this.localToGlobal(_loc11_);
      if(_loc3_ > 0)
      {
         this.lastHitTimer = 0;
         if(_loc12_)
         {
            this.myDataRef.headWounds.push(_loc4_);
            this.mySprite.myHead.globalToLocal(_loc11_);
            _loc4_.myX = _loc11_.x;
            _loc4_.myY = _loc11_.y;
            _loc4_.myRotation = SwainMath.calculate_rotation(_loc4_.myX,_loc4_.myY,0,0);
         }
         else
         {
            this.myDataRef.bodyWounds.push(_loc4_);
            this.mySprite.myBody.globalToLocal(_loc11_);
            _loc4_.myX = _loc11_.x;
            _loc4_.myY = _loc11_.y;
            _loc4_.myRotation = SwainMath.randomNumber(-110,-80);
            if(_loc4_.myX < 0)
            {
               _loc4_.myRotation += 180;
            }
         }
         if(inWeapon.myCat == "melee" && inWeapon.myTag != "Unarmed" && inWeapon.broken == true)
         {
            _loc4_.myType = "hilt_" + this.myBlood;
            _loc4_.myVariant = inWeapon.myType;
            inWeapon.myHealth = 0;
            if(this.myHealth < 50 && this.myDataRef.myBoss == "" && !this.myDataRef.bulletEater)
            {
               this.myHealth = 0;
               _loc3_ = 1;
            }
         }
      }
      else
      {
         this.makeSparks(inHitX,inHitY,3,"sparks");
         this.blockBullet(inAttacker,inHitX,inHitY,inWeapon);
      }
      var _loc19_ = this.headDamage;
      var _loc20_ = this.bodyDamage;
      if(_loc3_ > 0)
      {
         if(_loc12_)
         {
            if(MadnessDataFile.havePerk("perkHeadshotCrits",inAttacker.myDataRef))
            {
               _loc3_ *= _loc18_;
               _loc4_.myDamage = _loc3_;
            }
            this.myHealth -= _loc3_;
            if(this.myHealth <= 0 && !this.myDataRef.bulletEater && !this.myDataRef.headGearResurrect && (!this.noDamage || this.totalFrameDamage > 0))
            {
               var _loc16_ = SwainMath.randomNumber(-3,_loc3_ / 4);
               if(_loc16_ > 0)
               {
                  this.headSpray += _loc16_;
               }
               _loc16_ = SwainMath.randomNumber(-1,1) / 2;
               if(_loc16_ > 0 && this.headSpray > 0)
               {
                  this.bodySpray += _loc16_;
               }
               if(SwainMath.randomNumber(0,2) == 0 && !this.myDataRef.bulletEater)
               {
                  _loc16_ = Math.floor(SwainMath.randomNumber(-2,_loc3_ + this.totalFrameDamage) / 4);
                  if(_loc16_ > 0)
                  {
                     this.headDamage += _loc16_;
                  }
               }
               if(this.headDamage > 0)
               {
                  this.splatterCharacter(this.headDamage,this.myBlood,inAttacker._x > this._x,this._x,this._y - 70,true);
               }
            }
            else if(inWeapon.myDamageType.substr(0,6) == "bullet" && !this.myDataRef.bulletEater && !this.myDataRef.amZombie && (!this.noDamage || this.totalFrameDamage > 0))
            {
               _loc4_.myType = "scratch_" + this.myBlood;
               _loc4_.myVariant = SwainMath.randomNumber(1,3);
               if(SwainMath.get_distance2(_loc4_.myX,_loc4_.myY,0,0) <= 10)
               {
                  _loc4_.myRotation = SwainMath.calculate_rotation(inAttacker._x,inAttacker._y - this.myDataRef.myShootHeight * (this._yscale / 100),inHitX,inHitY) * _loc17_;
               }
            }
         }
         else
         {
            this.myHealth -= _loc3_;
            _loc4_.myDamage = _loc3_;
            if(this.myHealth < this.myHealthMax * 0.5 && !this.myDataRef.bulletEater && !this.myDataRef.headGearResurrect && (!this.noDamage || this.totalFrameDamage > 0))
            {
               _loc16_ = SwainMath.randomNumber(-3,(_loc3_ + this.totalFrameDamage) / 4);
               if(_loc16_ > 0)
               {
                  this.bodySpray += _loc16_;
               }
               _loc16_ = SwainMath.randomNumber(-1,1) / 2;
               if(_loc16_ > 0 && this.bodySpray > 0)
               {
                  this.headSpray += _loc16_;
               }
            }
            if(this.myHealth <= 0 && (!this.noDamage || this.totalFrameDamage > 0))
            {
               if(SwainMath.randomNumber(0,2) == 0 && !this.myDataRef.bulletEater)
               {
                  _loc16_ = Math.floor(SwainMath.randomNumber(-2,_loc3_) / 4);
                  if(_loc16_ > 0)
                  {
                     this.bodyDamage += _loc16_;
                  }
               }
               if(this.bodyDamage > 0)
               {
                  this.splatterCharacter(this.bodyDamage,this.myBlood,inAttacker._x > this._x,this._x,this._y - 70,false);
               }
            }
            else if(!inRangeGood && !this.myDataRef.bulletEater && !this.noDamage)
            {
               _loc4_.myType = "fleck_" + this.myBlood;
               _loc4_.myVariant = SwainMath.randomNumber(1,5);
            }
         }
         if(!this.noDamage && inWeapon.myType != "unarmed")
         {
            if(_loc3_ < 10)
            {
               this._parent.createEffect(inHitX,inHitY,"blood" + String(SwainMath.randomNumber(1,3)) + "_" + this.myBlood,60,110,SwainMath.calculate_rotation(inHitX,inHitY,inAttacker._x,inAttacker._y - this.myDataRef.myShootHeight * (this._yscale / 100)));
            }
            else
            {
               this._parent.createEffect(inHitX,inHitY,"blood" + String(SwainMath.randomNumber(4,6)) + "_" + this.myBlood,60,110,SwainMath.calculate_rotation(inHitX,inHitY,inAttacker._x,inAttacker._y - this.myDataRef.myShootHeight * (this._yscale / 100)));
            }
            var _loc8_ = 0;
            while(_loc8_ < SwainMath.randomNumber(2,_loc3_ / 3))
            {
               inAttacker.makeSparks(inHitX,inHitY,this._y,"drops_" + this.myDataRef.myBlood);
               _loc8_ = _loc8_ + 1;
            }
         }
         if((this.myDataRef.bulletEater || this.myDataRef.amZombie || this.myDataRef.headGearResurrect) && !this.noDamage)
         {
            if(SwainMath.randomNumber(1,_loc3_ / 4) >= 4 & SwainMath.randomNumber(0,2) != 0)
            {
               this.splatterCharacter(_loc3_ / 5,this.myBlood,inAttacker._x > this._x,inHitX,inHitY,false);
            }
            if(_loc4_.myType.substr(0,4) != "hilt" && _loc4_.myType.substr(0,5) != "punch" && _loc4_.myType.substr(0,5) != "blunt" && _loc4_.myType.substr(0,5) != "blade")
            {
               if(SwainMath.randomNumber(0,1) == 0)
               {
                  _loc4_.myType = "bullet_" + this.myBlood;
                  _loc4_.myVariant = SwainMath.randomNumber(1,5);
               }
               else if(SwainMath.randomNumber(0,1) == 0)
               {
                  _loc4_.myType = "fleck_" + this.myBlood;
                  _loc4_.myVariant = SwainMath.randomNumber(1,5);
               }
               else
               {
                  _loc4_.myType = "scratch_" + this.myBlood;
                  _loc4_.myVariant = SwainMath.randomNumber(1,3);
               }
            }
            if(_loc12_)
            {
               if(this.myHealth < this.myHealthMax / 1.7 && (!this.myDataRef.fastDeteriorate && SwainMath.randomNumber((- this.myHealthMax) / 9,_loc3_) > 0 || this.myDataRef.fastDeteriorate && SwainMath.randomNumber((- this.myHealthMax) / 20,_loc3_) > 0))
               {
                  this.headDamage = this.headDamage + 1;
               }
               else if(this.myDataRef.headGearResurrect && this.myHealth <= 0)
               {
                  this.headDamage = this.headDamage + 1;
               }
               if(SwainMath.randomNumber(0,this.myHealthMax / 50) == 0)
               {
                  this.headSpray = this.headSpray + 1;
               }
            }
            else
            {
               if(this.myHealth < this.myHealthMax / 1.7 && SwainMath.randomNumber((- this.myHealthMax) / 9,_loc3_) > 0)
               {
                  this.bodyDamage = this.bodyDamage + 1;
               }
               if(SwainMath.randomNumber(0,this.myHealthMax / 50) == 0)
               {
                  this.bodySpray = this.bodySpray + 1;
               }
            }
         }
      }
      var _loc15_ = false;
      if(!_loc12_ && this.myDataRef.myShirt[0].destructible)
      {
         if(this.myDataRef.myShirt[0].myIntegrity > 0)
         {
            this.myDataRef.myShirt[0].myIntegrity -= 0.5;
            if(this.myDataRef.myShirt[0].myIntegrity == Math.floor(this.myDataRef.myShirt[0].myIntegrity))
            {
               _loc15_ = true;
            }
         }
         if(this.myDataRef.myShirt[0].myIntegrity <= 0)
         {
            this.myDataRef.myShirt[0] = undefined;
            this.myBodyArmor = 0;
         }
      }
      if(_loc12_ && this.myDataRef.myHat[0].destructible)
      {
         if(this.myDataRef.myHat[0].myIntegrity > 0)
         {
            this.myDataRef.myHat[0].myIntegrity -= 0.5;
            if(this.myDataRef.myHat[0].myIntegrity == Math.floor(this.myDataRef.myHat[0].myIntegrity))
            {
               _loc15_ = true;
            }
         }
         if(this.myDataRef.myHat[0].myIntegrity <= 0)
         {
            this.myDataRef.myHat[0] = undefined;
            this.myHeadArmor = 0;
         }
      }
      if(_loc15_)
      {
         var _loc7_ = 0;
         while(_loc7_ < SwainMath.randomNumber(1,2))
         {
            MadWorld.thisWorld.createParticle("metal" + SwainMath.randomNumber(1,6),"metal",inHitX,inHitY,SwainMath.randomNumber(-20,20),SwainMath.randomNumber(-20,0),SwainMath.randomNumber(-179,179),SwainMath.randomNumber(-4,4),0.5,this._y,100,SwainMath.randomNumber(50,80),false,90,null);
            _loc7_ = _loc7_ + 1;
         }
      }
      if(_loc3_ <= 0)
      {
         if(inWeapon.melee)
         {
            if(inWeapon.myDamageType != "punch")
            {
               this.playSound("blockmelee");
            }
            else
            {
               this.playSound("blockmelee");
            }
         }
         else if(!_loc12_ && this.myDataRef.myShirt[0].destructible || _loc12_ && this.myDataRef.myHat[0].destructible)
         {
            this.playSound("clang");
         }
         else
         {
            this.playSound("ricochet");
         }
      }
      else
      {
         if(inWeapon.myDamageType == "blade")
         {
            this.playSound("slash");
         }
         if(inWeapon.myDamageType == "blunt" || inWeapon.myDamageType == "punch")
         {
            this.playSound("blunt");
         }
      }
      if(this.myHealth <= 0)
      {
         if((this.headDamage >= 2 || this.bodyDamage >= 3) && !this.amInjured)
         {
            if(_loc19_ < this.headDamage || _loc20_ < this.bodyDamage)
            {
               this.playSound("injury");
               this.amInjured = true;
            }
         }
      }
      if(this.headSpray >= 4)
      {
         this.headSpray = 4;
      }
      if(this.bodySpray >= 4)
      {
         this.bodySpray = 4;
      }
      if(this.headDamage >= 4)
      {
         this.headDamage = 4;
         this.mySprite.myHead.myHat._visible = false;
         this.mySprite.myHead.myHat2._visible = false;
         this.mySprite.myHead.myMouth._visible = false;
         this.mySprite.myHead.myMask._visible = false;
      }
      if(this.bodyDamage >= 4)
      {
         this.bodyDamage = 4;
      }
      if(this.headDamage > 3 && !this.myDataRef.bulletEater)
      {
         MadnessCharacter.clearWounds(this,"head");
      }
      if(this.bodyDamage > 3 && !this.myDataRef.bulletEater)
      {
         MadnessCharacter.clearWounds(this,"body");
      }
      this.myDataRef.headSpray = this.headSpray;
      this.myDataRef.bodySpray = this.bodySpray;

      // 23/11/2026 dyzqy: ONLY gotoAndStop when the frame is different. No need to do it everytime. Using the cached values as well.
      //                   Added variables used to check if the frame is different before doing heavy function.
      //                   The variables also include the value from the commented loops. Doing that multiple times a frame is unnecessary.
      var headFrame = 1 + this.headDamage * 5 + this.headSpray;
      var bodyFrame = 1 + this.bodyDamage * 5 + this.bodySpray;
      // 23//11/2026 dyzqy: Fixed caching(thought I was in adjust sprite)
      var dmgHeadSprite = this.mySprite.myHead.myPart.headSprite;
      var dmgBodySprite = this.mySprite.myBody.myPart.bodySprite;

      if(dmgHeadSprite._currentframe != headFrame)
         dmgHeadSprite.gotoAndStop(headFrame);

      if(dmgBodySprite._currentframe != bodyFrame)
         dmgBodySprite.gotoAndStop(bodyFrame);

      // _loc7_ = 0;
      // while(_loc7_ < this.headSpray)
      // {
      //    this.mySprite.myHead.headSprite.nextFrame();
      //    _loc7_ = _loc7_ + 1;
      // }
      // _loc7_ = 0;
      // while(_loc7_ < this.bodySpray)
      // {
      //    this.mySprite.myBody.bodySprite.nextFrame();
      //    _loc7_ = _loc7_ + 1;
      // }

      if(this.myStatus != "restrained" && _loc3_ > 0 && this.myHealth > 0 && this.rofTimer > 5 && !this.myDataRef.bulletEater && !(this.myDataRef.amZombie && this.totalFrameDamage + _loc3_ < this.myHealthMax / 20 && !inWeapon.melee) && this.myStatus != "knockback" && !MadnessDataFile.havePerk("perkStunProof2",this.myDataRef) && !(MadnessDataFile.havePerk("perkStunProof1",this.myDataRef) && _loc3_ < 20))
      {
         // 23/11/2026 dyzqy: Commented out the unnecessary gotoAndStop. Why are we even doing it in the first place??
         // this.mySprite.gotoAndStop("idle");
         this.myStatus = "stun" + SwainMath.randomNumber(1,7);
         this.mySprite.gotoAndStop(this.myStatus);
      }
      if(this.myHealth > 0 && inAttacker.myStatus.substr(0,10) == "melee_dash" && (this.myDataRef.weakToDash || MadnessDataFile.havePerk("perkStunDash1",inAttacker.myDataRef) && inAttacker.myDataRef.myScale >= this.myDataRef.myScale) && this.myStatus != "knockback")
      {
         // 23/11/2026 dyzqy: Commented out the unnecessary gotoAndStop. Why are we even doing it in the first place??
         // this.mySprite.gotoAndStop("idle");
         this.myStatus = "stun_dash";
         this.mySprite.gotoAndStop(this.myStatus);
      }
      if(inWeapon.melee && this.meleeHealth > 0)
      {
         this.meleeHealthHit(inAttacker,inWeapon);
      }
      if(this.myDataRef.amZombie && _loc3_ > 0)
      {
         if(SwainMath.randomNumber(Math.ceil(_loc3_ / 3),10) == 10 || inAttacker.myStatus.substr(0,10) == "melee_dash")
         {
            this.dropGun();
         }
      }
      MadnessCharacter.checkWounds(this);
      if(this.myRoster == MadnessRoster.playerRoster)
      {
         _root.gameMenu.refreshPics();
      }
      if(this.myDataRef.amSpecial && this.myHealth > 0 && _loc3_ > 0 && this.myStatus != "restrained" && this.myTactics < this.myTacticsMax)
      {
         this.myTactics = this.myTacticsMax;
         this.tacTimer = 0;
      }
      this.totalFrameDamage += _loc3_;
      if(this.myStatus == "dead" && this.mySpeedRight != 0)
      {
         this.mySpeedRight *= 1.3;
      }
      this.triggerBossFlee(_loc3_);
      if((this.myDataRef.headGearResurrect || this.myDataRef.amZombie) && this.headDamage >= 4)
      {
         this.myHealth = 0;
      }
      if(this.myHealth <= 0 && !this.noDamage)
      {
         this.noDamage = true;
         if(this.myDataRef.noHands && this.headDamage < 4 && this.bodyDamage < 4)
         {
            this.myDataRef.healMeMinor();
            this.refreshStats();
            this.noDamage = false;
            this.applyKnockback(inAttacker,5,false);
            this.myDataRef.noDodge = false;
         }
         else if(this.myDataRef.headGearResurrect && this.headDamage < 4)
         {
            this.resurrectionDeath(inAttacker);
         }
         else if(_loc12_)
         {
            if(SwainMath.randomNumber(-2,Math.floor(this.totalFrameDamage / 7)) <= 0 && this.mySubStatus.substr(0,4) != "_fly" && this.myStatus != "knockback")
            {
               this.mySpeedRight = 0;
               if(SwainMath.randomNumber(0,4) == 0 && this.headDamage <= 2 && this.mySubStatus.substr(0,8) != "_stagger")
               {
                  this.mySubStatus = "_stagger_head" + SwainMath.randomNumber(1,2);
                  this.noDamage = false;
               }
               else
               {
                  var _loc14_ = this._parent.myRooms[0];
                  var _loc13_ = this._parent.myRooms[this._parent.myRooms.length - 1];
                  if(this._x < _loc14_.myDL._x + (_loc14_.myUL._x - _loc14_.myDL._x) * ((this._y - _loc14_.myUL._y) / (_loc14_.myDL._y - _loc14_.myUL._y)) + 60 && inAttacker._x > this._x && this.isFacingRight || this._x > _loc13_.myUR._x + (_loc13_.myDR._x - _loc13_.myUR._x) * ((this._y - _loc13_.myUR._y) / (_loc13_.myDR._y - _loc13_.myUR._y)) - 60 && inAttacker._x < this._x && !this.isFacingRight)
                  {
                     this.mySubStatus = "_wall1";
                  }
                  else
                  {
                     this.mySubStatus = "_head" + SwainMath.randomNumber(1,4);
                  }
               }
            }
            else
            {
               if(!this.enemyInFront(inAttacker) && this.myStatus != "knockback")
               {
                  this.mySubStatus = "_trip1";
               }
               else
               {
                  this.mySubStatus = "_fly" + SwainMath.randomNumber(3,4);
               }
               if(inAttacker._x > this._x)
               {
                  this.mySpeedRight -= 2 + SwainMath.randomNumber(this.totalFrameDamage / 15,this.totalFrameDamage / 9);
               }
               else
               {
                  this.mySpeedRight += 2 + SwainMath.randomNumber(this.totalFrameDamage / 15,this.totalFrameDamage / 9);
               }
            }
         }
         else if(this.mySubStatus.substr(0,8) != "_stagger" || this.bodyDamage > 0)
         {
            if(SwainMath.randomNumber(-2,Math.ceil(this.totalFrameDamage / 7)) <= 0 && this.bodyDamage == 0 && this.mySubStatus.substr(0,4) != "_fly" && this.myStatus != "knockback")
            {
               this.mySpeedRight = 0;
               if(SwainMath.randomNumber(0,2) > 0)
               {
                  this.mySubStatus = "_body" + SwainMath.randomNumber(1,4);
               }
               else
               {
                  this.mySubStatus = "_stagger_body" + SwainMath.randomNumber(1,4);
                  this.noDamage = false;
               }
            }
            else
            {
               if(this._y - inHitY <= 25)
               {
                  if(this.enemyInFront(inAttacker))
                  {
                     this.mySubStatus = "_trip1";
                  }
                  else
                  {
                     this.mySubStatus = "_fly" + SwainMath.randomNumber(3,4);
                  }
               }
               else
               {
                  _loc14_ = this._parent.myRooms[0];
                  _loc13_ = this._parent.myRooms[this._parent.myRooms.length - 1];
                  if(this._x < _loc14_.myDL._x + (_loc14_.myUL._x - _loc14_.myDL._x) * ((this._y - _loc14_.myUL._y) / (_loc14_.myDL._y - _loc14_.myUL._y)) + 120 && inAttacker._x > this._x && this.isFacingRight || this._x > _loc13_.myUR._x + (_loc13_.myDR._x - _loc13_.myUR._x) * ((this._y - _loc13_.myUR._y) / (_loc13_.myDR._y - _loc13_.myUR._y)) - 120 && inAttacker._x < this._x && !this.isFacingRight)
                  {
                     this.mySubStatus = "_wall2";
                  }
                  else
                  {
                     this.mySubStatus = "_fly" + SwainMath.randomNumber(1,2);
                  }
               }
               if(inAttacker._x > this._x)
               {
                  this.mySpeedRight -= 3 + SwainMath.randomNumber(this.totalFrameDamage / 13,this.totalFrameDamage / 8);
               }
               else
               {
                  this.mySpeedRight += 3 + SwainMath.randomNumber(this.totalFrameDamage / 13,this.totalFrameDamage / 8);
               }
            }
         }
         if(this.myHealth <= 0)
         {
            this.myStatus = "idle";
         }
         this.applyDeath();
      }
   }
   static function clearWounds(inChar, inCategory)
   {
      var _loc1_ = new Number();
      if(inCategory == "head")
      {
         while(inChar.mySprite.myHead.myPart["wound" + String(_loc1_)] != undefined)
         {
            inChar.mySprite.myHead.myPart["wound" + String(_loc1_)].removeMovieClip();
            _loc1_ = _loc1_ + 1;
         }
      }
      else
      {
         while(inChar.mySprite.myBody.myPart["wound" + String(_loc1_)] != undefined)
         {
            inChar.mySprite.myBody.myPart["wound" + String(_loc1_)].removeMovieClip();
            _loc1_ = _loc1_ + 1;
         }
      }
   }
   static function checkWounds(inChar)
   {
      var _loc2_ = 0;
      while(_loc2_ < inChar.myDataRef.bodyWounds.length)
      {
         // 28/11/2026 dyzqy: Caching the same call, and limiting useless gotoAndStop calls
         if(inChar.mySprite.myBody.myPart["wound" + String(_loc2_)] == undefined)
         {
            var _loc3_ = inChar.mySprite.myBody.myPart.attachMovie("madness_wound","wound" + String(_loc2_),inChar.mySprite.myBody.myPart.getNextHighestDepth());
            var _loc4_ = inChar.myDataRef.bodyWounds[_loc2_];
            _loc3_._x = _loc4_.myX;
            _loc3_._y = _loc4_.myY;
            _loc3_._rotation = _loc4_.myRotation;
            _loc3_.gotoAndStop(_loc4_.myType);
            _loc3_.myWound.gotoAndStop(_loc4_.myVariant);
            _loc3_._xscale *= _loc4_.myScale;
            _loc3_._yscale *= _loc4_.myScale;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(inChar.headDamage <= 3)
      {
         _loc2_ = 0;
         while(_loc2_ < inChar.myDataRef.headWounds.length)
         {
            if(inChar.mySprite.myHead.myPart["wound" + String(_loc2_)] == undefined)
            {
               var _loc3_ = inChar.mySprite.myHead.myPart.attachMovie("madness_wound","wound" + String(_loc2_),inChar.mySprite.myHead.myPart.getNextHighestDepth());
               var _loc4_ = inChar.myDataRef.headWounds[_loc2_];
               _loc3_._x = _loc4_.myX;
               _loc3_._y = _loc4_.myY;
               _loc3_._rotation = _loc4_.myRotation;
               _loc3_.gotoAndStop(_loc4_.myType);
               _loc3_.myWound.gotoAndStop(_loc4_.myVariant);
               _loc3_._xscale *= _loc4_.myScale;
               _loc3_._yscale *= _loc4_.myScale;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function checkAttackHit(inMeleeDir, inMeleeType, inWeapon)
   {
      this.bulletCheckDistance = SwainMath.randomNumber(3, 7);
      var _loc6_ = undefined;
      var _loc22_ = undefined;
      var _loc21_ = undefined;
      var _loc9_ = new Number();
      this.targetsHit = new Array();
      this.targetsTac = new Array();
      this.myBlasts = new Array();
      var _loc2_ = inWeapon;
      // 28/11/2026 dyzqy: Commented out useless(?) line
      //            (TODO) See if this breaks anything
      // MadnessCharacter.adjustSprite(this);
      var _loc26_ = _loc2_.myShots;

      // 21/11/2026 dyzqy: Compacted this if statement since everything counts(it hurts seeing stuff like this existing in the code)
      //            (TODO) technically can make the statement(latter part) itself into the int, since if it is true it is 1, if false it is 0
      //                   buuuuut we can do that later, I still wanna have my sanity after all :)
      if(_loc2_.myCat == "shotgun")
      {
         if(MadnessDataFile.havePerk("perkShotgunShots1",this.myDataRef)) _loc26_ = _loc26_ + 1;
         if(MadnessDataFile.havePerk("perkShotgunShots2",this.myDataRef)) _loc26_ = _loc26_ + 1;
      }

      var _loc23_ = 0;
      while(_loc23_ < _loc26_)
      {
         if(!_loc2_.melee)
         {
            this.bulletRotation = SwainMath.randomNumber((- _loc2_.mySpread) * 100,_loc2_.mySpread * 100) / 100;
            this.bulletRotation += this.myAimAI;
         }
         else
         {
            this.bulletRotation = SwainMath.randomNumber(-600,600) / 100;
         }
         if(this.aimTimer == 0)
         {
            this.bulletRotation = 0;
         }
         if(this.mySpeedRight == 0 && this.mySpeedDown == 0 && (_loc2_.myCat == "pistol" || _loc2_.myCat == "revolver"))
         {
            if(MadnessDataFile.havePerk("perkPistolAccuracy2",this.myDataRef))
            {
               this.bulletRotation *= 0.3;
            }
            else if(MadnessDataFile.havePerk("perkPistolAccuracy1",this.myDataRef))
            {
               this.bulletRotation *= 0.6;
            }
         }
         var _loc7_ = new Number();
         // 25/11/2026 dyzqy: Else if instead of if
         if(_loc2_.myCat == "smg")
         {
            this.bulletRotation *= this.smgAimTimer;
            if(MadnessDataFile.havePerk("perkSMGRange",this.myDataRef))
            {
               _loc7_ += 40;
            }
         }
         else if(_loc2_.myCat == "rifle")
         {
            if(MadnessDataFile.havePerk("perkRifleAccuracy",this.myDataRef) && this.mySpeedRight == 0 && this.mySpeedDown == 0)
            {
               this.bulletRotation *= 0.3;
            }
            if(MadnessDataFile.havePerk("perkRifleRange1",this.myDataRef))
            {
               _loc7_ += 30;
            }
            if(MadnessDataFile.havePerk("perkRifleRange2",this.myDataRef))
            {
               _loc7_ += 30;
            }
         }
         // 12/12/2026 dyzqy: Replace Object with a static var!
         if(_loc2_.melee || this.myDataRef.myWeapons[this.myWeapon].melee)
         {
            if(!this.isFacingRight)
            {
               this.targetX = this._x + 10;
            }
            else
            {
               this.targetX = this._x - 10;
            }
            this.targetY = this._y - this.myDataRef.myShootHeight * (this._yscale / 100);
         }
         else
         {
            MadnessCharacter.point.x = 0;
            MadnessCharacter.point.y = 0;
            if(this.myAimX >= this._x)
            {
               this.mySprite.handShoot_front.myGun.myShootPoint.localToGlobal(MadnessCharacter.point);
            }
            if(this.myAimX <= this._x)
            {
               this.mySprite.handShoot_back.myGun.myShootPoint.localToGlobal(MadnessCharacter.point);
            }
            this._parent.globalToLocal(MadnessCharacter.point);
            this.targetX = MadnessCharacter.point.x;
            this.targetY = MadnessCharacter.point.y;
         }
         var _loc16_ = 1;
         if(inMeleeDir == "")
         {
            _loc22_ = 700;
            _loc21_ = 400;
         }
         else
         {
            _loc22_ = _loc2_.myRange * this.myDataRef.myScale;
            _loc21_ = 100;
         }
         if(inMeleeDir == "verylow")
         {
            this.myAimX = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,170,_loc2_.myRange * this.myDataRef.myScale,"x");
            this.myAimY = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,100,_loc2_.myRange * this.myDataRef.myScale,"y");
         }
         else if(inMeleeDir == "low" || this.myDataRef.myScale > 1 && _loc2_.melee)
         {
            this.myAimX = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,80 + 30 * this.myDataRef.myScale,_loc2_.myRange * this.myDataRef.myScale,"x");
            this.myAimY = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,100,_loc2_.myRange * this.myDataRef.myScale,"y");
         }
         else if(inMeleeDir == "mid")
         {
            this.myAimX = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,90,_loc2_.myRange * this.myDataRef.myScale,"x");
            this.myAimY = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,90,_loc2_.myRange * this.myDataRef.myScale,"y");
         }
         else if(inMeleeDir == "high")
         {
            this.myAimX = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,80,_loc2_.myRange * this.myDataRef.myScale,"x");
            this.myAimY = SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,80,_loc2_.myRange * this.myDataRef.myScale,"y");
         }
         if(inMeleeDir != "" && !this.isFacingRight)
         {
            this.myAimX = this._x - (this.myAimX - this._x);
         }
         if(this.myAimX > this._x && this.myAimX < this.targetX || this.myAimX < this._x && this.myAimX > this.targetX)
         {
            this.advanceX = SwainMath.get_position(this.targetX,this.targetY,this.bulletRotation + SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight,this.myAimX,this.myAimY),this.bulletCheckDistance,"x") - this.targetX;
            this.advanceY = SwainMath.get_position(this.targetX,this.targetY,this.bulletRotation + SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight,this.myAimX,this.myAimY),this.bulletCheckDistance,"y") - this.targetY;
         }
         else
         {
            this.advanceX = SwainMath.get_position(this.targetX,this.targetY,this.bulletRotation + SwainMath.calculate_rotation(this.targetX,this.targetY,this.myAimX,this.myAimY),this.bulletCheckDistance,"x") - this.targetX;
            this.advanceY = SwainMath.get_position(this.targetX,this.targetY,this.bulletRotation + SwainMath.calculate_rotation(this.targetX,this.targetY,this.myAimX,this.myAimY),this.bulletCheckDistance,"y") - this.targetY;
         }
         // 08/12/2026 dyzqy: Instead of looping, just add it normally and do multiplication.
         this.targetX += this.advanceX * 5;
         this.targetY += this.advanceY * 5;

         _loc6_ = false;
         var _loc19_ = 75;
         var _loc5_ = undefined;

         // 25/11/2026 dyzqy: Check for the available characters beforehand. Skip ones behind you, in your faction, and some other conditions?
         var candidates = [];
         var i = 0;
         while(i < MadnessCharacter.allRosters.length)
         {
            var roster = MadnessCharacter.allRosters[i];
            if(roster.teamFaction != this.myFaction)
            {
               var members = roster.myActiveMembers;
               var j = 0;
               while(j < members.length)
               {
                  var entity = members[j].mySprite;
                  // 26/11/2026 dyzqy: TODO: Check if this can be optimized further.
                  if(entity.myFaction != this.myFaction && entity._x != undefined && !entity.amDodging && entity.myStatus != "recover" && (entity.amPlayer || this.aimTimer == -1))
                  {
                     if(this._x < entity._x && this.myAimX >= this._x || this._x > entity._x && this.myAimX <= this._x)
                     {
                        if(!_loc2_.melee || _loc2_.melee && this.inMeleeRange(entity))
                        {
                           if(!entity.deadMan && entity.myStatus.substr(0,3) != "use" && entity.myStatus != "knockback")
                           {
                              candidates.push(entity);
                           }
                        }
                     }
                  }
                  j++;
               }
            }
            i++;
         }

         // 22/12/2026 dyzqy: Now checkig for hitTest false before doing hitTest true!!
         while(!_loc6_ && this.targetX < this._x + _loc22_ && this.targetX > this._x - _loc22_ && this.targetY < this._y + _loc21_ && this.targetY > - _loc21_)
         {
            // 08/12/2026 dyzqy: Before doing the expensive hitTest, see if the random number generated is good to go through.
            if(SwainMath.randomNumber(0,_loc2_.mySpread / 2) == 0 && this._parent.bulletWallHit(this.targetX,this.targetY + _loc19_ + SwainMath.randomNumber(-5,5)))
            {
               if(!inWeapon.melee)
               {
                  MadnessCharacter.point.x = this.targetX;
                  MadnessCharacter.point.y = this.targetY;
                  this._parent.localToGlobal(MadnessCharacter.point);
                  var _loc14_ = undefined;
                  _loc14_ = 0;
                  while(_loc14_ < MadnessDoors.allDoors.length)
                  {
                     // 26/11/2026 dyzqy: TODO: Improve the performance on this
                     if(MadnessDoors.allDoors[_loc14_].noBullet.hitTest(MadnessCharacter.point.x,MadnessCharacter.point.y,false) && MadnessDoors.allDoors[_loc14_].noBullet.hitTest(MadnessCharacter.point.x,MadnessCharacter.point.y,true))
                     {
                        break;
                     }
                     _loc14_ = _loc14_ + 1;
                  }
                  if(_loc14_ == MadnessDoors.allDoors.length)
                  {
                     if(_loc2_.myDamageType.substr(0,6) == "bullet")
                     {
                        this._parent.createSplat(this.targetX,this.targetY,"bullet_" + SwainMath.randomNumber(1,3),SwainMath.calculate_rotation(this._x,this._y,this.targetX,this.targetY));
                     }
                     else
                     {
                        this._parent.createSplat(this.targetX,this.targetY,_loc2_.myDamageType,SwainMath.calculate_rotation(this._x,this._y,this.targetX,this.targetY));
                     }
                  }
               }
               else if(this.myDataRef.myWeapons[this.myWeapon] != undefined)
               {
                  this.playSound("blockmelee");
                  this.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
               }
               var _loc13_ = 0;
               while(_loc13_ < SwainMath.randomNumber(2,this.myDataRef.myWeapons[this.myWeapon].myDamage / 5))
               {
                  this.makeSparks(this.targetX,this.targetY,this.targetY + _loc19_,"sparks");
                  _loc13_ = _loc13_ + 1;
               }
               this.targetX -= this.advanceX;
               this.targetY -= this.advanceY;
               _loc6_ = true;
               break;
            }
            if(this._parent.bulletFloorHit(this.targetX,this.targetY))
            {
               this.targetX -= this.advanceX;
               this.targetY -= this.advanceY;
               _loc6_ = true;
               break;
            }
            if(SwainMath.randomNumber(0,2) > 0 && !_loc2_.melee && _loc2_ != undefined)
            {
               var _loc4_ = undefined;
               var _loc11_ = 0;
               while(_loc11_ < MadnessObstacle.allObstacles.length)
               {
                  _loc4_ = MadnessObstacle.allObstacles[_loc11_];
                  if(!_loc4_.destroyed && _loc4_.inUse && _loc4_.inUse.myRoster != this.myRoster)
                  {
                     if(_loc4_.inUse.rofTimer >= _loc4_.inUse.myDataRef.myWeapons[_loc4_.inUse.myWeapon].myROF)
                     {
                        if(_loc4_.myHit.hitTest(this.targetX + this._parent._x,this.targetY + this._parent._y))
                        {
                           _loc4_.hurtMe(_loc2_.myDamage);
                           _loc4_.createSplat(this.targetX - _loc4_._x,this.targetY - _loc4_._y,"bullet_" + SwainMath.randomNumber(1,3),SwainMath.randomNumber(1,5),SwainMath.calculate_rotation(this._x,this._y,this.targetX,this.targetY));
                           _loc13_ = 0;
                           while(_loc13_ < SwainMath.randomNumber(2,this.myDataRef.myWeapons[this.myWeapon].myDamage / 5))
                           {
                              this.makeSparks(this.targetX,this.targetY,_loc4_._y,"sparks");
                              _loc13_ = _loc13_ + 1;
                           }
                           _loc6_ = true;
                           break;
                        }
                     }
                  }
                  _loc11_ = _loc11_ + 1;
               }
            }
            var _loc12_ = false;
            // _loc11_ = 0;

            _loc13_ = 0;
            while(_loc13_ < candidates.length)
            {
               this.targetEnemy = candidates[_loc13_];
               var _loc8_ = undefined;
               _loc8_ = 0;
               while(_loc8_ < this.targetsTac.length)
               {
                  if(this.targetsTac[_loc8_] == this.targetEnemy)
                  {
                     break;
                  }
                  _loc8_ = _loc8_ + 1;
               }
               if(_loc8_ == this.targetsTac.length)
               {
                  if(this._x < this.targetEnemy._x && this.myAimX >= this._x || this._x > this.targetEnemy._x && this.myAimX <= this._x)
                  {
                     if(!_loc2_.melee || _loc2_.melee && this.inMeleeRange(this.targetEnemy))
                     {
                        if(SwainMath.randomNumber(1,this.targetEnemy.myDataRef.myScale) == 1)
                        {
                           // 22/11/2026 dyzqy: Fixed width calculations
                           if(this.targetX < this.targetEnemy._x + this.targetEnemy.myHeight * (this.targetEnemy._yscale / 100) * 0.5 && this.targetX > this.targetEnemy._x - this.targetEnemy.myHeight * (this.targetEnemy._yscale / 100) * 0.5)
                           {
                              if(this.targetY < this.targetEnemy._y && this.targetY > this.targetEnemy._y - this.targetEnemy.myHeight * (this.targetEnemy._yscale / 100))
                              {
                                 _loc12_ = false;
                                 MadnessCharacter.point.x = this.targetX;
                                 MadnessCharacter.point.y = this.targetY;
                                 this._parent.localToGlobal(MadnessCharacter.point);
                                 if((this.targetEnemy.headDamage <= 3 || this.targetEnemy.myDataRef.bulletEater) && (this.targetEnemy.mySprite.myHead.myHit.hitTest(MadnessCharacter.point.x,MadnessCharacter.point.y,false) && (_loc12_ = this.targetEnemy.mySprite.myHead.myHit.hitTest(MadnessCharacter.point.x,MadnessCharacter.point.y,true))) || (this.targetEnemy.mySprite.myBody.myHit.hitTest(MadnessCharacter.point.x,MadnessCharacter.point.y,false) && this.targetEnemy.mySprite.myBody.myHit.hitTest(MadnessCharacter.point.x,MadnessCharacter.point.y,true)))
                                 {
                                    // 26/11/2026 dyzqy: Commented out! It isn't used at all :thinking:
                                    // var _loc18_ = SwainMath.randomNumber(0,99999);
                                    if(_loc2_.melee)
                                    {
                                       this.intendedX = this.targetEnemy._x;
                                       this.intendedY = this.targetEnemy._y;
                                       this.targetApproach = true;
                                       if(this.isFacingRight)
                                       {
                                          this.intendedX -= _loc2_.myRange * this.myDataRef.myScale - 40;
                                       }
                                       else
                                       {
                                          this.intendedX += _loc2_.myRange * this.myDataRef.myScale - 40;
                                       }
                                    }
                                    _loc5_ = 2;
                                    if(MadnessDataFile.havePerk("perkPistolEffectiveness",this.myDataRef) && (_loc2_.myCat == "pistol" || _loc2_.myCat == "revolver") || MadnessDataFile.havePerk("perkRifleEffectiveness",this.myDataRef) && _loc2_.myCat == "rifle")
                                    {
                                       _loc5_ -= 1;
                                    }
                                    if(_loc2_.upgradeLaser)
                                    {
                                       _loc5_ -= 1;
                                    }
                                    if(_loc2_.upgradeSight)
                                    {
                                       _loc5_ -= 1;
                                    }
                                    if(_loc9_ > _loc2_.myRange * this.myDataRef.myScale + this.myDataRef.modRange + _loc7_)
                                    {
                                       _loc5_ += Math.ceil((_loc9_ - (_loc2_.myRange * this.myDataRef.myScale + this.myDataRef.modRange + _loc7_)) / 45);
                                    }
                                    if(_loc5_ < 0)
                                    {
                                       _loc5_ = 0;
                                    }
                                    if(!this.myDataRef.noRange && this.aimTimer == -1 && !_loc2_.melee && _loc9_ > _loc2_.myRange * this.myDataRef.myScale + this.myDataRef.modRange + _loc7_ && SwainMath.randomNumber(0,_loc5_) > 1)
                                    {
                                       this.targetsTac.push(this.targetEnemy);
                                    }
                                    else
                                    {
                                       if(!this.myDataRef.amZombie && !this.myDataRef.amAbom && this.amBlocking(this.targetEnemy,this,_loc2_) && !((MadnessDataFile.havePerk("perkBlockBreak",this.myDataRef) && MadnessGameSelect.gameMode != "story" || this.myDataRef.autoHit) && _loc2_.melee))
                                       {
                                          if(MadnessDataFile.havePerk("perkBlock2",this.targetEnemy.myDataRef) && !_loc2_.melee)
                                          {
                                             this.targetEnemy.checkAttackHit("","",_loc2_);
                                             this.targetEnemy.deflectBullet(this,this.targetX,this.targetY,_loc2_);
                                             this._parent.makeBullet(this.targetEnemy,this.targetEnemy.myBlasts[0].myRot,this.targetEnemy.myBlasts[0].myLength,this.targetEnemy.myBlasts[0].myX,this.targetEnemy.myBlasts[0].myY,this.targetX,this.targetY,_loc2_.myTracer);
                                          }
                                          else
                                          {
                                             this.targetEnemy.blockBullet(this,this.targetX,this.targetY,_loc2_);
                                          }
                                          if(MadnessDataFile.havePerk("perkMeleeDisarm",this.targetEnemy.myDataRef) && this.targetEnemy.actionTimer < 10 && _loc2_.melee && _loc2_.myType != "unarmed")
                                          {
                                             this.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
                                             this.mySprite.gotoAndStop(this.myStatus);
                                             this.disarmGun();
                                          }
                                          this.targetEnemy.blockReset();
                                          this.targetEnemy.hitTactics(_loc2_,this,true,false,_loc9_ <= _loc2_.myRange * this.myDataRef.myScale + this.myDataRef.modRange + _loc7_);
                                          this.damageMelee(_loc2_);
                                          this.targetEnemy.damageMelee(this.targetEnemy.myDataRef.myWeapons[this.targetEnemy.myWeapon]);
                                          if(this.aimTimer == 0 && this.targetEnemy.myHealth > 0)
                                          {
                                             this.targetEnemy.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
                                             if(this.myTactics <= 0)
                                             {
                                                this.targetEnemy.disarmGun();
                                             }
                                          }
                                          if(this.targetEnemy.myTactics == 0)
                                          {
                                             this.targetEnemy.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
                                          }
                                          if(_loc2_.melee && _loc2_.myDamageType != "punch")
                                          {
                                             this.playSound("blockmelee");
                                          }
                                          else if(_loc2_.myDamageType == "punch")
                                          {
                                             this.playSound("blunt");
                                          }
                                          else
                                          {
                                             this.playSound("ricochet");
                                          }
                                          _loc6_ = true;
                                          break;
                                       }
                                       if(this.myDataRef.weaponStealer && (this.targetEnemy.myStatus != "melee" && this.targetEnemy.rofTimer < 15 || this.targetEnemy.myStatus == "restrained" && SwainMath.randomNumber(0,1) == 0) && this.myDataRef.myWeapons[this.myWeapon] == undefined && this.targetEnemy.myDataRef.myWeapons[this.targetEnemy.myWeapon] != undefined && (this.targetEnemy.myStatus == "restrained" || this.targetEnemy._x > this._x && (this.targetEnemy.isFacingRight && this.targetEnemy.facingOpposite || !this.targetEnemy.isFacingRight && !this.targetEnemy.facingOpposite) || this.targetEnemy._x < this._x && (!this.targetEnemy.isFacingRight && this.targetEnemy.facingOpposite || this.targetEnemy.isFacingRight && !this.targetEnemy.facingOpposite)) && this.myDataRef.myScale == this.targetEnemy.myDataRef.myScale)
                                       {
                                          this.playSound("swish");
                                          if(this.targetEnemy.myDataRef.myWeapons[this.targetEnemy.myWeapon].melee)
                                          {
                                             this.playSound("swapmelee");
                                          }
                                          else if(this.targetEnemy.myDataRef.myWeapons[this.targetEnemy.myWeapon] != undefined)
                                          {
                                             this.playSound("swapgun");
                                          }
                                          this.myDataRef.myWeapons[this.myWeapon] = this.targetEnemy.myDataRef.myWeapons[this.targetEnemy.myWeapon];
                                          this.targetEnemy.myDataRef.myWeapons[this.targetEnemy.myWeapon] = undefined;
                                          if(this.targetEnemy.myStatus != "restrained")
                                          {
                                             this.targetEnemy.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
                                          }
                                          _loc6_ = true;
                                          break;
                                       }
                                       if(this.canGrapple(this.targetEnemy))
                                       {
                                          this.myStatus = "grapple";
                                          this.targetEnemy.myStatus = "restrained";
                                          if(this.myDataRef.amZombie)
                                          {
                                             this.mySubStatus = "_zombie";
                                          }
                                          if(this.myDataRef.amAbom)
                                          {
                                             this.mySubStatus = "_abom";
                                          }
                                          else
                                          {
                                             this.mySubStatus = "_zombie";
                                          }
                                          this.targetEnemy.mySubStatus = this.mySubStatus;
                                          if(this.targetEnemy.amPlayer)
                                          {
                                             this.aimFlash();
                                          }
                                          this.targetEnemy.grappleTimer = this.targetEnemy.grappleTimerMax / 10 * this.myDataRef.myLevel;
                                          this.playSound("land");
                                          this.playSound("swish");
                                          this.myAttackTarget = this.targetEnemy;
                                          this.intendedX = this.targetEnemy._x;
                                          this.intendedY = this.targetEnemy._y + 8;
                                          this.intendedY += SwainMath.randomNumber(-50,50) * 0.1;
                                          if(this.isFacingRight)
                                          {
                                             this.intendedX -= (_loc2_.myRange * this.myDataRef.myScale - 40) * (SwainMath.randomNumber(50,100) * 0.01);
                                          }
                                          else
                                          {
                                             this.intendedX += (_loc2_.myRange * this.myDataRef.myScale - 40) * (SwainMath.randomNumber(50,100) * 0.01);
                                          }
                                          _loc6_ = true;
                                          break;
                                       }
                                       if(!(this.targetEnemy.myStatus != "restrained" && this.aimTimer == -1 && this.targetEnemy.myTactics > 0 && (!this.myDataRef.autoHit || !_loc2_.melee) && !this.myDataRef.amSurprised))
                                       {
                                          var _loc15_ = this.targetEnemy.myHealth > 0;
                                          MadnessCharacter.adjustSprite(this.targetEnemy);
                                          this.targetEnemy.checkDamage(_loc2_,this,this.targetX,this.targetY,_loc9_ <= _loc2_.myRange * this.myDataRef.myScale + this.myDataRef.modRange + _loc7_ || _loc2_.melee || this.myDataRef.autoHit,_loc12_);
                                          if(_loc15_ && this.targetEnemy.myHealth <= 0)
                                          {
                                             MadnessGameSelect.appropriateXP(this.myDataRef,this.targetEnemy.myDataRef,"attack");
                                          }
                                          this.targetsHit.push(this.targetEnemy);
                                          this.damageMelee(_loc2_);
                                          var _loc10_ = 22;
                                          if((MadnessDataFile.havePerk("perkStunDash2",this.myDataRef) || this.myDataRef.knockdownDash) && this.myStatus.substr(0,10) == "melee_dash" || this.myDataRef.myScale > this.targetEnemy.myDataRef.myScale)
                                          {
                                             _loc10_ = 0;
                                          }
                                          else if(MadnessDataFile.havePerk("perkKnockdown2",this.myDataRef) && this.myStatus.substr(0,10) != "melee_dash")
                                          {
                                             _loc10_ = 2;
                                          }
                                          else if(MadnessDataFile.havePerk("perkKnockdown1",this.myDataRef) && this.myStatus.substr(0,10) != "melee_dash")
                                          {
                                             _loc10_ = 6;
                                          }
                                          if(this.aimTimer == 0 || _loc2_.melee && !this.targetEnemy.noDamage && ((_loc2_.myDamageType == "blunt" || _loc2_.myDamageType == "punch") && SwainMath.randomNumber(0,_loc10_) == 0 && this.myDataRef.myScale >= this.targetEnemy.myDataRef.myScale))
                                          {
                                             this.targetEnemy.applyKnockback(this,this.myDataRef.statSTR / 2,false);
                                          }
                                          _loc6_ = true;
                                          break;
                                       }
                                       this.targetEnemy.hitTactics(_loc2_,this,false,false,_loc9_ <= _loc2_.myRange * this.myDataRef.myScale + this.myDataRef.modRange + _loc7_);
                                       this.targetsTac.push(this.targetEnemy);
                                    }
                                 }
                              }
                           }
                        }
                     }
                  }
               }
               // _loc11_ = _loc11_ + 1;
               _loc13_ = _loc13_ + 1;
               // trace("Has done this this many times!" + _loc13_);
            }
            if(_loc6_)
            {
               break;
            }
            if(!_loc6_)
            {
               this.targetX += this.advanceX;
               this.targetY += this.advanceY;
            }
            _loc9_ += this.bulletCheckDistance;
         }
         if(inMeleeDir == "")
         {
            var _loc24_ = new Object();
            this.myBlasts.push(_loc24_);
            this.myBlasts[this.myBlasts.length - 1].myX = this.targetX;
            this.myBlasts[_loc23_].myY = this.targetY;
            this.myBlasts[this.myBlasts.length - 1].myRot = this.bulletRotation;
            this.myBlasts[this.myBlasts.length - 1].myLength = SwainMath.get_distance2(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100) * _loc16_,this.targetX,this.targetY);
         }
         _loc23_ = _loc23_ + 1;
      }
   }
   function checkMeleeHit(hitType, hitHeight)
   {
      var _loc2_ = this.myDataRef.myWeapons[this.myWeapon];
      if(hitType == "unarmed")
      {
         _loc2_ = this.myDataRef.myUnarmed;
      }
      this.checkAttackHit(hitHeight,hitType,_loc2_);
   }
   function clearLockedAction(inAction)
   {
      if(inAction == "execute")
      {
         this.interactTarget._visible = true;
         if(this.isFacingRight)
         {
            this._x += this.mySprite.spawn_player._x + this.mySprite._x;
         }
         else
         {
            this._x -= this.mySprite.spawn_player._x + this.mySprite._x;
         }
         this._y += this.mySprite.spawn_player._y + this.mySprite._y;
      }
      this.myStatus = "idle";
      this.interactType = "";
      this.interactTarget = undefined;
      this.targetLock = false;
   }
   function inputAllowed()
   {
      // 22/11/2026 dyzqy: Units who are actively dying or staggering won't receive AI updates.
      if(this.myHealth <= 0 ||this.myStatus.substr(0,4) == "dead" || this.myStatus.substr(0,5) == "dying" || this.doorLock || this.targetLock || this._parent.characterHold)
      {
         return false;
      }
      return true;
   }
   function amBlocking(inTarget, inAttacker, thisWeapon)
   {
      return inTarget.blocking && (thisWeapon.melee || MadnessDataFile.havePerk("perkBlock1",inTarget.myDataRef)) && ((inTarget.isFacingRight && !inTarget.facingOpposite || !inTarget.isFacingRight && inTarget.facingOpposite) && inTarget._x < inAttacker._x || (!inTarget.isFacingRight && !inTarget.facingOpposite || inTarget.isFacingRight && inTarget.facingOpposite) && inTarget._x > inAttacker._x);
   }
   function blockReset()
   {
      this.actionTimer = 1;
      this.recoilTimer = 14;
      MadnessCharacter.makeSpritePart(this,this.mySprite.handNone_front,"Melee - Block" + String(SwainMath.randomNumber(2,6)));

      // 06/12/2026 dyzqy: Fixed how blocking a melee attacks makes the weapon start flashing.
      var currentWeapon = this.myDataRef.myWeapons[this.myWeapon];
      this.mySprite.handNone_front.myGun.myMelee.gotoAndStop(currentWeapon.myType);
      ItemGenerator.setItemSprite(this.mySprite.handNone_front.myGun.myMelee.mySprite, currentWeapon);
      MadnessCharacter.applyHandSkins(this);
   }
   function blockBullet(inSource, inX, inY, inWeapon)
   {
      var _loc2_ = 0;
      while(_loc2_ < SwainMath.randomNumber(2,5))
      {
         inSource.makeSparks(inX,inY,this._y,"sparks");
         _loc2_ = _loc2_ + 1;
      }
      if(!inWeapon.melee)
      {
         var _loc6_ = undefined;
         if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
         {
            _loc6_ = -1;
         }
         else
         {
            _loc6_ = 1;
         }
         var _loc7_ = SwainMath.randomNumber(-800,800) / 100;
         this._parent.createParticle(inSource.myDataRef.myWeapons[inSource.myWeapon].myCasing,"bullet",inX,inY,SwainMath.randomNumber(-50,-10) / 10 * (- _loc6_),SwainMath.randomNumber(-150,-50) / 10,90 * _loc6_,SwainMath.randomNumber(-900,900) / 10,0.7,this._y + _loc7_,100,this._yscale * _loc6_,true,90);
      }
   }
   function deflectBullet(inSource, inX, inY, inWeapon)
   {
      var _loc2_ = 0;
      while(_loc2_ < SwainMath.randomNumber(2,5))
      {
         inSource.makeSparks(inX,inY,this._y,"sparks");
         _loc2_ = _loc2_ + 1;
      }
   }
   function makeSparks(inX, inY, inFloor, inSparkCat)
   {
      var _loc2_ = undefined;
      if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
      {
         _loc2_ = -1;
      }
      else
      {
         _loc2_ = 1;
      }
      var _loc3_ = SwainMath.randomNumber(-800,800) / 100;
      this._parent.createParticle("spark" + SwainMath.randomNumber(1,2),inSparkCat,inX,inY,SwainMath.randomNumber(-70,-20) / 10 * _loc2_,SwainMath.randomNumber(-200,-50) / 10,SwainMath.randomNumber(-180,180),SwainMath.randomNumber(-900,900) / 10,0.7,inFloor + _loc3_,100,100,false,90);
   }
   function ejectShell()
   {
      var _loc2_ = undefined;
      if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
      {
         _loc2_ = -1;
      }
      else
      {
         _loc2_ = 1;
      }
      var _loc3_ = SwainMath.randomNumber(-800,800) / 100;
      this._parent.createParticle(this.myDataRef.myWeapons[this.myWeapon].myCasing,"casing",this._x + 28 * _loc2_,SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),this.myAimX,this.myAimY),35,"y"),SwainMath.randomNumber(-60,-30) / 10 * _loc2_,SwainMath.randomNumber(-250,-150) / 10,SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),this.myAimX,this.myAimY),SwainMath.randomNumber(-900,900) / 10,0.7,this._y + _loc3_,100,this._yscale * _loc2_,true,90);
   }
   function ejectClip()
   {
      var _loc2_ = undefined;
      if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
      {
         _loc2_ = -1;
      }
      else
      {
         _loc2_ = 1;
      }
      var _loc3_ = SwainMath.randomNumber(0,500) / 100;
      this._parent.createParticle(this.myDataRef.myWeapons[this.myWeapon].myType,"clip",this._x + 27 * _loc2_,SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight,this.myAimX,this.myAimY),35,"y"),SwainMath.randomNumber(-10,10) / 10 * _loc2_,0,SwainMath.randomNumber(-50,50) / 10,SwainMath.randomNumber(-40,40) / 10,0.6,this._y + _loc3_,100,this._yscale * _loc2_,true,90);
   }
   function dropGun()
   {
      if(this.myDataRef.myWeapons[this.myWeapon] != undefined && !this.myDataRef.strongGrip)
      {
         var _loc2_ = undefined;
         if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
         {
            _loc2_ = -1;
         }
         else
         {
            _loc2_ = 1;
         }
         var _loc3_ = SwainMath.randomNumber(-300,300) / 100;
         this._parent.createParticle(this.myDataRef.myWeapons[this.myWeapon].myType,"gun",this._x + 20 * _loc2_,this._y - 40 * this.myDataRef.myScale,SwainMath.randomNumber(-10,10) / 10 * _loc2_ + this.mySpeedRight * SwainMath.randomNumber(50,120) / 100,0,-90 * _loc2_ + SwainMath.randomNumber(-100,100) / 10,SwainMath.randomNumber(-14,14) / 10,0.5,this._y + _loc3_,100,this._yscale * _loc2_,true,90,this.myDataRef.myWeapons[this.myWeapon]);
         if(this.myRoster != MadnessRoster.playerRoster && this.myDataRef.myWeapons[this.myWeapon].myClips > 0)
         {
            if(MadnessGameSelect.myDifficulty == "easy" && MadnessGameSelect.gameMode == "story")
            {
               if(this.myDataRef.myWeapons[this.myWeapon].myClips > 3)
               {
                  this.myDataRef.myWeapons[this.myWeapon].myClips = 3;
               }
            }
            else
            {
               this.myDataRef.myWeapons[this.myWeapon].myClips = 0;
            }
         }
         this.myDataRef.myWeapons[this.myWeapon] = undefined;
      }
   }
   function disarmGun()
   {
      if(this.myDataRef.myWeapons[this.myWeapon] != undefined && !this.myDataRef.strongGrip)
      {
         var _loc2_ = undefined;
         if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
         {
            _loc2_ = -1;
         }
         else
         {
            _loc2_ = 1;
         }
         var _loc3_ = SwainMath.randomNumber(-300,300) / 100;
         this._parent.createParticle(this.myDataRef.myWeapons[this.myWeapon].myType,"gun",this._x + 20 * _loc2_,this._y - 40 * this.myDataRef.myScale,-16 * _loc2_,-20,-90 * _loc2_ + SwainMath.randomNumber(-100,100) / 10,50 * _loc2_,0.5,this._y + _loc3_,100,this._yscale * _loc2_,true,90,this.myDataRef.myWeapons[this.myWeapon]);
         if(this.myRoster != MadnessRoster.playerRoster && this.myDataRef.myWeapons[this.myWeapon].myClips > 0)
         {
            this.myDataRef.myWeapons[this.myWeapon].myClips = 0;
         }
         this.myDataRef.myWeapons[this.myWeapon] = undefined;
      }
   }
   function disarmArmor(inArmor)
   {
      if(inArmor != undefined)
      {
         var _loc2_ = undefined;
         if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
         {
            _loc2_ = -1;
         }
         else
         {
            _loc2_ = 1;
         }
         var _loc4_ = SwainMath.randomNumber(-300,300) / 100;
         this._parent.createParticle(inArmor.myType,"helmet",this._x,this._y - 60 * this.myDataRef.myScale,-6 * _loc2_,-20,-90 * _loc2_ + SwainMath.randomNumber(-100,100) / 10,50 * _loc2_,0.5,this._y + _loc4_,100,this._yscale * _loc2_,true,90,this.myDataRef.myWeapons[this.myWeapon]);
         if(inArmor.myCat == "hat")
         {
            this.myDataRef.myHat[0] = undefined;
         }
         if(inArmor.myCat == "shirt")
         {
            this.myDataRef.myShirt[0] = undefined;
         }
         if(inArmor.myCat == "mask")
         {
            this.myDataRef.myMask[0] = undefined;
         }
         if(inArmor.myCat == "mouth")
         {
            this.myDataRef.myMouth[0] = undefined;
         }
         this.refreshArmor();
      }
   }
   function splatterCharacter(inLevel, inBlood, inDirMod, inX, inY, head)
   {
      var _loc3_ = undefined;
      var _loc12_ = SwainMath.randomNumber(2,2 + inLevel);
      var _loc2_ = undefined;
      if(inDirMod)
      {
         _loc2_ = -1;
      }
      else
      {
         _loc2_ = 1;
      }
      if(inLevel > 4)
      {
         inLevel = 4;
      }
      var _loc7_ = MadnessCharacter.setPerspectiveScale(this._x,this._y,this.myRoom);
      var _loc6_ = SwainMath.randomNumber(10 + 20 * inLevel,30 + 30 * inLevel) / 10 * _loc2_;
      if(this.myDataRef.bulletEater)
      {
         _loc6_ *= 0.2;
      }
      var _loc4_ = 0;
      while(_loc4_ < _loc12_ * 1.5)
      {
         _loc3_ = SwainMath.randomNumber(-800,800) / 100;
         MadWorld.thisWorld.createParticle(inBlood + String(SwainMath.randomNumber(1,3)),"blood",inX + 20 * _loc2_,inY,_loc6_,SwainMath.randomNumber(-10 + inLevel * 2,-5),SwainMath.randomNumber(-180,180),SwainMath.randomNumber(-130,130) / 10,0,this._y + _loc3_,100,_loc7_ * _loc2_,false,90);
         _loc4_ = _loc4_ + 1;
      }
      if(head)
      {
         var _loc11_ = "chunk";
         if(this.myDataRef.amZombie)
         {
            _loc11_ += "_zombie";
         }
         _loc4_ = 0;
         while(_loc4_ < inLevel - 2)
         {
            _loc3_ = SwainMath.randomNumber(-800,800) / 100;
            this._parent.createParticle(inBlood + SwainMath.randomNumber(1,3),_loc11_,inX + 20 * _loc2_,inY,_loc6_,SwainMath.randomNumber(-10 + inLevel * 2,-5),SwainMath.randomNumber(-180,180),SwainMath.randomNumber(-130,130) / 10,0.5,this._y + _loc3_,100,_loc7_ * _loc2_,false,90);
            _loc4_ = _loc4_ + 1;
         }
      }
   }
   static function makeSpritePart(inChar, inContainer, inID)
   {
      // 27/11/2026 dyzqy: TODO: Reordering things and limiting substr calls as much as possible.
      //                   Substr is a really expensive operation, simply because of the garbage it causes.
      //                   Also unnecessary removal and attaching of movieclips
      if(inID == "remove2")
      {
         inContainer.myPart.removeMovieClip();
         inContainer.partSprite._visible = true;
      }
      else if(!(inContainer.myPart != undefined && inContainer.myPart.myID == inID && inID.substr(0,4) == "Part"))
      {
         if(inID.substr(0,4) == "Part")
         {
            inContainer.myPart.removeMovieClip();
            inContainer.attachMovie(inID,"myPart",inContainer.getNextHighestDepth());
            MadnessCharacter.checkWounds(inChar);
            inContainer.stop();
            inContainer.myPart.myID = inID;
            inContainer.myPart.stop();

            // 14/12/2026 dyzqy: Stop the skins from playing if you're not setting them!
            inContainer.myPart.headSprite.stop();
            inContainer.myPart.myHat.stop();
            inContainer.myPart.myHat.inHat.stop();
            inContainer.myPart.myHat2.stop();
            inContainer.myPart.myHat2.inHat.stop();
            inContainer.myPart.myMouth.stop();
            inContainer.myPart.myMask.stop();
            inContainer.myPart.bodySprite.stop();
            inContainer.myPart.myShirt.stop();
            inContainer.myPart.myShirt.inShirt.stop();
            inContainer.myPart.myBackup.stop();
            inContainer.myPart.teamColor.stop();

            inContainer.partSprite._visible = false;
            inContainer.myPart._x = 0;
            inContainer.myPart._y = 0;
            // 14/12/2026 dyzqy: Don't cache anything, they get re-rasterized anyway :/
            // inContainer.myPart.bodySprite.cacheAsBitmap = true;
            // inContainer.myPart.headSprite.cacheAsBitmap = true;
         }
         else if(inID == "remove3")
         {
            inContainer.myGun.removeMovieClip();
            inContainer.myHand._visible = false;
         }
         else if(!(inContainer.myHandSprite != undefined && inContainer.myHandSprite.myID == inID && inID == "character_hand"))
         {
            if(inID == "character_hand")
            {
               inContainer.myHandSprite.removeMovieClip();
               inContainer.attachMovie(inID,"myHandSprite",inContainer.getNextHighestDepth());
               inContainer.stop();
               inContainer.myHandSprite.myID = inID;
               inContainer.myHandSprite.stop();
               inContainer.myHand._visible = false;
               inContainer.myHandSprite._x = 0;
               inContainer.myHandSprite._y = 0;
            }
            else if(inID == "remove")
            {
               inContainer.myGun.removeMovieClip();
               inContainer.myHand._visible = false;
            }
            else if(!(inContainer.myGun != undefined && inContainer.myGun.myID == inID))
            {
               inContainer.myGun.removeMovieClip();
               inContainer.attachMovie(inID,"myGun",inContainer.getNextHighestDepth());
               inContainer.stop();
               inContainer.myGun.myID = inID;
               inContainer.myGun.stop();
               // 11/12/2026 dyzqy: Fixed flashing second hand in menus when holding a 2 handed gun.
               inContainer.myGun.myHand.stop();
               inContainer.myGun.myHand2.stop();
               inContainer.myHand._visible = false;
               inContainer.myHandSprite._visible = false;
               inContainer.myGun._x = - inContainer.myGun.myHand._x;
               inContainer.myGun._y = - inContainer.myGun.myHand._y;
               if(!inChar.myDataRef.noWieldGuns)
               {
                  inContainer.myGun._x += inChar.myDataRef.myWeapons[inChar.myWeapon].xOffset;
                  inContainer.myGun._y += inChar.myDataRef.myWeapons[inChar.myWeapon].yOffset;
               }
            }
         }
      }
   }
   function applySpeed(inSpeedX, inSpeedY)
   {
      if(!this.isFacingRight)
      {
         inSpeedX *= -1;
      }
      this.mySpeedRight = inSpeedX * this.myDataRef.myScale;
      if(inSpeedY != undefined)
      {
         this.mySpeedDown = inSpeedY * this.myDataRef.myScale;
      }
   }
   function applyYMove(inSpeed)
   {
      if(SwainMath.randomNumber(0,1) == 0)
      {
         this.mySpeedDown = inSpeed;
      }
      else
      {
         this.mySpeedDown = - inSpeed;
      }
   }
   function generalStaggerMovement()
   {
      if(SwainMath.randomNumber(0,1) == 0)
      {
         this.applySpeed(SwainMath.randomNumber(-5,-1),SwainMath.randomNumber(-2,2));
      }
      else
      {
         this.applySpeed(SwainMath.randomNumber(1,5),SwainMath.randomNumber(-2,2));
      }
   }
   function enemyInFront(inEnemy)
   {
      return inEnemy._x > this._x && this.isFacingRight || inEnemy._x < this._x && !this.isFacingRight;
   }
   var setSkinsAlready:Boolean = false;
   var bodyBaseFrame:Number;
   var headBaseFrame:Number;
   var hisBodyBaseFrame:Number;
   var hisHeadBaseFrame:Number;
   var handTypeFrame:Number;
   var lastHeadType:String;
   var lastBodyType:String;
   var lastHatType:String;
   var lastShirtType:String;
   var lastMouthType:String;
   var lastBackupType:String;
   var lastBackupWeapon;
   var lastMaskFrame:String;
   var lastMeleeWeapon;
   var lastPartNoneBack:String;
   var lastPartNoneFront:String;
   var lastPartShootBack:String;
   var lastPartShootFront:String;
   var handSpriteFrame:Number;
   var handOpenFrame:Number;
   var handBackOpenFrame:Number;
   var handFrontOpenFrame:Number;
   var hatTypeFrame:Number;
   var shirtTypeFrame:Number;
   var mouthTypeFrame:Number;
   var lastInteractTarget;
   var lastWeapon:Number;
   var lastIsFacingRight:Boolean;
   var lastFacingOpposite:Boolean;
   var lastIsReloading:Boolean;
   var lastBlocking:Boolean;
   var lastStatus:String;
   var lastIsAimingOrFiring:Boolean;
   var lastHeadDamage:Number;
   var lastHeadSpray:Number;
   var lastBodyDamage:Number;
   var lastBodySpray:Number;
   var lastHat:Number;
   var lastMask:Number;
   var lastMouth:Number;
   var lastShirt:Number;
   var lastHatIntegrity:Number;
   var lastShirtIntegrity:Number;
   // 05/12/2026 dyzqy: MASSIVE work right here. Separated the functions cleanly, and running only what needs to be ran.
   //                   Fixes MANY of the problems caused by previous changes, and improves performance significantly!
   static function updateCometics(inChar, headCache, bodyCache)
   {
      // 05/12/2026 dyzqy: Only create head/body parts if myPart isn't already attached.
      if(inChar.mySprite.myHead.myPart == undefined)
      {
         MadnessCharacter.makeSpritePart(inChar,inChar.mySprite.myHead,"Parts - Head");
      }
      if(inChar.mySprite.myBody.myPart == undefined)
      {
         MadnessCharacter.makeSpritePart(inChar,inChar.mySprite.myBody,"Parts - Body");
      }

      // 21/11/2026 dyzqy: Caching sprites paths because AVM1 doesn't know how to do it and calculates it every single time.
      if(headCache == undefined)
      {
         headCache = inChar.mySprite.myHead.myPart;
      }
      if(bodyCache == undefined)
      {
         bodyCache = inChar.mySprite.myBody.myPart;
      }

      // 23/11/2026 dyzqy: Commented out nextFrame, replaced them with just one gotoAndStop
      // var finalValue:Number = inChar.headBaseFrame + Number(headExtraFrame);

      // if(headCache != undefined && inChar.myDataRef.headType != undefined)
      // {
      //    if(inChar.lastHeadType != inChar.myDataRef.headType || inChar.headBaseFrame == undefined)
      //    {
      //       headCache.gotoAndStop(inChar.myDataRef.headType);
      //       if(headCache._currentframe != undefined)
      //       {
      //          // 24/11/2026 dyzqy: Fixed the bug where facing right would have the wrong skins
      //          //                   And also the bugs where entering a room/space won't have your skins equipped
      //          inChar.headBaseFrame = headCache._currentframe;
      //          inChar.lastHeadType = inChar.myDataRef.headType;
      //       }
      //       // 07/12/2026 dyzqy: Set the head sprite frame, because it gets reset the moment you change the animation.
      //       headCache.headSprite.gotoAndStop(1 + inChar.headDamage * 5 + inChar.headSpray);
      //    }
      // }

      // if(bodyCache != undefined && inChar.myDataRef.bodyType != undefined)
      // {
      //    if(inChar.lastBodyType != inChar.myDataRef.bodyType || inChar.bodyBaseFrame == undefined)
      //    {
      //       bodyCache.gotoAndStop(inChar.myDataRef.bodyType);
      //       if(bodyCache._currentframe != undefined)
      //       {
      //          inChar.bodyBaseFrame = bodyCache._currentframe;
      //          inChar.lastBodyType = inChar.myDataRef.bodyType;
      //       }
      //    }
      // }
      // if(!inChar.isFacingRight || inChar.isFacingRight && inChar.myDataRef.myWeapons[inChar.myWeapon].twoHand && (inChar.myAimX <= inChar._x && inChar.isFacingRight || inChar.myAimX >= inChar._x && !inChar.isFacingRight) && inChar.reloadTimer == -1)
      // {
      //    bodyCache.nextFrame();
      // }
      // if(!inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite)
      // {
      //    headCache.nextFrame();
      // }
      // 04/12/2026 dyzqy: Moved out sections that need updates every single frame to its own function
      // var _loc4_ = 0;
      // while(_loc4_ < inChar.headSpray)
      // {
      //    headCache.headSprite.nextFrame();
      //    _loc4_ = _loc4_ + 1;
      // }
      // _loc4_ = 0;
      // while(_loc4_ < inChar.bodySpray)
      // {
      //    bodyCache.bodySprite.nextFrame();
      //    _loc4_ = _loc4_ + 1;
      // }
      if(MadnessGameSelect.gameMode == "arena" && MadnessGameSelect.subGameMode != "zombie" && inChar.myFaction == MadnessRoster.playerRoster.teamFaction && inChar.myDataRef != MadnessRoster.playerRoster.teamLeader)
      {
         bodyCache.teamColor._visible = true;
         // bodyCache.teamColor.gotoAndStop("green");
      }
      else if(bodyCache.teamColor._visible)
      {
         // 24/11/2026 dyqy: There is no need to check this every single frame.
         //                  Only if it is visible do we stop it and make it invisible.
         bodyCache.teamColor._visible = false;
         bodyCache.teamColor.stop();
      }
      // 24/11/2026 dyzqy: Changed the ifs to else ifs. Why are we even using ifs :sob:
      var _loc9_ = undefined;
      if(inChar.myWeapon == 0)
      {
         _loc9_ = 1;
      }
      else if(inChar.myWeapon == 1)
      {
         _loc9_ = 0;
      }
      else if(inChar.myWeapon == 2)
      {
         _loc9_ = 99;
      }
      var backupWeapon = inChar.myDataRef.myWeapons[_loc9_];
      if(backupWeapon == undefined)
      {
         if(bodyCache.myBackup._visible)
         {
            bodyCache.myBackup._visible = false;
         }
         inChar.lastBackupType = undefined;
         inChar.lastBackupWeapon = undefined;
         // 24/11/2026 dyzqy: If the object is not visible, there is no need to update it!
         // bodyCache.myBackup.gotoAndStop("none");
      }
      else
      {
         // if(!bodyCache.myBackup._visible || inChar.lastBackupType != _loc10_.myType)
         // 24/11/2026 dyzqy: Just moved the lines a bit.
         // 24/11/2026 dyzqy: If it isn't visible, then it hasn't been set, if it is visible it has been set, no need to do so again!
         // 05/12/2026 dyzqy: Guard backup gotoAndStop and setItemSprite so they don't re-run when taking blood spray.
         // if(!bodyCache.myBackup._visible || inChar.lastBackupType != backupWeapon.myType)
         // {
         //    bodyCache.myBackup.gotoAndStop(backupWeapon.myType);
         //    inChar.lastBackupType = backupWeapon.myType;
         // }
         // if(inChar.lastBackupWeapon != backupWeapon)
         // {
         //    bodyCache.myBackup.myGun = backupWeapon;
         //    ItemGenerator.setItemSprite(bodyCache.myBackup.mySprite,backupWeapon);
         //    inChar.lastBackupWeapon = backupWeapon;
         // }
         bodyCache.myBackup._visible = true;
      }

      var hatObj = inChar.myDataRef.myHat[inChar.myHat];
      if(inChar.headDamage > 3 || hatObj == undefined)
      {
         headCache.myHat._visible = false;
         headCache.myHat2._visible = false;
      }
      else
      {
         headCache.myHat._visible = true;
         headCache.myHat2._visible = true;
         // 29/11/2026 dyzqy: Implemented this at the end of the function
         // headCache.myHat.gotoAndStop(inChar.myDataRef.myHat[inChar.myHat].myType);
         // headCache.myHat2.gotoAndStop(inChar.myDataRef.myHat[inChar.myHat].myType);
         // headCache.myHat.inHat.gotoAndStop(Math.ceil(inChar.myDataRef.myHat[inChar.myHat].myIntegrity));
         // headCache.myHat2.inHat.gotoAndStop(Math.ceil(inChar.myDataRef.myHat[inChar.myHat].myIntegrity));
         // if(inChar.lastHatType != hatObj.myType || inChar.hatTypeFrame == undefined)
         // {
         //    headCache.myHat.gotoAndStop(hatObj.myType);
         //    headCache.myHat2.gotoAndStop(hatObj.myType);
         //    inChar.hatTypeFrame = headCache.myHat._currentframe;
         //    inChar.lastHatType = hatObj.myType;
         // }
         // else
         // {
         //    if(headCache.myHat._currentframe != inChar.hatTypeFrame)
         //    {
         //       headCache.myHat.gotoAndStop(inChar.hatTypeFrame);
         //    }
         //    if(headCache.myHat2._currentframe != inChar.hatTypeFrame)
         //    {
         //       headCache.myHat2.gotoAndStop(inChar.hatTypeFrame);
         //    }
         // }
         // var hatIntegrity:Number = Math.ceil(hatObj.myIntegrity);
         // if(headCache.myHat.inHat._currentframe != hatIntegrity)
         // {
         //    headCache.myHat.inHat.gotoAndStop(hatIntegrity);
         // }
         // if(headCache.myHat2.inHat._currentframe != hatIntegrity)
         // {
         //    headCache.myHat2.inHat.gotoAndStop(hatIntegrity);
         // }
      }

      if(inChar.headDamage > 3 || inChar.myDataRef.myMask[inChar.myMask] == undefined)
      {
         headCache.myMask._visible = false;
         inChar.lastMaskFrame = undefined;
      }
      else
      {
         headCache.myMask._visible = true;
         // 05/12/2026 dyzqy: Moved out sections that need updates when changed facing direction
      }

      var mouthObj = inChar.myDataRef.myMouth[inChar.myMouth];
      if(inChar.headDamage > 3 || mouthObj == undefined)
      {
         headCache.myMouth._visible = false;
      }
      else
      {
         headCache.myMouth._visible = true;
         // 29/11/2026 dyzqy: Implemented this at the end of the function
         // headCache.myMouth.gotoAndStop(inChar.myDataRef.myMouth[inChar.myMouth].myType);
         // if(inChar.lastMouthType != mouthObj.myType || inChar.mouthTypeFrame == undefined)
         // {
         //    headCache.myMouth.gotoAndStop(mouthObj.myType);
         //    inChar.mouthTypeFrame = headCache.myMouth._currentframe;
         //    inChar.lastMouthType = mouthObj.myType;
         // }
         // else if(headCache.myMouth._currentframe != inChar.mouthTypeFrame)
         // {
         //    headCache.myMouth.gotoAndStop(inChar.mouthTypeFrame);
         // }
      }

      var shirtObj = inChar.myDataRef.myShirt[inChar.myShirt];
      if(shirtObj == undefined)
      {
         bodyCache.myShirt._visible = false;
      }
      else
      {
         bodyCache.myShirt._visible = true;
         // 29/11/2026 dyzqy: Implemented this at the end of the function
         // bodyCache.myShirt.gotoAndStop(inChar.myDataRef.myShirt[inChar.myShirt].myType);
         // bodyCache.myShirt.inShirt.gotoAndStop(Math.ceil(inChar.myDataRef.myShirt[inChar.myShirt].myIntegrity));
         // if(inChar.lastShirtType != shirtObj.myType || inChar.shirtTypeFrame == undefined)
         // {
         //    bodyCache.myShirt.gotoAndStop(shirtObj.myType);
         //    inChar.shirtTypeFrame = bodyCache.myShirt._currentframe;
         //    inChar.lastShirtType = shirtObj.myType;
         // }
         // else if(bodyCache.myShirt._currentframe != inChar.shirtTypeFrame)
         // {
         //    bodyCache.myShirt.gotoAndStop(inChar.shirtTypeFrame);
         // }
         // var shirtIntegrity:Number = Math.ceil(shirtObj.myIntegrity);
         // if(bodyCache.myShirt.inShirt._currentframe != shirtIntegrity)
         // {
         //    bodyCache.myShirt.inShirt.gotoAndStop(shirtIntegrity);
         // }
      }

      // 09/12/2026 dyzqy: The functions now handle all of the sprite setting, while the whole function just sets the visibility of each sprite needed for the functions -o-
      MadnessCharacter.headGotoAndStop(inChar, headCache);
      MadnessCharacter.bodyGotoAndStop(inChar, bodyCache);
   }

   static function updateWeaponParts(inChar, handNoneFrontCache, handShootFrontCache, handNoneBackCache, handShootBackCache)
   {
      // 21/11/2026 dyzqy: Caching sprites...
      // 28/11/2026 dyzqy: Forgot to set them BEFORE checking... oopsie daisy :))
      if(handNoneFrontCache == undefined)
      {
         handNoneFrontCache = inChar.mySprite.handNone_front;
         handShootFrontCache = inChar.mySprite.handShoot_front;
         handNoneBackCache = inChar.mySprite.handNone_back;
         handShootBackCache = inChar.mySprite.handShoot_back;
      }

      // 27/11/2026 dyzqy: Guarding unnecessary creation of objects if it isn't needed.
      // 06/12/2026 dyzqy: Fixed how unexisting sprites for other hands didn't trigger the creation for one.
      if(handNoneBackCache.myHandSprite == undefined)
      {
         MadnessCharacter.makeSpritePart(inChar,handNoneBackCache,"character_hand");
         inChar.lastPartNoneBack = undefined;
      }
      if(handNoneFrontCache.myHandSprite == undefined)
      {
         MadnessCharacter.makeSpritePart(inChar,handNoneFrontCache,"character_hand");
         inChar.lastPartNoneFront = undefined;
      }
      if(handShootBackCache.myHandSprite == undefined)
      {
         MadnessCharacter.makeSpritePart(inChar,handShootBackCache,"character_hand");
         inChar.lastPartShootBack = undefined;
      }
      if(handShootFrontCache.myHandSprite == undefined)
      {
         MadnessCharacter.makeSpritePart(inChar,handShootFrontCache,"character_hand");
         inChar.lastPartShootFront = undefined;
      }

      handNoneBackCache.myHand._visible = false;
      handShootBackCache.myHand._visible = false;
      handNoneFrontCache.myHand._visible = false;
      handShootFrontCache.myHand._visible = false;

      // 05/12/2026 dyzqy: Save the sprite you want to attach/detach instead of having multiple instructions done every frame!
      var _loc2_ = inChar.myDataRef.myWeapons[inChar.myWeapon];
      var partNoneBack:String = "remove";
      var partNoneFront:String = "remove";
      var partShootBack:String = "remove";
      var partShootFront:String = "remove";

      if(_loc2_ != undefined)
      {
         if(_loc2_.melee)
         {
            if(inChar.blocking)
            {
               partNoneFront = _loc2_.myTag + " - Block";
               partNoneBack = inChar.lastPartNoneBack;
               partShootBack = inChar.lastPartShootBack;
               partShootFront = inChar.lastPartShootFront;
            }
            else if(!inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite)
            {
               partNoneBack = _loc2_.myTag + " - L";
               partShootBack = _loc2_.myTag + " - L";
            }
            else if(inChar.isFacingRight && !inChar.facingOpposite || !inChar.isFacingRight && inChar.facingOpposite)
            {
               partNoneFront = _loc2_.myTag + " - R";
               partShootFront = _loc2_.myTag + " - R";
            }
         }
         else
         {
            if(!inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite)
            {
               if(inChar.reloadTimer == -1)
               {
                  partNoneBack = _loc2_.myTag + " - Fire L";
                  partShootBack = _loc2_.myTag + " - Fire L";
               }
               else
               {
                  partNoneBack = _loc2_.myTag + " - Reload L";
                  partShootBack = _loc2_.myTag + " - Reload L";
               }
            }
            if(inChar.isFacingRight && !inChar.facingOpposite || !inChar.isFacingRight && inChar.facingOpposite)
            {
               if(inChar.reloadTimer == -1)
               {
                  partNoneFront = _loc2_.myTag + " - Fire R";
                  partShootFront = _loc2_.myTag + " - Fire R";
               }
               else
               {
                  partNoneFront = _loc2_.myTag + " - Reload R";
                  partShootFront = _loc2_.myTag + " - Reload R";
               }
            }
         }
      }

      var swappedAnyPart:Boolean = false;
      if(inChar.lastPartNoneBack != partNoneBack)
      {
         MadnessCharacter.makeSpritePart(inChar,handNoneBackCache,partNoneBack);
         inChar.lastPartNoneBack = partNoneBack;
         swappedAnyPart = true;
      }
      if(inChar.lastPartNoneFront != partNoneFront)
      {
         MadnessCharacter.makeSpritePart(inChar,handNoneFrontCache,partNoneFront);
         inChar.lastPartNoneFront = partNoneFront;
         swappedAnyPart = true;
      }
      if(inChar.lastPartShootBack != partShootBack)
      {
         MadnessCharacter.makeSpritePart(inChar,handShootBackCache,partShootBack);
         inChar.lastPartShootBack = partShootBack;
         swappedAnyPart = true;
      }
      if(inChar.lastPartShootFront != partShootFront)
      {
         MadnessCharacter.makeSpritePart(inChar,handShootFrontCache,partShootFront);
         inChar.lastPartShootFront = partShootFront;
         swappedAnyPart = true;
      }

      if(_loc2_ != undefined && _loc2_.melee)
      {
         if(inChar.blocking)
         {
            if(handNoneFrontCache.myGun.myID.substr(0,13) != "Melee - Block")
            {
               MadnessCharacter.makeSpritePart(inChar,handNoneFrontCache,_loc2_.myTag + " - Block");
               inChar.lastPartNoneFront = _loc2_.myTag + " - Block";
               swappedAnyPart = true;
            }
            // 24/11/2026 dyzqy: No need to change frames if already on the desired frames!
            if(handNoneFrontCache.myGun._currentframe != inChar.actionTimer)
            {
               handNoneFrontCache.myGun.myMelee.gotoAndStop(_loc2_.myType);
               // 28/11/2026 dyzqy: We already set the skins at the end, no need to replace them.
               // handNoneFrontCache.myGun.myHand.gotoAndStop("hand_back");
               // handNoneFrontCache.myGun.myHand2.gotoAndStop("hand_back");
               handNoneFrontCache.myGun.gotoAndStop(inChar.actionTimer);
            }
         }
         else if(!inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite)
         {
            // 24/11/2026 dyzqy: No need to change frames if already on the desired frames!
            if(handNoneBackCache.myGun.myMelee._currentframe != _loc2_.myType)
            {
               handNoneBackCache.myGun.myMelee.gotoAndStop(_loc2_.myType);
               handShootBackCache.myGun.myMelee.gotoAndStop(_loc2_.myType);
               handNoneFrontCache.gotoAndStop("hand_front");
               handShootFrontCache.gotoAndStop("hand_front");
            }
         }
         else if(inChar.isFacingRight && !inChar.facingOpposite || !inChar.isFacingRight && inChar.facingOpposite)
         {
            // 24/11/2026 dyzqy: No need to change frames if already on the desired frames!
            if(handNoneFrontCache.myGun.myMelee._currentframe != _loc2_.myType)
            {
               handNoneFrontCache.myGun.myMelee.gotoAndStop(_loc2_.myType);
               handShootFrontCache.myGun.myMelee.gotoAndStop(_loc2_.myType);
            }
         }
         // 22/11/2026 dyzqy: Moved this here so it is only ran when needed(aka when equipping a melee weapon)
         //                   Tested, seems to be working fine :|>
         if(swappedAnyPart || inChar.lastMeleeWeapon != _loc2_)
         {
            ItemGenerator.setItemSprite(handNoneFrontCache.myGun.myMelee.mySprite,_loc2_);
            ItemGenerator.setItemSprite(handNoneBackCache.myGun.myMelee.mySprite,_loc2_);
            ItemGenerator.setItemSprite(handShootFrontCache.myGun.myMelee.mySprite,_loc2_);
            ItemGenerator.setItemSprite(handShootBackCache.myGun.myMelee.mySprite,_loc2_);
            inChar.lastMeleeWeapon = _loc2_;
         }
      }
      else
      {
         inChar.lastMeleeWeapon = undefined;
      }

      return swappedAnyPart;
   }

   // 05/12/2026 dyzqy: For things that are side dependant, and need to run occasionally, rather than every frame or when absolutely needed.
   static function updateFacing(inChar, headCache, bodyCache)
   {
      if(headCache == undefined)
      {
         headCache = inChar.mySprite.myHead.myPart;
      }
      if(bodyCache == undefined)
      {
         bodyCache = inChar.mySprite.myBody.myPart;
      }

      // 09/12/2026 dyzqy: All sprites that need to be changed are now all in these 2 functions!
      MadnessCharacter.headGotoAndStop(inChar, headCache);
      if(inChar._visible && !inChar.lastVisibility) MadnessCharacter.bodyGotoAndStop(inChar,bodyCache);

      if(inChar.lastInteractTarget != inChar.interactTarget)
      {
         inChar.hisHeadBaseFrame = undefined;
         inChar.hisBodyBaseFrame = undefined;
         inChar.lastInteractTarget = inChar.interactTarget;
      }

      if(inChar.interactTarget != undefined)
      {
         // 23/11/2026 dyzqy: Adding the condition as a value(true booleans are 1)
         //                   Better than nextFrame()!
         // 24/11/2026 dyzqy: The usual checks before going and stopping :)
         // 05/12/2026 dyzqy: Moved out sections that need updates when changed facing direction
         if(inChar.hisHeadBaseFrame == undefined || inChar.hisBodyBaseFrame == undefined)
         {
            inChar.mySprite.hisHead.gotoAndStop(inChar.interactTarget.myDataRef.myCharacter);
            inChar.hisHeadBaseFrame = inChar.mySprite.hisHead._currentframe;
            inChar.mySprite.hisBody.gotoAndStop(inChar.interactTarget.myDataRef.myCharacter);
            inChar.hisBodyBaseFrame = inChar.mySprite.hisBody._currentframe;

            if(inChar.mySprite.flipPartner && inChar.isFacingRight)
            {
               inChar.mySprite.hisHead.nextFrame();
               inChar.mySprite.hisBody.nextFrame();
            }
         }
         else
         {
            var finalFrame:Number = inChar.hisHeadBaseFrame + Number(inChar.mySprite.flipPartner && inChar.isFacingRight);
            if(finalFrame != inChar.mySprite.hisHead._currentframe)
            {
               inChar.mySprite.hisHead.gotoAndStop(finalFrame);
            }
            finalFrame = inChar.hisBodyBaseFrame + Number(inChar.mySprite.flipPartner && inChar.isFacingRight);
            if(finalFrame != inChar.mySprite.hisBody._currentframe)
            {
               inChar.mySprite.hisBody.gotoAndStop(finalFrame);
            }
         }
      }
   }

   static function updateHandVisibility(inChar, handNoneFrontCache, handShootFrontCache, handNoneBackCache, handShootBackCache)
   {
      var _loc2_ = inChar.myDataRef.myWeapons[inChar.myWeapon];
      if(handNoneFrontCache == undefined)
      {
         handNoneFrontCache = inChar.mySprite.handNone_front;
         handShootFrontCache = inChar.mySprite.handShoot_front;
         handNoneBackCache = inChar.mySprite.handNone_back;
         handShootBackCache = inChar.mySprite.handShoot_back;
      }

      if(!inChar.blocking)
      {
         if(inChar.myStatus.substr(0,7) == "unarmed" || inChar.myStatus.substr(0,5) == "melee" || inChar.myStatus.substr(0,7) == "execute" || inChar.myStatus == "swap" || inChar.myStatus == "startup" || inChar.myStatus == "pickup" || inChar.myStatus == "magic" || inChar.myStatus.substr(-6,5) == "parry" || inChar.myStatus.substr(0,4) == "stun")
         {
            if(inChar.isFacingRight)
            {
               handNoneFrontCache._visible = false;
               handShootFrontCache._visible = true;
               handNoneBackCache._visible = true;
               handShootBackCache._visible = false;
            }
            if(!inChar.isFacingRight)
            {
               handNoneFrontCache._visible = true;
               handShootFrontCache._visible = false;
               handNoneBackCache._visible = false;
               handShootBackCache._visible = true;
            }
         }
         else if(_loc2_ != undefined && inChar.reloadTimer > -1)
         {
            if(inChar.isFacingRight)
            {
               handNoneFrontCache._visible = false;
               handShootFrontCache._visible = true;
               handNoneBackCache._visible = true;
               handShootBackCache._visible = false;
            }
            if(!inChar.isFacingRight)
            {
               handNoneFrontCache._visible = true;
               handShootFrontCache._visible = false;
               handNoneBackCache._visible = false;
               handShootBackCache._visible = true;
            }
         }
         else if(inChar.aimTimer > -1 || _loc2_ != undefined && inChar.rofTimer < _loc2_.myROF + inChar.shootWaitBuffer && (inChar.myStatus == "incap" || inChar.myStatus == "cover" || inChar.myStatus == "idle" || inChar.myStatus == "run" || inChar.myStatus == "backtrack" || inChar.myStatus == "dash" || inChar.myStatus == "tactics"))
         {
            if(inChar.isFacingRight && !inChar.facingOpposite || !inChar.isFacingRight && inChar.facingOpposite)
            {
               handNoneFrontCache._visible = false;
               handShootFrontCache._visible = true;
               handNoneBackCache._visible = true;
               handShootBackCache._visible = false;
            }
            if(!inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite)
            {
               handNoneFrontCache._visible = true;
               handShootFrontCache._visible = false;
               handNoneBackCache._visible = false;
               handShootBackCache._visible = true;
            }
         }
         else
         {
            handNoneBackCache._visible = true;
            handShootBackCache._visible = false;
            handNoneFrontCache._visible = true;
            handShootFrontCache._visible = false;
            if(_loc2_ != undefined)
            {
               // 24/11/2026 dyzqy: Check if you even need to set it before setting it.
               if(handNoneBackCache.myGun._currentframe != 1 && (!inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite))
               {
                  handNoneBackCache.myGun.gotoAndStop(1);
               }
               else if(handNoneFrontCache.myGun._currentframe != 1)
               {
                  handNoneFrontCache.myGun.gotoAndStop(1);
               }
            }
         }

         if(_loc2_.twoHand && !inChar.myDataRef.amZombie && !inChar.myDataRef.amAbom)
         {
            if(!inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite)
            {
               handShootFrontCache._visible = false;
               handNoneFrontCache._visible = false;
            }
            if(inChar.isFacingRight && !inChar.facingOpposite || !inChar.isFacingRight && inChar.facingOpposite)
            {
               handShootBackCache._visible = false;
               handNoneBackCache._visible = false;
            }
         }
         else
         {
            handNoneFrontCache.myGun.myHand2._visible = false;
            handShootFrontCache.myGun.myHand2._visible = false;
            handNoneBackCache.myGun.myHand2._visible = false;
            handShootBackCache.myGun.myHand2._visible = false;
            inChar.mySprite.myHand.myGun.myHand2._visible = false;
            inChar.mySprite.myHand2.myGun.myHand2._visible = false;
         }
      }
      else
      {
         handNoneFrontCache._visible = true;
         handShootFrontCache._visible = false;
         handNoneBackCache._visible = false;
         handShootBackCache._visible = false;
      }

      // 04/12/2026 dyzqy: Moved out sections that need updates every single frame to its own function
      if(inChar.myDataRef.noHands)
      {
         handShootFrontCache._visible = handShootBackCache._visible = false;
         handNoneFrontCache._visible = handNoneBackCache._visible = false;
         inChar.mySprite.myHand._visible = inChar.mySprite.myHand2._visible = false;
      }
      else if(!(handShootFrontCache == undefined && handShootBackCache == undefined && handNoneFrontCache == undefined && handNoneBackCache == undefined))
      {
         if(inChar.mySprite.myHand != undefined)
         {
            if(handShootFrontCache._visible)
            {
               handShootFrontCache.myGun.myHand._visible = false;
               handShootFrontCache.myGun.myHand2._visible = false;
               inChar.mySprite.myHand._visible = true;
               handNoneBackCache._visible = true;
               inChar.mySprite.myHand2._visible = false;
            }
            else if(handShootFrontCache == undefined && inChar.isFacingRight)
            {
               handNoneBackCache._visible = true;
               inChar.mySprite.myHand2._visible = false;
            }
         }
         else
         {
            handShootFrontCache.myGun.myHand._visible = true;
            if(!inChar.myDataRef.amZombie && !inChar.myDataRef.amAbom)
            {
               handShootFrontCache.myGun.myHand2._visible = true;
            }
         }

         if(inChar.mySprite.myHand2 != undefined)
         {
            if(handShootBackCache._visible)
            {
               handShootBackCache.myGun.myHand._visible = false;
               handShootBackCache.myGun.myHand2._visible = false;
               inChar.mySprite.myHand2._visible = true;
               handNoneFrontCache._visible = true;
               inChar.mySprite.myHand._visible = false;
            }
            else if(handShootBackCache == undefined && !inChar.isFacingRight)
            {
               handNoneFrontCache._visible = true;
               inChar.mySprite.myHand._visible = false;
            }
         }
         else
         {
            handShootBackCache.myGun.myHand._visible = true;
            if(!inChar.myDataRef.amZombie && !inChar.myDataRef.amAbom)
            {
               handShootBackCache.myGun.myHand2._visible = true;
            }
         }
      }
   }

   static function applyHandSkins(inChar, handNoneFrontCache, handShootFrontCache, handNoneBackCache, handShootBackCache)
   {
      if(!inChar._visible) return;
      
      if(handNoneFrontCache == undefined && handShootFrontCache == undefined && handNoneBackCache == undefined && handShootBackCache == undefined)
      {
         handNoneFrontCache = inChar.mySprite.handNone_front;
         handShootFrontCache = inChar.mySprite.handShoot_front;
         handNoneBackCache = inChar.mySprite.handNone_back;
         handShootBackCache = inChar.mySprite.handShoot_back;
      }

      if(inChar.handBackOpenFrame == undefined)
      {
         if(handNoneBackCache.myHandSprite._currentframe != undefined)
         {
            if(inChar.myDataRef.amZombie || inChar.myDataRef.amAbom)
            {
               handNoneBackCache.myHandSprite.gotoAndStop("hand_back_open");
            }
            else
            {
               handNoneBackCache.myHandSprite.gotoAndStop("hand_back");
            }
            inChar.handBackOpenFrame = handNoneBackCache.myHandSprite._currentframe;
         }
         else if(handShootBackCache.myHandSprite._currentframe != undefined)
         {
            if(inChar.myDataRef.amZombie || inChar.myDataRef.amAbom)
            {
               handShootBackCache.myHandSprite.gotoAndStop("hand_back_open");
            }
            else
            {
               handShootBackCache.myHandSprite.gotoAndStop("hand_back");
            }
            inChar.handBackOpenFrame = handShootBackCache.myHandSprite._currentframe;
         }
      }

      if(inChar.handFrontOpenFrame == undefined)
      {
         if(handNoneFrontCache.myHandSprite._currentframe != undefined)
         {
            if(inChar.myDataRef.amZombie || inChar.myDataRef.amAbom)
            {
               handNoneFrontCache.myHandSprite.gotoAndStop("hand_front_open");
            }
            else
            {
               handNoneFrontCache.myHandSprite.gotoAndStop("hand_front");
            }
            inChar.handFrontOpenFrame = handNoneFrontCache.myHandSprite._currentframe;
         }
         else if(handShootFrontCache.myHandSprite._currentframe != undefined)
         {
            if(inChar.myDataRef.amZombie || inChar.myDataRef.amAbom)
            {
               handShootFrontCache.myHandSprite.gotoAndStop("hand_front_open");
            }
            else
            {
               handShootFrontCache.myHandSprite.gotoAndStop("hand_front");
            }
            inChar.handFrontOpenFrame = handShootFrontCache.myHandSprite._currentframe;
         }
      }

      if(inChar.handSpriteFrame == undefined)
      {
         if(handNoneBackCache.myHandSprite.myHand._currentframe != undefined)
         {
            handNoneBackCache.myHandSprite.myHand.gotoAndStop(inChar.myDataRef.handType);
            inChar.handSpriteFrame = handNoneBackCache.myHandSprite.myHand._currentframe;
         }
         else if(handNoneFrontCache.myHandSprite.myHand._currentframe != undefined)
         {
            handNoneFrontCache.myHandSprite.myHand.gotoAndStop(inChar.myDataRef.handType);
            inChar.handSpriteFrame = handNoneFrontCache.myHandSprite.myHand._currentframe;
         }
         else if(handShootBackCache.myHandSprite.myHand._currentframe != undefined)
         {
            handShootBackCache.myHandSprite.myHand.gotoAndStop(inChar.myDataRef.handType);
            inChar.handSpriteFrame = handShootBackCache.myHandSprite.myHand._currentframe;
         }
         else if(handShootFrontCache.myHandSprite.myHand._currentframe != undefined)
         {
            handShootFrontCache.myHandSprite.myHand.gotoAndStop(inChar.myDataRef.handType);
            inChar.handSpriteFrame = handShootFrontCache.myHandSprite.myHand._currentframe;
         }
      }

      // 10/12/2026 dyzqy: Fixed zombies start-up animation having wrong hand skin caused by cached frame being undefined.
      if(inChar.handSpriteFrame == undefined && (inChar.mySprite.myHand != undefined || inChar.mySprite.myHand2 != undefined))
      {
         if(inChar.mySprite.myHand._currentframe != undefined)
         {
            inChar.mySprite.myHand.gotoAndStop(inChar.myDataRef.handType);
            if(inChar.mySprite.myHand.myHand._currentframe != undefined)
            {
               inChar.mySprite.myHand.myHand.gotoAndStop(inChar.myDataRef.handType);
               inChar.handSpriteFrame = inChar.mySprite.myHand.myHand._currentframe;
            }
            else
            {
               inChar.handSpriteFrame = inChar.mySprite.myHand._currentframe;
            }
         }
         else if(inChar.mySprite.myHand2._currentframe != undefined)
         {
            inChar.mySprite.myHand2.gotoAndStop(inChar.myDataRef.handType);
            if(inChar.mySprite.myHand2.myHand._currentframe != undefined)
            {
               inChar.mySprite.myHand2.myHand.gotoAndStop(inChar.myDataRef.handType);
               inChar.handSpriteFrame = inChar.mySprite.myHand2.myHand._currentframe;
            }
            else
            {
               inChar.handSpriteFrame = inChar.mySprite.myHand2._currentframe;
            }
         }
      }

      // 05/12/2026 dyzqy: Skip clips whose myHandSprite or myGun is undefined after "remove" so we don't waste AVM1 lookups.
      if(handNoneBackCache.myHandSprite != undefined && handNoneBackCache.myHandSprite._visible)
      {
         if(inChar.handBackOpenFrame != undefined && handNoneBackCache.myHandSprite._currentframe != inChar.handBackOpenFrame)
         {
            handNoneBackCache.myHandSprite.gotoAndStop(inChar.handBackOpenFrame);
         }
         if(inChar.handSpriteFrame != undefined && handNoneBackCache.myHandSprite.myHand._currentframe != undefined && handNoneBackCache.myHandSprite.myHand._currentframe != inChar.handSpriteFrame)
         {
            handNoneBackCache.myHandSprite.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
      }
      if(inChar.handSpriteFrame != undefined && handNoneBackCache.myGun != undefined && handNoneBackCache.myGun._visible)
      {
         if(handNoneBackCache.myGun.myHand._currentframe != undefined && handNoneBackCache.myGun.myHand._currentframe != inChar.handSpriteFrame)
         {
            handNoneBackCache.myGun.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
         if(handNoneBackCache.myGun.myHand2._currentframe != undefined && handNoneBackCache.myGun.myHand2._currentframe != inChar.handSpriteFrame)
         {
            handNoneBackCache.myGun.myHand2.gotoAndStop(inChar.handSpriteFrame);
         }
      }

      if(handNoneFrontCache.myHandSprite != undefined && handNoneFrontCache.myHandSprite._visible)
      {
         if(inChar.handFrontOpenFrame != undefined && handNoneFrontCache.myHandSprite._currentframe != inChar.handFrontOpenFrame)
         {
            handNoneFrontCache.myHandSprite.gotoAndStop(inChar.handFrontOpenFrame);
         }
         if(inChar.handSpriteFrame != undefined && handNoneFrontCache.myHandSprite.myHand._currentframe != undefined && handNoneFrontCache.myHandSprite.myHand._currentframe != inChar.handSpriteFrame)
         {
            handNoneFrontCache.myHandSprite.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
      }
      if(inChar.handSpriteFrame != undefined && handNoneFrontCache.myGun != undefined && handNoneFrontCache.myGun._visible)
      {
         if(handNoneFrontCache.myGun.myHand._currentframe != undefined && handNoneFrontCache.myGun.myHand._currentframe != inChar.handSpriteFrame)
         {
            handNoneFrontCache.myGun.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
         if(handNoneFrontCache.myGun.myHand2._currentframe != undefined && handNoneFrontCache.myGun.myHand2._currentframe != inChar.handSpriteFrame)
         {
            handNoneFrontCache.myGun.myHand2.gotoAndStop(inChar.handSpriteFrame);
         }
      }

      if(handShootBackCache.myHandSprite != undefined && handShootBackCache.myHandSprite._visible)
      {
         if(inChar.handBackOpenFrame != undefined && handShootBackCache.myHandSprite._currentframe != inChar.handBackOpenFrame)
         {
            handShootBackCache.myHandSprite.gotoAndStop(inChar.handBackOpenFrame);
         }
         if(inChar.handSpriteFrame != undefined && handShootBackCache.myHandSprite.myHand._currentframe != undefined && handShootBackCache.myHandSprite.myHand._currentframe != inChar.handSpriteFrame)
         {
            handShootBackCache.myHandSprite.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
      }
      if(inChar.handSpriteFrame != undefined && handShootBackCache.myGun != undefined && handShootBackCache.myGun._visible)
      {
         if(handShootBackCache.myGun.myHand._currentframe != undefined && handShootBackCache.myGun.myHand._currentframe != inChar.handSpriteFrame)
         {
            handShootBackCache.myGun.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
         if(handShootBackCache.myGun.myHand2._currentframe != undefined && handShootBackCache.myGun.myHand2._currentframe != inChar.handSpriteFrame)
         {
            handShootBackCache.myGun.myHand2.gotoAndStop(inChar.handSpriteFrame);
         }
      }

      if(handShootFrontCache.myHandSprite != undefined && handShootFrontCache.myHandSprite._visible)
      {
         if(inChar.handFrontOpenFrame != undefined && handShootFrontCache.myHandSprite._currentframe != inChar.handFrontOpenFrame)
         {
            handShootFrontCache.myHandSprite.gotoAndStop(inChar.handFrontOpenFrame);
         }
         if(inChar.handSpriteFrame != undefined && handShootFrontCache.myHandSprite.myHand._currentframe != undefined && handShootFrontCache.myHandSprite.myHand._currentframe != inChar.handSpriteFrame)
         {
            handShootFrontCache.myHandSprite.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
      }
      if(inChar.handSpriteFrame != undefined && handShootFrontCache.myGun != undefined && handShootFrontCache.myGun._visible)
      {
         if(handShootFrontCache.myGun.myHand._currentframe != undefined && handShootFrontCache.myGun.myHand._currentframe != inChar.handSpriteFrame)
         {
            handShootFrontCache.myGun.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
         if(handShootFrontCache.myGun.myHand2._currentframe != undefined && handShootFrontCache.myGun.myHand2._currentframe != inChar.handSpriteFrame)
         {
            handShootFrontCache.myGun.myHand2.gotoAndStop(inChar.handSpriteFrame);
         }
      }

      if(inChar.handSpriteFrame != undefined && inChar.mySprite.myHand != undefined && inChar.mySprite.myHand._visible)
      {
         if(inChar.mySprite.myHand._currentframe != inChar.handSpriteFrame)
         {
            inChar.mySprite.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
         if(inChar.mySprite.myHand.myHand._currentframe != undefined && inChar.mySprite.myHand.myHand._currentframe != inChar.handSpriteFrame)
         {
            inChar.mySprite.myHand.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
      }

      if(inChar.handSpriteFrame != undefined && inChar.mySprite.myHand2 != undefined && inChar.mySprite.myHand2._visible)
      {
         if(inChar.mySprite.myHand2._currentframe != inChar.handSpriteFrame)
         {
            inChar.mySprite.myHand2.gotoAndStop(inChar.handSpriteFrame);
         }
         if(inChar.mySprite.myHand2.myHand._currentframe != undefined && inChar.mySprite.myHand2.myHand._currentframe != inChar.handSpriteFrame)
         {
            inChar.mySprite.myHand2.myHand.gotoAndStop(inChar.handSpriteFrame);
         }
      }
   }

   // 04/12/2026 dyzqy: I fon't know what to name it. Basically  houses all instructions that need to run every single frame.
   static function adjustSpriteUpdate(inChar)
   {
      // 05/12/2026 dyzqy: Forgot to declare some variables which caused some bugs.
      // 05/12/2026 dyzqy: Cache sprite paths once here and pass them down so steps 1-5 don't re-traverse AVM1 paths.
      var headCache = inChar.mySprite.myHead.myPart;
      var bodyCache = inChar.mySprite.myBody.myPart;
      var handNoneFrontCache = inChar.mySprite.handNone_front;
      var handShootFrontCache = inChar.mySprite.handShoot_front;
      var handNoneBackCache = inChar.mySprite.handNone_back;
      var handShootBackCache = inChar.mySprite.handShoot_back;
      var _loc2_ = inChar.myDataRef.myWeapons[inChar.myWeapon];

      var isReloading:Boolean = (_loc2_ != undefined && inChar.reloadTimer > -1);
      var isAimingOrFiring:Boolean = (inChar.aimTimer > -1 || _loc2_ != undefined && inChar.rofTimer < _loc2_.myROF + inChar.shootWaitBuffer && (inChar.myStatus == "incap" || inChar.myStatus == "cover" || inChar.myStatus == "idle" || inChar.myStatus == "run" || inChar.myStatus == "backtrack" || inChar.myStatus == "dash" || inChar.myStatus == "tactics"));

      // 05/12/2026 dyzqy: Compare raw integrity values here instead of calling Math.ceil every single frame.
      var hatIntegrity:Number = inChar.myDataRef.myHat[inChar.myHat].myIntegrity;
      var shirtIntegrity:Number = inChar.myDataRef.myShirt[inChar.myShirt].myIntegrity;

      // 06/12/2026 dyzqy: Added a new check to see if hands need to be updated or not(fixes lots of problems related to hand skins)
      var handsReset:Boolean = (handNoneBackCache != undefined && handNoneBackCache.myHandSprite == undefined) || (handNoneFrontCache != undefined && handNoneFrontCache.myHandSprite == undefined) || (handShootBackCache != undefined && handShootBackCache.myHandSprite == undefined) || (handShootFrontCache != undefined && handShootFrontCache.myHandSprite == undefined);
      var needStep1:Boolean = (inChar.lastWeapon != inChar.myWeapon || inChar.lastHeadDamage != inChar.headDamage || inChar.lastHeadSpray != inChar.headSpray || inChar.lastBodyDamage != inChar.bodyDamage || inChar.lastBodySpray != inChar.bodySpray || inChar.lastHat != inChar.myHat || inChar.lastMask != inChar.myMask || inChar.lastMouth != inChar.myMouth || inChar.lastShirt != inChar.myShirt || inChar.lastHatIntegrity != hatIntegrity || inChar.lastShirtIntegrity != shirtIntegrity);
      var needStep2:Boolean = (handsReset || inChar.lastWeapon != inChar.myWeapon || inChar.lastIsFacingRight != inChar.isFacingRight || inChar.lastFacingOpposite != inChar.facingOpposite || inChar.lastIsReloading != isReloading || inChar.lastBlocking != inChar.blocking);
      var needStep3:Boolean = ((inChar._visible && !inChar.lastVisibility) || inChar.lastIsFacingRight != inChar.isFacingRight || inChar.lastFacingOpposite != inChar.facingOpposite || inChar.lastInteractTarget != inChar.interactTarget || inChar.lastMask != inChar.myMask);

      if(needStep1)
      {
         MadnessCharacter.updateCometics(inChar,headCache,bodyCache);
         headCache = inChar.mySprite.myHead.myPart;
         bodyCache = inChar.mySprite.myBody.myPart;
         inChar.lastHeadDamage = inChar.headDamage;
         inChar.lastHeadSpray = inChar.headSpray;
         inChar.lastBodyDamage = inChar.bodyDamage;
         inChar.lastBodySpray = inChar.bodySpray;
         inChar.lastHat = inChar.myHat;
         inChar.lastMask = inChar.myMask;
         inChar.lastMouth = inChar.myMouth;
         inChar.lastShirt = inChar.myShirt;
         inChar.lastHatIntegrity = hatIntegrity;
         inChar.lastShirtIntegrity = shirtIntegrity;
      }
      if(needStep2)
      {
         MadnessCharacter.updateWeaponParts(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);
      }
      if(needStep3)
      {
         MadnessCharacter.updateFacing(inChar,headCache,bodyCache);
      }
      MadnessCharacter.updateHandVisibility(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);
      MadnessCharacter.applyHandSkins(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);

      inChar.lastWeapon = inChar.myWeapon;
      inChar.lastIsFacingRight = inChar.isFacingRight;
      inChar.lastFacingOpposite = inChar.facingOpposite;
      inChar.lastIsReloading = isReloading;
      inChar.lastBlocking = inChar.blocking;
      inChar.lastStatus = inChar.myStatus;
      inChar.lastIsAimingOrFiring = isAimingOrFiring;

      if(inChar.isFacingRight && _loc2_.twoHand && inChar.facingOpposite)
      {
         bodyCache._xscale = -100;
      }
      else
      {
         bodyCache._xscale = 100;
      }

      bodyGotoAndStop(inChar, bodyCache);
      
      if(inChar.myAimX != undefined && inChar.myStatus != "recover" && inChar.myStatus != "stun" && inChar.myStatus != "startup" && inChar.myStatus != "magic" && inChar.myHealth > 0)
      {
         var _loc5_ = undefined;
         if(_loc2_ == undefined && (inChar.isFacingRight && inChar.myAimX < inChar._x || !inChar.isFacingRight && inChar.myAimX > inChar._x))
         {
            _loc5_ = 90;
         }
         else if(inChar.myAimX > inChar._x)
         {
            _loc5_ = SwainMath.calculate_rotation(inChar._x,inChar._y - 65,inChar.myAimX,inChar.myAimY);
         }
         else
         {
            _loc5_ = - SwainMath.calculate_rotation(inChar._x,inChar._y - 65,inChar.myAimX,inChar.myAimY);
         }
         if(_loc5_ < 70)
         {
            _loc5_ = 70;
         }
         if(_loc5_ > 110)
         {
            _loc5_ = 110;
         }
         _loc5_ -= 90;
         headCache._rotation += (_loc5_ - headCache._rotation) / 3;
         headCache._x = SwainMath.get_position(-5,34,bodyCache._rotation + 6 + _loc5_ / 2.5,36,"x");
         headCache._y = SwainMath.get_position(-5,34,bodyCache._rotation + 6 + (5 + _loc5_ / 2.5),36 - (5 + _loc5_ / 2.5) / 5,"y");
      }

      var _loc8_ = inChar.rofTimer;
      var _loc3_ = undefined;
      var _loc7_ = undefined;
      if(handShootFrontCache._visible)
      {
         _loc3_ = handShootFrontCache;
         _loc7_ = handNoneFrontCache;
      }
      else if(handShootBackCache._visible)
      {
         _loc3_ = handShootBackCache;
         _loc7_ = handNoneBackCache;
      }

      if(_loc3_ != undefined && _loc8_ < _loc2_.myROF + inChar.shootWaitBuffer * 0.5)
      {
         inChar.lastGunX = _loc3_.myGun._x;
         inChar.lastGunY = _loc3_.myGun._y;
         inChar.lastGunRot = _loc3_._rotation;
      }

      if(_loc3_ != undefined && inChar.reloadTimer == -1 && _loc8_ > _loc2_.myROF + inChar.shootWaitBuffer * 0.5 && inChar.myStatus.substr(0,5) != "melee" && inChar.myStatus.substr(0,7) != "unarmed" && _loc8_ <= _loc2_.myROF + inChar.shootWaitBuffer)
      {
         // 12/12/2026 dyzqy: Replace Object with a static var!
         MadnessCharacter.point.x = _loc7_.myGun._x;
         MadnessCharacter.point.y = _loc7_.myGun._y;
         _loc7_.localToGlobal(MadnessCharacter.point);
         _loc3_.globalToLocal(MadnessCharacter.point);
         _loc3_.myGun._x = inChar.lastGunX;
         _loc3_.myGun._y = inChar.lastGunY;
         _loc3_._rotation = inChar.lastGunRot;
         if(_loc7_._rotation - _loc3_._rotation > 180)
         {
            _loc3_._rotation += (_loc7_._rotation - _loc3_._rotation - 360) / ((inChar.shootWaitBuffer + _loc2_.myROF - _loc8_ + 2) * 0.2);
         }
         else
         {
            _loc3_._rotation += (_loc7_._rotation - _loc3_._rotation) / ((inChar.shootWaitBuffer + _loc2_.myROF - _loc8_ + 2) * 0.2);
         }
         SwainMath.move_me(_loc3_.myGun,SwainMath.calculate_rotation(_loc3_.myGun._x,_loc3_.myGun._y,MadnessCharacter.point.x,MadnessCharacter.point.y),SwainMath.get_distance2(_loc3_.myGun._x,_loc3_.myGun._y,MadnessCharacter.point.x,MadnessCharacter.point.y) / ((inChar.shootWaitBuffer + _loc2_.myROF - _loc8_ + 5) * 0.2));
         inChar.lastGunX = _loc3_.myGun._x;
         inChar.lastGunY = _loc3_.myGun._y;
         inChar.lastGunRot = _loc3_._rotation;
      }
      else
      {
         if(inChar.rofTimer == 1)
         {
            handShootFrontCache.myGun._x = - handShootFrontCache.myGun.myHand._x + _loc2_.xOffset;
            handShootFrontCache.myGun._y = - handShootFrontCache.myGun.myHand._y + _loc2_.yOffset;
            handShootBackCache.myGun._x = - handShootBackCache.myGun.myHand._x + _loc2_.xOffset;
            handShootBackCache.myGun._y = - handShootBackCache.myGun.myHand._y + _loc2_.yOffset;
         }
         if(!_loc2_.melee && inChar.myStatus.substr(0,7) != "unarmed" && inChar.myStatus.substr(0,5) != "melee" && _loc2_ != undefined && inChar.myStatus != "swap" && inChar.myStatus != "recover" && inChar.myStatus != "startup" && inChar.myStatus != "pickup" && inChar.myStatus.substr(0,4) != "stun" && inChar.myStatus != "magic")
         {
            if(inChar.reloadTimer > -1)
            {
               handShootFrontCache._rotation = -30;
               handShootBackCache._rotation = -30;
            }
            else
            {
               if(inChar.myAimX <= inChar._x && inChar.isFacingRight || inChar.myAimX >= inChar._x && !inChar.isFacingRight)
               {
                  handShootFrontCache._rotation = -90 - SwainMath.calculate_rotation(inChar._x - handShootFrontCache._x,inChar._y - handShootFrontCache._y,inChar.myAimX,inChar.myAimY);
                  handShootBackCache._rotation = -90 + SwainMath.calculate_rotation(inChar._x + handShootBackCache._x,inChar._y - handShootBackCache._y,inChar.myAimX,inChar.myAimY);
               }
               else
               {
                  handShootFrontCache._rotation = -90 + SwainMath.calculate_rotation(inChar._x - handShootFrontCache._x,inChar._y - handShootFrontCache._y,inChar.myAimX,inChar.myAimY);
                  handShootBackCache._rotation = -90 - SwainMath.calculate_rotation(inChar._x + handShootBackCache._x,inChar._y - handShootBackCache._y,inChar.myAimX,inChar.myAimY);
               }
               if(inChar._rotation > 0 && !inChar.facingOpposite || inChar._rotation < 0 && inChar.facingOpposite)
               {
                  handShootFrontCache._rotation += inChar._rotation;
                  handShootBackCache._rotation += inChar._rotation;
               }
               else
               {
                  handShootFrontCache._rotation -= inChar._rotation;
                  handShootBackCache._rotation -= inChar._rotation;
               }
            }
         }
      }

      // 24/11/2026 dyzqy: Check if it is visible and if it isn't already on that frame before running it!
      // 24/11/2026 dyzqy: AS2 frames are important since they contain the actions that reload, so can't skip the next frames.
      //                   This fixed the reloading bug!
      var _loc4_ = undefined;
      if(inChar.blocking)
      {
         if(handNoneFrontCache.myGun._currentframe != inChar.actionTimer)
         {
            handNoneFrontCache.myGun.gotoAndStop(inChar.actionTimer);
         }
      }
      else if(isReloading)
      {
         // 23/11/2026 dyzqy: Caching the final value of the frame, rather than having multiple gotoAndStops/nextFrames, which are expensive operations
         //                   Also trying to account for the total frames(may have to implement this to the previous change I've done as well?)
         //                   Nevermind the last line, removed flawed stuff
         //            (TODO) Verify this does not break anything related to "last frame"
         // var handsFrame = Math.max(inChar.rofLastFrame, inChar.reloadTimer + 1);
         if(handShootBackCache._visible)
         {
            if(inChar.rofLastFrame != undefined && handShootBackCache.myGun._currentframe != inChar.rofLastFrame)
            {
               handShootBackCache.myGun.gotoAndStop(inChar.rofLastFrame);
            }
            _loc4_ = handShootBackCache.myGun._currentframe;
            while(_loc4_ < inChar.reloadTimer + 1 && _loc4_ < handShootBackCache.myGun._totalframes)
            {
               handShootBackCache.myGun.nextFrame();
               _loc4_ = _loc4_ + 1;
            }
         }

         if(handShootFrontCache._visible)
         {
            if(inChar.rofLastFrame != undefined && handShootFrontCache.myGun._currentframe != inChar.rofLastFrame)
            {
               handShootFrontCache.myGun.gotoAndStop(inChar.rofLastFrame);
            }

            _loc4_ = handShootFrontCache.myGun._currentframe;
            while(_loc4_ < inChar.reloadTimer + 1 && _loc4_ < handShootFrontCache.myGun._totalframes)
            {
               handShootFrontCache.myGun.nextFrame();
               _loc4_ = _loc4_ + 1;
            }
         }

         if(handShootBackCache.myGun._currentframe != undefined)
         {
            inChar.rofLastFrame = handShootBackCache.myGun._currentframe;
         }
         else
         {
            inChar.rofLastFrame = handShootFrontCache.myGun._currentframe;
         }
      }
      else if(isAimingOrFiring)
      {
         // 23/11/2026 dyzqy: Caching the final value of the frame, rather than having multiple gotoAndStops/nextFrames, which are expensive operations
         //                   Also trying to account for the total frames(may have to implement this to the previous change I've done as well?)
         //                   Nevermind the last line, removed flawed stuff
         //            (TODO) Verify this does not break anything related to "last frame"
         // var handsFrame = Math.max(inChar.rofLastFrame, inChar.rofTimer + 1);

         // // 24/11/2026 dyzqy: Check if it is visible and if it isn't already on that frame before running it!
         // if(handShootBackCache._visible && handShootBackCache.myGun._currentframe != handsFrame)
         //    handShootBackCache.myGun.gotoAndStop(handsFrame);

         // if(handShootFrontCache._visible && handShootFrontCache.myGun._currentframe != handsFrame)
         //    handShootFrontCache.myGun.gotoAndStop(handsFrame);
         // _loc4_ = handShootBackCache.myGun._currentframe;
         // while(_loc4_ < inChar.rofTimer + 1)
         // {
         //    handShootBackCache.myGun.nextFrame();
         //    _loc4_ = _loc4_ + 1;
         // }
         // handShootFrontCache.myGun.gotoAndStop(inChar.rofLastFrame);
         // _loc4_ = handShootFrontCache.myGun._currentframe;
         // while(_loc4_ < inChar.rofTimer + 1)
         // {
         //    handShootFrontCache.myGun.nextFrame();
         //    _loc4_ = _loc4_ + 1;
         // }
         // if(handShootBackCache.myGun._currentframe != undefined)
         // {
         //    inChar.rofLastFrame = handShootBackCache.myGun._currentframe;
         // }
         // else
         // {
         //    inChar.rofLastFrame = handShootFrontCache.myGun._currentframe;
         // }
         // 23/11/2026 dyzqy: This is done automatically my flash, no need to manually do it
         // if(inChar.rofTimer + 1 > handShootBackCache.myGun._totalframes)
         // {
         //    handShootBackCache.myGun.gotoAndStop(handShootBackCache.myGun._totalframes);
         // }
         // if(inChar.rofTimer + 1 > handShootFrontCache.myGun._totalframes)
         // {
         //    handShootFrontCache.myGun.gotoAndStop(handShootFrontCache.myGun._totalframes);
         // }
         // 24/11/2026 dyzqy: TODO: Check if this even needs a current frame check
         // if(inChar.rofTimer < handShootFrontCache.myGun.myBlast._totalframes)
         // {
         //    handShootFrontCache.myGun.myBlast.gotoAndStop(inChar.rofTimer);
         // }
         // if(inChar.rofTimer < handShootBackCache.myGun.myBlast._totalframes)
         // {
         //    handShootBackCache.myGun.myBlast.gotoAndStop(inChar.rofTimer);
         // }
         var blastFrame:Number = (inChar.rofTimer < 1) ? 1 : inChar.rofTimer;
         if(handShootBackCache._visible)
         {
            if(inChar.rofLastFrame != undefined && handShootBackCache.myGun._currentframe != inChar.rofLastFrame)
            {
               handShootBackCache.myGun.gotoAndStop(inChar.rofLastFrame);
            }
            _loc4_ = handShootBackCache.myGun._currentframe;
            while(_loc4_ < inChar.rofTimer + 1 && _loc4_ < handShootBackCache.myGun._totalframes)
            {
               handShootBackCache.myGun.nextFrame();
               _loc4_ = _loc4_ + 1;
            }
            if(inChar.rofTimer < handShootBackCache.myGun.myBlast._totalframes && handShootBackCache.myGun.myBlast._currentframe != blastFrame)
            {
               handShootBackCache.myGun.myBlast.gotoAndStop(inChar.rofTimer);
            }
         }
         if(handShootFrontCache._visible)
         {
            if(inChar.rofLastFrame != undefined && handShootFrontCache.myGun._currentframe != inChar.rofLastFrame)
            {
               handShootFrontCache.myGun.gotoAndStop(inChar.rofLastFrame);
            }
            _loc4_ = handShootFrontCache.myGun._currentframe;
            while(_loc4_ < inChar.rofTimer + 1 && _loc4_ < handShootFrontCache.myGun._totalframes)
            {
               handShootFrontCache.myGun.nextFrame();
               _loc4_ = _loc4_ + 1;
            }
            if(inChar.rofTimer < handShootFrontCache.myGun.myBlast._totalframes && handShootFrontCache.myGun.myBlast._currentframe != blastFrame)
            {
               handShootFrontCache.myGun.myBlast.gotoAndStop(inChar.rofTimer);
            }
         }
         if(handShootBackCache.myGun._currentframe != undefined)
         {
            inChar.rofLastFrame = handShootBackCache.myGun._currentframe;
         }
         else
         {
            inChar.rofLastFrame = handShootFrontCache.myGun._currentframe;
         }
      }
      else
      {
         // 24/11/2026 dyzqy: TODO: Check if this even needs a current frame check
         // 05/12/2026 dyzqy: Guard myBlast with _currentframe != blastFrame so idle characters at rofTimer 0 don't call gotoAndStop every frame.
         var idleBlastFrame:Number = (inChar.rofTimer < 1) ? 1 : inChar.rofTimer;
         if(inChar.rofTimer < handNoneFrontCache.myGun.myBlast._totalframes && handNoneFrontCache.myGun.myBlast._currentframe != idleBlastFrame)
         {
            handNoneFrontCache.myGun.myBlast.gotoAndStop(inChar.rofTimer);
         }
         if(inChar.rofTimer < handNoneBackCache.myGun.myBlast._totalframes && handNoneBackCache.myGun.myBlast._currentframe != idleBlastFrame)
         {
            handNoneBackCache.myGun.myBlast.gotoAndStop(inChar.rofTimer);
         }
      }

      if(inChar.myDataRef.myCharacter == "tricky" && (inChar.myHealth > 0 || inChar.myStatus.substr(0,7) == "wounded"))
      {
         if(inChar.mySprite._currentframe <= 2)
         {
            inChar.myHeadStartX = -6.5;
            inChar.myHeadStartY = -2;
            inChar.myHeadRot = 0;
            inChar.myHand1StartX = handNoneFrontCache.myHand._x;
            inChar.myHand1StartY = handNoneFrontCache.myHand._y;
            inChar.myHand1Rot = handNoneFrontCache.myHand._rotation;
            inChar.myHand2StartX = handNoneBackCache.myHand._x;
            inChar.myHand2StartY = handNoneBackCache.myHand._y;
            inChar.myHand2Rot = handNoneBackCache.myHand._rotation;
         }
         headCache.headSprite._x = inChar.myHeadStartX + SwainMath.randomNumber(-15,15) / 10;
         headCache.headSprite._y = inChar.myHeadStartY + SwainMath.randomNumber(-15,15) / 10;
         headCache.headSprite._rotation = inChar.myHeadRot + SwainMath.randomNumber(-40,40) / 10;
         handNoneFrontCache.myHand._x = inChar.myHand1StartX + SwainMath.randomNumber(-15,15) / 10;
         handNoneFrontCache.myHand._y = inChar.myHand1StartY + SwainMath.randomNumber(-15,15) / 10;
         handNoneFrontCache.myHand._rotation = inChar.myHand1Rot + SwainMath.randomNumber(-40,40) / 10;
         handNoneBackCache.myHand._x = inChar.myHand2StartX + SwainMath.randomNumber(-15,15) / 10;
         handNoneBackCache.myHand._y = inChar.myHand2StartY + SwainMath.randomNumber(-15,15) / 10;
         handNoneBackCache.myHand._rotation = inChar.myHand2Rot + SwainMath.randomNumber(-40,40) / 10;
      }

      if(inChar.mySprite.myHand != undefined)
      {
         if(inChar.myDataRef.noHands)
         {
            inChar.mySprite.myHand._visible = false;
         }
         else if(handShootFrontCache._visible)
         {
            handShootFrontCache.myGun.myHand._visible = false;
            handShootFrontCache.myGun.myHand2._visible = false;
            inChar.mySprite.myHand._visible = true;
            handNoneBackCache._visible = true;
            inChar.mySprite.myHand2._visible = false;
         }
         if(inChar.handSpriteFrame != undefined)
         {
            if(inChar.mySprite.myHand._currentframe != inChar.handSpriteFrame)
            {
               inChar.mySprite.myHand.gotoAndStop(inChar.handSpriteFrame);
            }
            if(inChar.mySprite.myHand.myHand._currentframe != inChar.handSpriteFrame)
            {
               inChar.mySprite.myHand.myHand.gotoAndStop(inChar.handSpriteFrame);
            }
         }
      }

      if(inChar.mySprite.myHand2 != undefined)
      {
         if(inChar.myDataRef.noHands)
         {
            inChar.mySprite.myHand2._visible = false;
         }
         else if(handShootBackCache._visible)
         {
            handShootBackCache.myGun.myHand._visible = false;
            handShootBackCache.myGun.myHand2._visible = false;
            inChar.mySprite.myHand2._visible = true;
            handNoneFrontCache._visible = true;
            inChar.mySprite.myHand._visible = false;
         }
         if(inChar.handSpriteFrame != undefined)
         {
            if(inChar.mySprite.myHand2._currentframe != inChar.handSpriteFrame)
            {
               inChar.mySprite.myHand2.gotoAndStop(inChar.handSpriteFrame);
            }
            if(inChar.mySprite.myHand2.myHand._currentframe != inChar.handSpriteFrame)
            {
               inChar.mySprite.myHand2.myHand.gotoAndStop(inChar.handSpriteFrame);
            }
         }
      }
   }

   static function adjustSprite(inChar)
   {
      // 05/12/2026 dyzqy: Reset cached parts so spawns and room transitions work correctly ;^;
      inChar.lastPartNoneBack = undefined;
      inChar.lastPartNoneFront = undefined;
      inChar.lastPartShootBack = undefined;
      inChar.lastPartShootFront = undefined;
      inChar.lastBackupType = undefined;
      inChar.lastBackupWeapon = undefined;
      inChar.lastMaskFrame = undefined;
      inChar.lastMeleeWeapon = undefined;

      MadnessCharacter.updateCometics(inChar);

      var headCache = inChar.mySprite.myHead.myPart;
      var bodyCache = inChar.mySprite.myBody.myPart;
      var handNoneFrontCache = inChar.mySprite.handNone_front;
      var handShootFrontCache = inChar.mySprite.handShoot_front;
      var handNoneBackCache = inChar.mySprite.handNone_back;
      var handShootBackCache = inChar.mySprite.handShoot_back;

      MadnessCharacter.updateWeaponParts(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);
      MadnessCharacter.updateFacing(inChar,headCache,bodyCache);
      MadnessCharacter.updateHandVisibility(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);
      MadnessCharacter.applyHandSkins(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);

      var _loc2_ = inChar.myDataRef.myWeapons[inChar.myWeapon];
      inChar.lastWeapon = inChar.myWeapon;
      inChar.lastIsFacingRight = inChar.isFacingRight;
      inChar.lastFacingOpposite = inChar.facingOpposite;
      inChar.lastIsReloading = (_loc2_ != undefined && inChar.reloadTimer > -1);
      inChar.lastBlocking = inChar.blocking;
      inChar.lastStatus = inChar.myStatus;
      inChar.lastIsAimingOrFiring = (inChar.aimTimer > -1 || _loc2_ != undefined && inChar.rofTimer < _loc2_.myROF + inChar.shootWaitBuffer && (inChar.myStatus == "incap" || inChar.myStatus == "cover" || inChar.myStatus == "idle" || inChar.myStatus == "run" || inChar.myStatus == "backtrack" || inChar.myStatus == "dash" || inChar.myStatus == "tactics"));
      inChar.lastHeadDamage = inChar.headDamage;
      inChar.lastHeadSpray = inChar.headSpray;
      inChar.lastBodyDamage = inChar.bodyDamage;
      inChar.lastBodySpray = inChar.bodySpray;
      inChar.lastHat = inChar.myHat;
      inChar.lastMask = inChar.myMask;
      inChar.lastMouth = inChar.myMouth;
      inChar.lastShirt = inChar.myShirt;
      inChar.lastHatIntegrity = inChar.myDataRef.myHat[inChar.myHat].myIntegrity;
      inChar.lastShirtIntegrity = inChar.myDataRef.myShirt[inChar.myShirt].myIntegrity;

      MadnessCharacter.adjustSpriteUpdate(inChar);
   }
   static function correctOrientation(inChar)
   {
      var headCache = inChar.mySprite.myHead.myPart;
      var bodyCache = inChar.mySprite.myBody.myPart;
      var handNoneFrontCache = inChar.mySprite.handNone_front;
      var handShootFrontCache = inChar.mySprite.handShoot_front;
      var handNoneBackCache = inChar.mySprite.handNone_back;
      var handShootBackCache = inChar.mySprite.handShoot_back;

      MadnessCharacter.updateFacing(inChar,headCache,bodyCache);
      MadnessCharacter.updateHandVisibility(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);
      MadnessCharacter.applyHandSkins(inChar,handNoneFrontCache,handShootFrontCache,handNoneBackCache,handShootBackCache);
   }
   // 09/12/2026 dyzqy: Instead of repeating the same thing every single time, it is better to set headcache and all its children in one function
   //                   Because in the end, when you change the frame of headcache, you need to update the frames all children accordingly.
   static function headGotoAndStop(inChar, headCache)
   {
      if(!inChar._visible) return;
      if(inChar.myDataRef.headType == undefined) return;
      if(headCache == undefined)
      {
         headCache = inChar.mySprite.myHead.myPart;
      }

      var _loc1_:Boolean = false;
      var headExtraFrame:Boolean = !inChar.isFacingRight && !inChar.facingOpposite || inChar.isFacingRight && inChar.facingOpposite;
      if(inChar.lastHeadType != inChar.myDataRef.headType || inChar.headBaseFrame == undefined)
      {
         headCache.gotoAndStop(inChar.myDataRef.headType);
         inChar.headBaseFrame = headCache._currentframe;
         inChar.lastHeadType = inChar.myDataRef.headType;

         if(headExtraFrame) headCache.nextFrame();
         _loc1_ = true;
      }
      else
      {
         var targetHead:Number = inChar.headBaseFrame + (headExtraFrame ? 1 : 0);
         if(headCache._currentframe != targetHead)
         {
            headCache.gotoAndStop(targetHead);
            _loc1_ = true;
         }
      }

      var targetFrame:Number = 1 + inChar.headDamage * 5 + inChar.headSpray;
      // 10/12/2026 dyzqy: Fixed a bug where NaN headSpray value caused the head injuries of zombies(and rarely of normal units) to flash
      if(isNaN(targetFrame)) targetFrame = 1;

      if(headCache.headSprite._currentframe != targetFrame || _loc1_)
      {
         headCache.headSprite.gotoAndStop(targetFrame);
      }

      if(headCache.myHat._visible || headCache.myHat2._visible)
      {
         var hatObj = inChar.myDataRef.myHat[inChar.myHat];
         if(inChar.lastHatType != hatObj.myType || inChar.hatTypeFrame == undefined)
         {
            headCache.myHat.gotoAndStop(hatObj.myType);
            headCache.myHat2.gotoAndStop(hatObj.myType);
            inChar.hatTypeFrame = headCache.myHat._currentframe;
            inChar.lastHatType = hatObj.myType;
         }
         else
         {
            if(headCache.myHat._currentframe != inChar.hatTypeFrame)
            {
               headCache.myHat.gotoAndStop(inChar.hatTypeFrame);
            }
            if(headCache.myHat2._currentframe != inChar.hatTypeFrame)
            {
               headCache.myHat2.gotoAndStop(inChar.hatTypeFrame);
            }
         }
         var hatIntegrity:Number = Math.ceil(hatObj.myIntegrity);
         if(headCache.myHat.inHat._currentframe != hatIntegrity)
         {
            headCache.myHat.inHat.gotoAndStop(hatIntegrity);
         }
         if(headCache.myHat2.inHat._currentframe != hatIntegrity)
         {
            headCache.myHat2.inHat.gotoAndStop(hatIntegrity);
         }
      }

      if(headCache.myMouth._visible)
      {
         var mouthObj = inChar.myDataRef.myMouth[inChar.myMouth];
         if(inChar.lastMouthType != mouthObj.myType || inChar.mouthTypeFrame == undefined)
         {
            headCache.myMouth.gotoAndStop(mouthObj.myType);
            inChar.mouthTypeFrame = headCache.myMouth._currentframe;
            inChar.lastMouthType = mouthObj.myType;
         }
         else if(_loc1_ || headCache.myMouth._currentframe != inChar.mouthTypeFrame)
         {
            headCache.myMouth.gotoAndStop(inChar.mouthTypeFrame);
         }
      }

      if(headCache.myMask._visible)
      {
         var maskObj = inChar.myDataRef.myMask[inChar.myMask];
         if(maskObj != undefined)
         {
            var targetMaskFrame:String = maskObj.myType;
            if(maskObj.flipMe)
            {
               if(inChar.isFacingRight)
               {
                  targetMaskFrame += "_R";
               }
               else
               {
                  targetMaskFrame += "_L";
               }
            }
            if(inChar.lastMaskFrame != targetMaskFrame)
            {
               headCache.myMask.gotoAndStop(targetMaskFrame);
               inChar.lastMaskFrame = targetMaskFrame;
            }
         }
      }
   }
   static function bodyGotoAndStop(inChar, bodyCache)
   {
      if(!inChar._visible) return;
      if(bodyCache == undefined)
      {
         bodyCache = inChar.mySprite.myBody.myPart;
      }

      var _loc1_:Boolean = false;
      var _loc2_ = inChar.myDataRef.myWeapons[inChar.myWeapon];
      var bodyExtraFrame:Boolean = !inChar.isFacingRight || inChar.isFacingRight && _loc2_.twoHand && (inChar.myAimX <= inChar._x && inChar.isFacingRight || inChar.myAimX >= inChar._x && !inChar.isFacingRight) && inChar.reloadTimer == -1;
      if(inChar.lastBodyType != inChar.myDataRef.bodyType || inChar.bodyBaseFrame == undefined)
      {
         bodyCache.gotoAndStop(inChar.myDataRef.bodyType);
         inChar.bodyBaseFrame = bodyCache._currentframe;
         inChar.lastBodyType = inChar.myDataRef.bodyType;

         if(bodyExtraFrame) bodyCache.nextFrame();
         if(bodyCache.teamColor._visible) bodyCache.teamColor.gotoAndStop("green");
         _loc1_ = true;
      }
      else
      {
         var targetFrame:Number = inChar.bodyBaseFrame + (bodyExtraFrame ? 1 : 0);
         if(bodyCache._currentframe != targetFrame)
         {
            bodyCache.gotoAndStop(targetFrame);
            if(bodyCache.teamColor._visible) bodyCache.teamColor.gotoAndStop("green");

            _loc1_ = true;
         }
      }

      var targetFrame:Number = 1 + inChar.bodyDamage * 5 + inChar.bodySpray;
      // 10/12/2026 dyzqy: Fixed a bug where NaN headSpray value caused the head injuries of zombies(and rarely of normal units) to flash
      if(isNaN(targetFrame)) targetFrame = 1;

      if(bodyCache.bodySprite._currentframe != targetFrame || _loc1_) bodyCache.bodySprite.gotoAndStop(targetFrame);

      if(bodyCache.myShirt._visible)
      {
         var shirtObj = inChar.myDataRef.myShirt[inChar.myShirt];
         if(inChar.lastShirtType != shirtObj.myType || inChar.shirtTypeFrame == undefined)
         {
            bodyCache.myShirt.gotoAndStop(shirtObj.myType);
            inChar.shirtTypeFrame = bodyCache.myShirt._currentframe;
            inChar.lastShirtType = shirtObj.myType;
         }
         else if(bodyCache.myShirt._currentframe != inChar.shirtTypeFrame)
         {
            bodyCache.myShirt.gotoAndStop(inChar.shirtTypeFrame);
         }
         var shirtIntegrity:Number = Math.ceil(shirtObj.myIntegrity);
         if(bodyCache.myShirt.inShirt._currentframe != shirtIntegrity)
         {
            bodyCache.myShirt.inShirt.gotoAndStop(shirtIntegrity);
         }
      }

      var _loc3_ = undefined;
      if(inChar.myWeapon == 0) _loc3_ = 1;
      else if(inChar.myWeapon == 1) _loc3_ = 0;
      else if(inChar.myWeapon == 2) _loc3_ = 99;

      var backupWeapon = inChar.myDataRef.myWeapons[_loc3_];
      if(bodyCache.myBackup._visible)
      {
         if(inChar.lastBackupType != backupWeapon.myType)
         {
            bodyCache.myBackup.gotoAndStop(backupWeapon.myType);
            inChar.lastBackupType = backupWeapon.myType;
         }
      }
      if(inChar.lastBackupWeapon != backupWeapon)
      {
         bodyCache.myBackup.myGun = backupWeapon;
         ItemGenerator.setItemSprite(bodyCache.myBackup.mySprite,backupWeapon);
         inChar.lastBackupWeapon = backupWeapon;
      }
   }
   static function setPerspectiveScale(inX, inY, inRoom)
   {
      var _loc5_ = 100;
      if(inRoom.amStairs)
      {
         var _loc7_ = SwainMath.get_distance2(inX,inY,inRoom.myDL._x,inRoom.myDL._y) + SwainMath.get_distance2(inX,inY,inRoom.myUL._x,inRoom.myUL._y);
         var _loc9_ = SwainMath.get_distance2(inX,inY,inRoom.myDR._x,inRoom.myDR._y) + SwainMath.get_distance2(inX,inY,inRoom.myUR._x,inRoom.myUR._y);
         var _loc3_ = 1 - (_loc7_ - inRoom.leftWidth) / (inRoom.upWidth + inRoom.downWidth - inRoom.leftWidth);
         var _loc2_ = 1 - (_loc9_ - inRoom.rightWidth) / (inRoom.upWidth + inRoom.downWidth - inRoom.rightWidth);
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
         }
         if(_loc3_ > 1)
         {
            _loc3_ = 1;
         }
         var _loc8_ = inRoom.myDL._y * _loc3_ + inRoom.myDR._y * _loc2_;
         _loc5_ = 100 - (_loc8_ - inY + inRoom.ystart) / 15;
      }
      else
      {
         _loc5_ = 100 - (inRoom.myDL._y - inY + inRoom.ystart) / 15;
      }
      return _loc5_;
   }
   function attractToDoor(inDoor)
   {
      this.attractToMC(inDoor,"door");
      this.targetDoor = inDoor;
      this.myMission = "leave";
      this.doorLock = true;
      if(this.myRoster == MadnessRoster.playerRoster)
      {
         this._parent.followDoor = inDoor;
      }
      inDoor.keepDoorOpen(this.myDataRef);
   }
   function attractToMC(inMC, inInteractType)
   {
      this.myAimX = inMC._x;
      this.myAimY = inMC._y - 60;
      this.interactType = inInteractType;
      this.targetLock = true;
      this.ignoreRooms = false;
      this.intendedTarget = inMC;
      this.intendedX = this.intendedTarget._x;
      this.intendedY = this.intendedTarget._y;
      this.intendedRoom = this._parent.determineRoom(this.intendedX,this.intendedY);
      this.testAddToLockList(this.interactType,this.targetLock,this.intendedTarget,this.intendedX,this.intendedY);
   }
   static function setMyDepth(inMC, inNum)
   {
      // 09/12/2026 dyzqy: No need to update the z value if offscreen! Should save some ms
      if(!inMC._visible) return;

      var _loc2_ = 1;
      if(inMC.myDataRef.myScale != undefined)
      {
         _loc2_ /= inMC.myDataRef.myScale;
      }
      var _loc3_ = Math.floor(inNum * _loc2_ * 1000) + 100;
      var _loc4_ = inMC._parent;
      while(_loc4_.getInstanceAtDepth(_loc3_) != undefined)
      {
         _loc3_--;
      }
      if (inMC.getDepth() != _loc3_)
      {
         inMC.swapDepths(_loc3_);
      }
   }
   function findClosestObstacle()
   {
      var _loc2_ = undefined;
      var _loc7_ = undefined;
      var _loc6_ = 999999999;
      var _loc5_ = undefined;
      var _loc4_ = new Array();
      var _loc3_ = 0;
      while(_loc3_ < MadnessObstacle.allObstacles.length)
      {
         _loc2_ = MadnessObstacle.allObstacles[_loc3_];
         if(_loc2_.myHealth > 0 && _loc2_.inUse == undefined && _loc2_.amCover)
         {
            if(this._x < _loc2_._x + _loc2_.myWidth / 2 + this.myWidth / 2 + _loc2_.zoneWidth && this._x > _loc2_._x - _loc2_.myWidth / 2 - this.myWidth / 2 - _loc2_.zoneWidth && this._y < _loc2_._y + _loc2_.myDepth / 2 + _loc2_.zoneDepth && this._y > _loc2_._y - _loc2_.myDepth / 2 - _loc2_.zoneDepth)
            {
               _loc4_.push(_loc2_);
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc4_.length == 1)
      {
         _loc7_ = _loc4_[0];
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc5_ = SwainMath.get_distance(this,_loc4_[_loc3_]);
            if(_loc5_ < _loc6_)
            {
               _loc6_ = _loc5_;
               _loc7_ = _loc4_[_loc3_];
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      return _loc7_;
   }
   function findClosestPickup(inPlayer)
   {
      var _loc2_ = undefined;
      var _loc8_ = undefined;
      var _loc6_ = 999999999;
      var _loc5_ = undefined;
      var _loc4_ = new Array();
      var _loc3_ = 0;
      while(_loc3_ < MadnessParticle.allPickups.length)
      {
         _loc2_ = MadnessParticle.allPickups[_loc3_];
         if(!inPlayer && this._x < _loc2_._x + 255 && this._x > _loc2_._x - 255 && this._y < _loc2_._y + 235 && this._y > _loc2_._y - 235 || inPlayer && this._x < _loc2_._x + 55 && this._x > _loc2_._x - 55 && this._y < _loc2_._y + 35 && this._y > _loc2_._y - 35)
         {
            _loc4_.push(_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc4_.length == 1)
      {
         _loc8_ = _loc4_[0];
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc5_ = SwainMath.get_distance(this,_loc4_[_loc3_]);
            if(_loc5_ < _loc6_)
            {
               _loc6_ = _loc5_;
               _loc8_ = _loc4_[_loc3_];
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      return _loc8_;
   }
   function returnInvertValid()
   {
      return this.reloadTimer == -1 && (this.myAimX <= this._x && this.isFacingRight || this.myAimX >= this._x && !this.isFacingRight);
   }
   function swapGear()
   {
      this.myWeapon = 1 - this.myWeapon;
      this.myDataRef.myWeapon = this.myWeapon;
      this.rofTimer = 300;
   }
   function hitTactics(inWeapon, inAttacker, inBlock, inKillShot, inRange)
   {
      var _loc2_ = inWeapon.myROF / 6 * inAttacker.myDataRef.modHurtTactics;
      if(inWeapon.myCat == "rifle")
      {
         _loc2_ *= 2;
      }
      if(inWeapon.myCat == "smg")
      {
         _loc2_ *= 1.2;
      }
      if(inWeapon.myCat == "shotgun")
      {
         _loc2_ *= 1;
      }
      if(inWeapon.myCat == "pistol" || inWeapon.myCat == "revolver")
      {
         _loc2_ *= 1;
      }
      if(inWeapon.myCat == "heavy")
      {
         _loc2_ *= 0.5;
      }
      if(inWeapon.myCat == "electric")
      {
         _loc2_ *= 6;
      }
      this.tacDisplayTimer = 20;
      if(!inRange)
      {
         if(MadnessDataFile.havePerk("perkLowAcc3",this.myDataRef))
         {
            _loc2_ *= 0.5;
         }
         else if(MadnessDataFile.havePerk("perkLowAcc1",this.myDataRef))
         {
            _loc2_ *= 0.5;
         }
         else
         {
            _loc2_ *= 0.9;
         }
      }
      if(MadnessDataFile.havePerk("perkLowAcc2",this.myDataRef) && inWeapon.myCat == "melee")
      {
         _loc2_ *= 0.5;
      }
      if(MadnessDataFile.havePerk("perkCoverShoot",this.myDataRef) && this.targetObstacle.inUse == this && (this._x < this.targetObstacle._x && inAttacker._x > this.targetObstacle || this._x > this.targetObstacle._x && inAttacker._x < this.targetObstacle))
      {
         _loc2_ *= 0.5;
      }
      if(this.myDataRef.amSpecial && this.myStatus.substr(0,4) == "stun")
      {
         _loc2_ = 0;
      }
      if(inAttacker._x > this._x && (!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite) || inAttacker._x < this._x && (this.isFacingRight && !this.facingOpposite || !this.isFacingRight && this.facingOpposite))
      {
         _loc2_ *= 1.5;
      }
      if(inBlock)
      {
         _loc2_ *= 0.25;
      }
      if(this.mySpeedRight == 0 && this.mySpeedDown == 0 && !inBlock)
      {
         if(inWeapon.myCat == "smg" && MadnessDataFile.havePerk("perkSMGTacDamage",this.myDataRef))
         {
            _loc2_ *= 1.2;
         }
         if(inWeapon.myCat == "rifle" && MadnessDataFile.havePerk("perkRifleTacDamage",this.myDataRef))
         {
            _loc2_ *= 1.2;
         }
         _loc2_ *= 2;
      }
      if(inAttacker.myDataRef.amZombie)
      {
         _loc2_ *= 2;
      }
      if(this.myRoster == MadnessRoster.playerRoster && MadnessGameSelect.gameMode == "story")
      {
         _loc2_ = _loc2_ / 2 + _loc2_ * MadnessCharacter.damageDifficultyMod / 2;
      }
      this.myTactics -= _loc2_;
      if(_loc2_ > 0)
      {
         this.tacTimer = 0;
      }
      if(this.myTactics <= 0)
      {
         this.myTactics = 0;
      }
   }
   function damageMelee(inWeapon)
   {
      if(inWeapon.myCat == "melee" && inWeapon.myTag != "Unarmed")
      {
         inWeapon.myHealth -= 1;
         ItemGenerator.setItemSprite(this.mySprite.handNone_front.myGun,this.myDataRef.myWeapons[this.myWeapon]);
         ItemGenerator.setItemSprite(this.mySprite.handNone_back.myGun,this.myDataRef.myWeapons[this.myWeapon]);
         ItemGenerator.setItemSprite(this.mySprite.handShoot_front.myGun,this.myDataRef.myWeapons[this.myWeapon]);
         ItemGenerator.setItemSprite(this.mySprite.handShoot_back.myGun,this.myDataRef.myWeapons[this.myWeapon]);
         if(inWeapon.myHealth <= inWeapon.myHealthMax * 0.12 && inWeapon.broken == false)
         {
            inWeapon.broken = true;
            this.weaponBreakParticle(inWeapon);
         }
         if(inWeapon.myHealth <= 0)
         {
            this.myDataRef.myWeapons[this.myWeapon] = undefined;
            this.myStatus = "stun" + String(SwainMath.randomNumber(1,3));
            this.mySprite.gotoAndStop(this.myStatus);
            this.playSound("break");
         }
      }
   }
   function weaponBreakParticle(inWeapon)
   {
      if(this.amPlayer || !this.amPlayer && this._x > this._parent.myFollowTarget._x - 400 && this._x < this._parent.myFollowTarget._x + 400)
      {
         var _loc2_ = undefined;
         if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
         {
            _loc2_ = -1;
         }
         else
         {
            _loc2_ = 1;
         }
         var _loc3_ = SwainMath.randomNumber(-800,800) / 100;
         this._parent.createParticle(inWeapon.myType,"melee_piece",this._x + 28 * _loc2_,SwainMath.get_position(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),this.myAimX,this.myAimY),35,"y"),SwainMath.randomNumber(-60,-30) / 10 * _loc2_,SwainMath.randomNumber(-250,-150) / 10,SwainMath.calculate_rotation(this._x,this._y - this.myDataRef.myShootHeight * (this._yscale / 100),this.myAimX,this.myAimY),SwainMath.randomNumber(-900,900) / 10,0.7,this._y + _loc3_,100,this._yscale * _loc2_,true,90);
      }
   }
   function spitBlood(inMajor)
   {
      if(this.isFacingRight)
      {
         this.isFacingRight = false;
      }
      else
      {
         this.isFacingRight = true;
      }
      var _loc2_ = 0;
      while(_loc2_ < 3)
      {
         if(this.isFacingRight)
         {
            this.makeSparks(this._x - (this.mySprite._x + this.mySprite.myHead._x + 10),this._y + (this.mySprite._y + this.mySprite.myHead._y + 12),this._y,"drops_" + this.myDataRef.myBlood);
         }
         else
         {
            this.makeSparks(this._x + (this.mySprite._x + this.mySprite.myHead._x + 10),this._y + (this.mySprite._y + this.mySprite.myHead._y + 12),this._y,"drops_" + this.myDataRef.myBlood);
         }
         if(!inMajor)
         {
            _loc2_ = 4;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(this.isFacingRight)
      {
         this.isFacingRight = false;
      }
      else
      {
         this.isFacingRight = true;
      }
      if(inMajor)
      {
         if(!this.isFacingRight)
         {
            this._parent.createEffect(this._x - (this.mySprite._x + this.mySprite.myHead._x + 14),this._y + (this.mySprite._y + this.mySprite.myHead._y + 13),"blood" + String(SwainMath.randomNumber(4,6)) + "_" + this.myBlood,100,100,-90);
         }
         else
         {
            this._parent.createEffect(this._x + (this.mySprite._x + this.mySprite.myHead._x + 14),this._y + (this.mySprite._y + this.mySprite.myHead._y + 13),"blood" + String(SwainMath.randomNumber(4,6)) + "_" + this.myBlood,100,100,90);
         }
      }
   }
   function useActivator()
   {
      this.targetActivator.activateMe();
   }
   function checkWhipRange()
   {
      if(!MadnessDataFile.havePerk("perkMeleePistolWhip",this.myDataRef) || this.lifeSpan < 45)
      {
         return false;
      }
      var _loc2_ = undefined;
      var _loc4_ = 0;
      while(_loc4_ < MadnessCharacter.allRosters.length)
      {
         var _loc3_ = 0;
         while(_loc3_ < MadnessCharacter.allRosters[_loc4_].myActiveMembers.length)
         {
            _loc2_ = MadnessCharacter.allRosters[_loc4_].myActiveMembers[_loc3_].mySprite;
            if(_loc2_.myFaction != this.myFaction)
            {
               if(_loc2_.myHealth > 0 && !_loc2_.amDodging)
               {
                  if(_loc2_._x > this._x && _loc2_._x < this._x + this.myDataRef.myUnarmed.myRange * this.myDataRef.myScale * 0.8 && (this.isFacingRight && !this.facingOpposite || !this.isFacingRight && this.facingOpposite) || _loc2_._x < this._x && _loc2_._x > this._x - this.myDataRef.myUnarmed.myRange * this.myDataRef.myScale * 0.8 && (!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite))
                  {
                     if(this.inMeleeRange(_loc2_))
                     {
                        return true;
                     }
                  }
               }
            }
            _loc3_ = _loc3_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      return false;
   }
   function inMeleeRange(inTarget)
   {
      if(this.amPlayer)
      {
         return this._y > inTarget._y - 40 && this._y < inTarget._y + 40;
      }
      return this._y > inTarget._y - 20 * this.myDataRef.myScale && this._y < inTarget._y + 20 * this.myDataRef.myScale;
   }
   function inMeleeRangeAI(inTarget)
   {
      return this._y > inTarget._y - 40 + inTarget.mySpeedDown * 3 * this.slowmoSpeedMod * this.myDataRef.myScale && this._y < inTarget._y + 40 + inTarget.mySpeedDown * 3 * this.slowmoSpeedMod * this.myDataRef.myScale;
   }
   function shakeyCam(inNum)
   {
      this._parent.shakeyCam(inNum);
   }
   function amDead()
   {
      this.gotoAndStop(this._totalframes);
   }
   static function myPartOn(inPart, inValue, inCount)
   {
      if(inCount == undefined || inCount == 0)
      {
         inCount = 0;
         inPart.stop();
      }
      if(inCount == 6)
      {
         return false;
      }
      if(inPart._parent.myDataRef.myWeapons[inPart._parent.myWeapon] != undefined)
      {
         return inPart._parent.myDataRef.myWeapons[inPart._parent.myWeapon][inValue];
      }
      if(inPart._parent.myGun.myName != undefined)
      {
         return inPart._parent.myGun[inValue];
      }
      return MadnessCharacter.myPartOn(inPart._parent,inValue,inCount + 1);
   }
   function pickupGun()
   {
      this.myDataRef.myWeapons[this.myWeapon] = this.targetPickup.myGun;
      MadnessParticle.removePickup(this.targetPickup);
      if(this.myDataRef.myWeapons[this.myWeapon].melee)
      {
         this.playSound("swapmelee");
      }
      else if(this.myDataRef.myWeapons[this.myWeapon] != undefined)
      {
         this.playSound("swapgun");
      }
      if(MadnessLevel.currentLevel.myWorld == 0 && MadnessLevel.currentLevel.myLevel == 7 && this.myDataRef.myWeapons[this.myWeapon].myType == "binarysword")
      {
         MadnessMedals.unlockMedal("saviorsword");
      }
   }
   function initiatePickup()
   {
      this.targetLock = false;
      this.myStatus = "pickup";
      this.mySpeedDown = 0;
      this.mySpeedRight = 0;
      this.targetLock = false;
   }
   function throwWeapon()
   {
      var _loc6_ = this.myDataRef.myWeapons[this.myWeapon];
      if(_loc6_ != undefined)
      {
         var _loc3_ = undefined;
         if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
         {
            _loc3_ = -1;
         }
         else
         {
            _loc3_ = 1;
         }
         var _loc7_ = SwainMath.randomNumber(-300,300) / 100;
         var _loc4_ = 10;
         if(this.myDataRef.myWeapons[this.myWeapon].melee)
         {
            _loc4_ = 70;
         }
         var _loc8_ = - (25 + this.myDataRef.statSTR / 2 + 10 * Number(this.myDataRef.myWeapons[this.myWeapon].melee)) + (30 + this.myDataRef.statSTR / 2) * ((Math.abs(SwainMath.calculate_rotation(this._x,this._y,this.myAimX,this.myAimY)) - 20) / 90);
         var _loc9_ = (25 + this.myDataRef.statSTR / 2 + 10 * Number(this.myDataRef.myWeapons[this.myWeapon].melee)) * (90 - SwainMath.getRotDistance(Math.abs(SwainMath.calculate_rotation(this._x,this._y,this.myAimX,this.myAimY)),90)) / 90;
         // 12/12/2026 dyzqy: Replace Object with a static var!
         var _loc5_ = undefined;
         if(this.mySprite.myHand)
         {
            _loc5_ = this.mySprite.myHand;
         }
         else
         {
            _loc5_ = this.mySprite.myHand2;
         }
         MadnessCharacter.point.x = 0;
         MadnessCharacter.point.y = 0;
         _loc5_.localToGlobal(MadnessCharacter.point);
         this._parent.globalToLocal(MadnessCharacter.point);
         this.myDataRef.myWeapons[this.myWeapon].myThrowerFaction = this.myFaction;
         this._parent.createParticle(_loc6_.myType,"thrown",MadnessCharacter.point.x,MadnessCharacter.point.y,_loc9_ * _loc3_,_loc8_,-20 * _loc3_ + SwainMath.randomNumber(-100,100) / 10,_loc4_ * _loc3_,0.5,this._y + _loc7_,100,this._yscale * _loc3_,true,90,this.myDataRef.myWeapons[this.myWeapon]);
         if(this.myRoster != MadnessRoster.playerRoster && this.myDataRef.myWeapons[this.myWeapon].myClips > 0)
         {
            this.myDataRef.myWeapons[this.myWeapon].myClips = 0;
         }
         if(this.myDataRef.myWeapons[this.myWeapon].amHook)
         {
            this.thrownHook = true;
         }
         this.myDataRef.myWeapons[this.myWeapon] = undefined;
      }
   }
   function launchGrenade()
   {
      var _loc3_ = undefined;
      if(!this.isFacingRight && !this.facingOpposite || this.isFacingRight && this.facingOpposite)
      {
         _loc3_ = -1;
      }
      else
      {
         _loc3_ = 1;
      }
      var _loc5_ = SwainMath.randomNumber(-300,300) / 100;
      var _loc6_ = 4;
      var _loc7_ = -45 + 45 * ((Math.abs(this._parent.playerAim._rotation) - 20) / 90);
      var _loc8_ = 40 * Math.abs(this._parent.playerAim._rotation / 90);
      // 12/12/2026 dyzqy: Replace Object with a static var!
      var _loc4_ = undefined;
      if(this.mySprite.handShoot_front._visible)
      {
         _loc4_ = this.mySprite.handShoot_front;
      }
      else
      {
         _loc4_ = this.mySprite.handShoot_back;
      }
      MadnessCharacter.point.x = 0;
      MadnessCharacter.point.y = 0;
      _loc4_.myGun.myShootPoint.localToGlobal(MadnessCharacter.point);
      this._parent.globalToLocal(MadnessCharacter.point);
      this._parent.createParticle(this.myDataRef.myWeapons[this.myWeapon].myDamageType,"projectile",MadnessCharacter.point.x,MadnessCharacter.point.y,_loc8_ * _loc3_,_loc7_,this._parent.playerAim._rotation,_loc6_ * _loc3_,0.5,this._y + _loc5_,100,this._yscale * _loc3_,true,90,this.myDataRef.myWeapons[this.myWeapon]);
   }
   function applyKnockback(inSource, inPower, inReverseBlast)
   {
      if(this.myHealth > 0 && !this.noDamage && (inSource.myDataRef.myScale >= this.myDataRef.myScale || !this.myDataRef.bulletEater) && this.myStatus != "restrained")
      {
         this.myStatus = "knockback";
         this.dropGun();
         if(inSource._x < this._x && !this.isFacingRight || inSource._x > this._x && this.isFacingRight)
         {
            this.mySubStatus = "_1";
         }
         else
         {
            this.mySubStatus = "_2";
         }
         if(this.myDataRef.amZombie)
         {
            this.mySubStatus = "_zombie" + this.mySubStatus;
         }
         else if(this.myDataRef.headGearResurrect && this.myHealth == 1)
         {
            this.mySubStatus = "_res" + this.mySubStatus;
         }
         else if(this.myDataRef.noHands)
         {
            this.mySubStatus = "_nohands" + this.mySubStatus;
         }
         if(inSource._x < this._x)
         {
            this.mySpeedRight = inPower;
         }
         else
         {
            this.mySpeedRight = - inPower;
         }
         if(inReverseBlast)
         {
            this.mySpeedRight *= -1;
         }
      }
   }
   function meleeHealthHit(inAttacker, inWeapon)
   {
      if(this.myDataRef.myHat[0] != undefined && this.myDataRef.disarmHelm || this.blocking && this.freakOutTimer == 0)
      {
         this.meleeHealth -= 1;
         this.meleeHealthTimer = 90;
      }
      if(this.meleeHealth == 0 && this.myHealth > 0)
      {
         if(this.blocking)
         {
            this.disarmGun();
            this.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
         }
         else if(this.myDataRef.myHat[0] != undefined)
         {
            this.myDataRef.myHat[0].myIntegrity--;
            if(this.myDataRef.myHat[0].myIntegrity == 0)
            {
               this.disarmArmor(this.myDataRef.myHat[0]);
               if(this.myDataRef.amZombie || this.myDataRef.amAbom)
               {
                  this.myStatus = "stun_parry" + SwainMath.randomNumber(1,2);
               }
               else
               {
                  this.myStatus = "stun_helmet";
               }
            }
            else if(this.myDataRef.freakOut)
            {
               this.freakOutTimer = 300;
            }
         }
         this.meleeHealthTimer = 500;
         this.meleeHealth = 999;
         if(inAttacker.myDataRef.myScale >= this.myDataRef.myScale)
         {
            this.applyKnockback(inAttacker,15,false);
         }
         else if(this.myStatus.substr(0,4) != "stun")
         {
            this.mySprite.gotoAndStop("idle");
            this.myStatus = "stun" + SwainMath.randomNumber(4,5);
            this.mySprite.gotoAndStop(this.myStatus);
         }
         this.meleeHealth = this.myDataRef.meleeHealth;
      }
   }
   function determineGameSpeed()
   {
      this.myGameSpeed = _root.myGameSpeed;
      if(this.myStatus == "swap" && MadnessDataFile.havePerk("perkReload1",this.myDataRef))
      {
         this.myGameSpeed = this.myGameSpeed + 1;
      }
      if(this.slowMoActive && (this.myStatus.substr(0,5) == "melee" || this.myStatus.substr(0,7) == "unarmed") && MadnessDataFile.havePerk("perkBulletTime2",this.myDataRef))
      {
         this.myGameSpeed = this.myGameSpeed + 1;
      }
      if(this.myDataRef.myWeapons[this.myWeapon] == undefined && this.myStatus.substr(0,7) == "unarmed")
      {
         if(MadnessDataFile.havePerk("perkUnarmedSpeed3",this.myDataRef))
         {
            this.myGameSpeed = this.myGameSpeed + 1;
         }
         else if(MadnessDataFile.havePerk("perkUnarmedSpeed2",this.myDataRef) && this.mySprite._currentframe >= this.mySprite._totalframes - 8 && this.mouseHold)
         {
            this.myGameSpeed = this.myGameSpeed + 1;
         }
         else if(MadnessDataFile.havePerk("perkUnarmedSpeed1",this.myDataRef) && this.mySprite._currentframe >= this.mySprite._totalframes - 4 && this.mouseHold)
         {
            this.myGameSpeed = this.myGameSpeed + 1;
         }
      }
      if(this.meleeCombos <= 2 && this.myStatus.substr(0,5) == "melee" && this.mySprite._currentframe >= this.mySprite._totalframes - 7 && this.mouseHold)
      {
         this.myGameSpeed = this.myGameSpeed + 1;
      }
      if(this.myDataRef.amSlow)
      {
         this.myGameSpeed = 0;
      }
      if(this.slowMoActive && (this.myStatus == "run" || this.myStatus == "backtrack" || this.myStatus == "dash" || this.myStatus == "idle" || this.myStatus == "dodge") && (MadnessDataFile.havePerk("perkBulletTime1",this.myDataRef) || MadnessDataFile.havePerk("perkBulletTime4",this.myDataRef)))
      {
         this.myGameSpeed = this.myGameSpeed + 1;
      }
      this.slowmoSpeedMod = 0.4 + 0.6 * this.myGameSpeed;
      this.heavySpeedMod = 1;
      if(this.myDataRef.myWeapons[this.myWeapon].amHeavy && this.myDataRef.myScale <= 1)
      {
         this.heavySpeedMod = 0.7;
      }
      if(this.slowMoActive && MadnessDataFile.havePerk("perkBulletTime4",this.myDataRef))
      {
         this.slowmoSpeedMod += 0.3;
      }
   }
   function takeCover(inObs)
   {
      if(inObs != undefined)
      {
         this.myStatus = "cover";
         this.actionTimer = 0;
         this.mySpeedRight = 0;
         this.mySpeedDown = 0;
         this.toggleGuard = false;
         inObs.inUse = this;
      }
   }
   function deserterSurrender()
   {
      if(this.myRoster != this._parent.deserterRoster)
      {
         this.myRoster.removeCharacter(this.myDataRef);
         var _loc2_ = this._parent.deserterRoster;
         _loc2_.addCharacter(this.myDataRef);
         _loc2_.makeActive(this.myDataRef);
         if(this.myStatus == "idle" || this.myStatus == "run" || this.myStatus == "dash")
         {
            this.myStatus = "surrender";
            this.mySubStatus = "1";
            if(this.myDataRef.myWeapons[this.myWeapon] != undefined)
            {
               this.dropGun();
            }
         }
      }
   }
   static function doesUnitExist(inUnit)
   {
      var _loc3_ = undefined;
      var _loc2_ = 0;
      while(_loc2_ < MadnessCharacter.allRosters.length)
      {
         var _loc1_ = 0;
         while(_loc1_ < MadnessCharacter.allRosters[_loc2_].myActiveMembers.length)
         {
            _loc3_ = MadnessCharacter.allRosters[_loc2_].myActiveMembers[_loc1_];
            if(_loc3_.myCharacter == inUnit)
            {
               return true;
            }
            _loc1_ = _loc1_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function aimFlash()
   {
      this.aimFlashTimer = -15;
      this.myColor = new Color(this);
   }
   function playSound(inSound)
   {
      SwainAudioPlayer.playSound(inSound,MadWorld.returnAudioPosition(this._x));
   }
   function reloadMe()
   {
      if(this.myDataRef.myWeapons[this.myWeapon].myAmmo < this.myDataRef.myWeapons[this.myWeapon].myAmmoMax)
      {
         this.myDataRef.myWeapons[this.myWeapon].myAmmo = this.myDataRef.myWeapons[this.myWeapon].myAmmoMax;
         this.myDataRef.myWeapons[this.myWeapon].myClips -= 1;
         this.playSound("reload");
      }
   }
   function returnAttackScore()
   {
      var _loc1_ = new Number();
      _loc1_ = 25;
      if(MadnessGameSelect.gameMode == "story")
      {
         _loc1_ -= 10 * MadnessCharacter.damageDifficultyMod;
      }
      return _loc1_;
   }
   function testAddToLockList(inType, inLock, inTarget, inX, inY)
   {
      this.myLockList.push(inType + ": " + inLock + " " + inTarget + " " + inX + "/" + inY);
   }
   function traceLockList()
   {
      trace("  ----- Lock List for unit " + this._name + ", aka " + this.myDataRef.myCharacter + " -----  ");
      var _loc2_ = 0;
      while(_loc2_ < this.myLockList.length)
      {
         trace(_loc2_ + ": " + this.myLockList[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      trace("  ---------------------------------------  ");
   }
   function checkNoRangeMelee()
   {
      return this.myAttackTarget._x < this._x && this.myAttackTarget._x > this._x - 120 || this.myAttackTarget._x > this._x && this.myAttackTarget._x < this._x + 120;
   }
   function canGrapple(inTarget)
   {
      return (this.myDataRef.amZombie || this.myDataRef.amAbom && !this.myDataRef.noHands) && this.myDataRef.myScale == inTarget.myDataRef.myScale && (inTarget.myStatus == "idle" || inTarget.myStatus == "run" || inTarget.myStatus == "backtrack" || inTarget.myStatus == "dash" || inTarget.myStatus == "restrained" && SwainMath.randomNumber(0,1) == 0 || inTarget.myStatus.substr(0,5) == "melee" && (!inTarget.myDataRef.myWeapons[inTarget.myWeapon].melee || inTarget._x > this._x && inTarget.isFacingRight || inTarget._x < this._x && !inTarget.isFacingRight));
   }
   function zombieBite()
   {
      this.myAttackTarget.amBleeding = true;
      this.playSound("injury");
      if(SwainMath.randomNumber(0,1) == 0)
      {
         this.myAttackTarget.bodyDamage += 1;
         this.myAttackTarget.bodySpray += 1;
         this.myAttackTarget.splatterCharacter(10,this.myAttackTarget.myBlood,this.myAttackTarget._x < this._x,this._x,this._y - 70,true);
      }
      else
      {
         this.myAttackTarget.headDamage += 1;
         this.myAttackTarget.headSpray += 1;
         this.myAttackTarget.splatterCharacter(10,this.myAttackTarget.myBlood,this.myAttackTarget._x < this._x,this._x,this._y - 70,true);
      }
      this.headSpray += 1;
      if(this.headSpray > 4)
      {
         this.headSpray = 4;
      }
      if(this.myAttackTarget.bodySpray > 4)
      {
         this.myAttackTarget.bodySpray = 4;
      }
      if(this.myAttackTarget.headSpray > 4)
      {
         this.myAttackTarget.headSpray = 4;
      }
      if(this.myAttackTarget.bodyDamage > 4)
      {
         this.myAttackTarget.bodyDamage = 4;
      }
      if(this.myAttackTarget.headDamage > 4)
      {
         this.myAttackTarget.bodyDamage = 4;
      }
   }
   function turnZombie()
   {
      if(!this.amPlayer && !this.myDataRef.noZombie && this.headDamage < 4 && !this.myDataRef.amSpecial && !this.myDataRef.amZombie && !this.myDataRef.amAbom && this.myDataRef.myScale == 1)
      {
         this.myDataRef.createNew(MadnessDataFile.returnZombieType(this.myDataRef.myCharacter));
         this.myRoster.removeCharacter(this.myDataRef);
         this.myRoster = this.myDataRef.myRoster = undefined;
         this.myFaction = this.myDataRef.myFaction = "zombie";
         MadWorld.thisWorld.applyFaction(this.myDataRef);
         this.myRoster.makeActive(this.myDataRef);
         this.myDataRef.healMeMinor();
         this.refreshStats();
         this.noDamage = false;
         this.mySubWalk = String(SwainMath.randomNumber(1,3));
         this.mySubIdle = String(SwainMath.randomNumber(1,3));
         this.myAttackTarget = undefined;
         this.myMission = "engage";
         this.resurrectFlashTimer = 30;
         this.myColor = new Color(this);
         this.resurrectFlashColor = [10,10,10];

         // 09/12/2026 dyzqy: Fixed normal characters turning into zombies having visual bugs(such as wrong hand color).
         this.handSpriteFrame = undefined;
         this.handOpenFrame = undefined;
         this.handBackOpenFrame = undefined;
         this.handFrontOpenFrame = undefined;

         MadnessCharacter.adjustSprite(this);
         this.playSound("zombieres");
      }
      else
      {
         this.noDamage = true;
         this.myStatus = "dead";
         this.mySubStatus = "_zombie_bite";
      }
   }
   function resurrectFlash()
   {
      this.myDataRef.healMeMinor();
      this.refreshStats();
      this.noDamage = false;
      if(this.myDataRef.explodeDeath > 0 || this.myDataRef.explodeDeath == undefined)
      {
         this.resurrectFlashColor = [10,10,10];
         this.resurrectFlashTimer = 30;
         if(this.myDataRef.headGearResurrect)
         {
            this.myColor = new Color(this.mySprite.myHead.myPart);
         }
         else
         {
            this.myColor = new Color(this);
         }
         this.playSound("res1");
      }
      else
      {
         this.resurrectFlashTimer = 0;
         this.aimFlash();
         this.playSound("res2");
      }
   }
   function resurrectExplode()
   {
      if(this.myDataRef.explodeDeath != undefined)
      {
         if(this.myDataRef.explodeDeath > 0)
         {
            this.myDataRef.explodeDeath--;
         }
         else
         {
            MadnessCharacter.hitExplode("grenade_explode","floor",this,this._x,this._y,this._y,160,6,"explodewet",7,null,null,null);
            var _loc3_ = "chunk";
            if(this.myDataRef.amZombie)
            {
               _loc3_ += "_zombie";
            }
            var _loc2_ = 0;
            while(_loc2_ < 20)
            {
               MadWorld.thisWorld.createParticle(this.myBlood + SwainMath.randomNumber(1,3),_loc3_,this._x + SwainMath.randomNumber(-5,5),this._y - 10,SwainMath.randomNumber(-20,20),SwainMath.randomNumber(-30,-10),SwainMath.randomNumber(-180,180),SwainMath.randomNumber(-50,50) / 10,0.5,this._y + SwainMath.randomNumber(-800,800) / 100,100,SwainMath.randomNumber(70,100),false,90);
               this._parent.createParticle("spark" + SwainMath.randomNumber(1,2),"drops_" + this.myBlood,this._x + SwainMath.randomNumber(-5,5),this._y - 10,SwainMath.randomNumber(-20,20),SwainMath.randomNumber(-20,-10),SwainMath.randomNumber(-180,180),SwainMath.randomNumber(-50,50) / 10,0.5,this._y + SwainMath.randomNumber(-800,800) / 100,100,SwainMath.randomNumber(70,100),false,90);
               this._parent.createParticle(this.myBlood + SwainMath.randomNumber(1,3),"blood",this._x + SwainMath.randomNumber(-5,5),this._y - 10,SwainMath.randomNumber(-20,20),SwainMath.randomNumber(-20,-10),SwainMath.randomNumber(-180,180),SwainMath.randomNumber(-50,50) / 10,0.5,this._y + SwainMath.randomNumber(-800,800) / 100,100,SwainMath.randomNumber(70,100),false,90);
               _loc2_ = _loc2_ + 1;
            }
            this._visible = false;
            this.killMe();
            this.removeMe();
         }
      }
   }
   function resurrectionDeath(inAttacker)
   {
      this.myDataRef.healMeMinor();
      this.refreshStats();
      this.myHealth = 1;
      this.noDamage = false;
      this.applyKnockback(inAttacker,4,false);
   }
   static function hitExplode(inType, inScorch, inSource, inX, inY, inFloor, inRange, inDamage, inSound, inKnockback, inDir, inAutoHit, inSubDeath)
   {
      var _loc1_ = undefined;
      var _loc10_ = undefined;
      var _loc5_ = 0;
      while(_loc5_ < MadnessCharacter.allRosters.length)
      {
         var _loc2_ = 0;
         while(_loc2_ < MadnessCharacter.allRosters[_loc5_].myActiveMembers.length)
         {
            if(inAutoHit != null)
            {
               _loc1_ = inAutoHit;
               _loc2_ = _loc2_ - 1;
            }
            else
            {
               _loc1_ = MadnessCharacter.allRosters[_loc5_].myActiveMembers[_loc2_].mySprite;
            }
            if(!_loc1_.deadMan && _loc1_ != inSource && !_loc1_.amDodging && _loc1_ != _loc10_)
            {
               if(inAutoHit != null || SwainMath.get_distance2(inX,inFloor,_loc1_._x,_loc1_._y) < inRange)
               {
                  var _loc6_ = false;
                  if(_loc1_.myHealth > 0)
                  {
                     _loc6_ = true;
                  }
                  _loc1_.myHealth -= inDamage;
                  _loc1_.triggerBossFlee(inDamage);
                  if(_loc6_ && _loc1_.myHealth <= 0)
                  {
                     MadnessGameSelect.appropriateXP(inSource.myDataRef,_loc1_.myDataRef,"explode");
                  }
                  if(_loc1_.myHealth <= 0)
                  {
                     _loc1_.myStatus = "dead";
                     _loc1_.headDamage += SwainMath.randomNumber(0,3);
                     _loc1_.bodyDamage += SwainMath.randomNumber(0,3);
                     if(_loc1_.headDamage > 4)
                     {
                        _loc1_.headDamage = 4;
                     }
                     if(_loc1_.bodyDamage > 4)
                     {
                        _loc1_.bodyDamage = 4;
                     }
                     _loc1_.headSpray += SwainMath.randomNumber(0,3);
                     _loc1_.bodySpray += SwainMath.randomNumber(0,3);
                     if(_loc1_.headSpray > 4)
                     {
                        _loc1_.headSpray = 4;
                     }
                     if(_loc1_.bodySpray > 4)
                     {
                        _loc1_.bodySpray = 4;
                     }
                     if(_loc1_.myDataRef.headGearResurrect && _loc1_.headDamage < 4 && inSubDeath == null)
                     {
                        _loc1_.resurrectionDeath(inSource);
                     }
                  }
                  else if(inKnockback != null)
                  {
                     _loc1_.myDataRef.myScale = _loc1_.myDataRef.myScale + 1;
                     _loc1_.applyKnockback(inSource,inKnockback,false);
                     _loc1_.myDataRef.myScale--;
                  }
                  if(inSubDeath != null && _loc1_.myDataRef.myBoss == "" && !_loc1_.myDataRef.amSpecial)
                  {
                     if(_loc1_.myStatus == "dead")
                     {
                        _loc1_.mySubStatus = inSubDeath;
                     }
                  }
                  else
                  {
                     if(_loc1_.myStatus == "dead")
                     {
                        _loc1_.mySubStatus = "_fly" + SwainMath.randomNumber(1,4);
                     }
                     if(inSource._x < _loc1_._x)
                     {
                        _loc1_.mySpeedRight = inKnockback;
                     }
                     else
                     {
                        _loc1_.mySpeedRight = (- inDamage) * 0.65;
                     }
                  }
                  _loc1_.applyDeath();
                  _loc1_.magicFlashTimer = 20;
                  _loc1_.myColor = new Color(_loc1_);
               }
            }
            if(inAutoHit != null)
            {
               _loc10_ = inAutoHit;
               inAutoHit = null;
               if(inRange == -1)
               {
                  _loc2_ = 999999999;
                  _loc5_ = 9999999999999;
               }
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
      if(inType != null)
      {
         var _loc16_ = 1;
         if(inDir != null)
         {
            _loc16_ = inDir;
         }
         MadWorld.thisWorld.createEffect(inX,inY,inType,60 * _loc16_,60 * _loc16_,0);
      }
      if(inScorch != null)
      {
         var _loc14_ = undefined;
         var _loc15_ = undefined;
         if(inScorch == "wall")
         {
            _loc14_ = 90;
            _loc15_ = inY;
         }
         if(inScorch == "floor")
         {
            _loc14_ = 0;
            _loc15_ = inFloor;
         }
         if(inSource.myRoom.amStairs)
         {
            _loc14_ = -90 + inSource.myRoom.upAngle;
            _loc15_ = inSource._y;
         }
         MadWorld.thisWorld.createSplat(inSource._x,_loc15_,"grenade_scorch",_loc14_);
      }
      if(inKnockback != null)
      {
         MadWorld.thisWorld.shakeyCam(inKnockback * 0.5);
      }
      if(inSound != null)
      {
         SwainAudioPlayer.playSound(inSound,MadWorld.returnAudioPosition(inSource._x));
      }
   }
   function freeHands()
   {
      this.myDataRef.noHands = false;
      this.myDataRef.autoHit = false;
      this.myDataRef.myShirt[this.myShirt].myIntegrity = 1;
      this.mySprite.myHand._visible = this.mySprite.myHand2._visible = true;
   }
   function grappleSmack(inType)
   {
      if(inType == "unarmed")
      {
         this.playSound("blunt");
         this.myAttackTarget.myHealth -= this.myDataRef.myUnarmed.myDamage / 4;
      }
   }
   function castSpell()
   {
      if(this.myDataRef.myMagic == "jesus1")
      {
         if(this.magicLevel == 1)
         {
            var _loc2_ = undefined;
            var _loc3_ = this._x;
            if(!this.isFacingRight)
            {
               _loc2_ = -1;
            }
            else
            {
               _loc2_ = 1;
            }
            _loc3_ += 60 * this.myDataRef.myScale * _loc2_;
            MadnessCharacter.hitExplode(null,null,this,_loc3_,this._y,this._y,80,20,"explode",12,null,null,null);
            this.playSound("magic1_cast");
         }
         if(this.magicLevel == 2)
         {
            if(!this.isFacingRight)
            {
               _loc2_ = -1;
            }
            else
            {
               _loc2_ = 1;
            }
            var _loc6_ = SwainMath.randomNumber(-300,300) / 100;
            var _loc7_ = 0;
            var _loc4_ = 0;
            var _loc5_ = 35;
            this.playSound("magic2_cast");
            MadWorld.thisWorld.createParticle("magic1","projectile",this._x + 30 * _loc2_,this._y - 68 * this.myDataRef.myScale,_loc5_ * _loc2_,_loc4_,90 * _loc2_,_loc7_ * _loc2_,0.5,this._y + _loc6_,100,this._yscale * _loc2_,true,90,this.myDataRef.myWeapons[this.myWeapon]);
         }
      }
   }
   static function applyNecessaryStats(inChar, inData)
   {
      inChar.myMask = 0;
      inChar.myMouth = 0;
      inChar.myShirt = 0;
      inChar.myHat = 0;
      inChar.headDamage = 0;
      inChar.bodyDamage = 0;
      inChar.headSpray = 0;
      inChar.bodySpray = 0;
   }
   function wearHalo()
   {
      this.myDataRef.createArmor("halo");
      this.myDataRef.myDodge = "jesus";
      this.myDataRef.myMagic = "jesus1";
      this.myDataRef.applyStats(25,25,25,25,0,25,null,25,25,25,25,25,25,25,25);
      MadnessCharacter.adjustSprite(this);
      this.refreshStats();
      this.resurrectFlashTimer = 30;
      this.myColor = new Color(this);
      this.resurrectFlashColor = [10,10,10];
      this.playSound("magic2_explode");
   }
   function triggerBossFlee(inDamage)
   {
      if(this.myDataRef.bossFlee != undefined && inDamage > 0)
      {
         if(this.myHealth <= 0)
         {
            this.myHealth = 1;
         }
         if(!this.targetLock)
         {
            this.attractToDoor(this.myDataRef.bossFlee.mySprite);
            while(this.myDataRef.myEvents.length > 0)
            {
               if(this.myDataRef.myEvents[0].myType == "flee")
               {
                  this.myDataRef.myEvents[0].myAction();
               }
               this.myDataRef.myEvents.splice(0,1);
            }
         }
      }
   }
   function bossEvents(inEvent)
   {
      MadnessEvents.bossEvents(this,inEvent);
   }
   function amPressingMove()
   {
      return this.moveLeft || this.moveRight || this.moveUp || this.moveDown;
   }
}
