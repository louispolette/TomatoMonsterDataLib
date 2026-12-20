/// IMPORT

SPRITE_Body = skin_sprite(#s("TomatoMonster_body"), ID, "idk");
SPRITE_Head = skin_sprite(#s("TomatoMonster_head"), ID, "idk");
SPRITE_Arm = skin_sprite(#s("TomatoMonster_arm"), ID, "idk"); // Separate both arms & legs for better skin support
SPRITE_Leg = skin_sprite(#s("TomatoMonster_leg"), ID, "idk");
SOUND_StringCut1 = skin_sound(#sfx("StringCut1"), ID, "sq_stringCut1");
SOUND_StringCut2 = skin_sound(#sfx("StringCut2"), ID, "sq_stringCut2");
SOUND_HitFloor = skin_sound(voc_Helpy_Deathcoin, ID, "sq_hitFloor");

// Add skin support for wire color

/*
SOUND_Agh = skin_sound(#voc(""), ID, "");

SOUND_Rattle = skin_sound(#sfx(""), ID, "");

*/

SpawnTimer = 0;
DescendDelayTime = 2;
DescendDelay = DescendDelayTime;
KillProgress = 0;
StringCutRequiredVel = 30;
StringCutLeft = false;
StringCutRight = false;
StringCutRightTime = -1;
StringCutLeftTime = -1;
StringsCut = 0;
KillTargetProgressMin = 20;
KillTargetProgressMax = 40;
RattleThresholdMin = 3;
RattleThresholdMax = 6;
IsRattling = false;
RattleMoveStrength = 1.5;
Frame = 0;
Surf = -1;
Distance = 200;
Angle = 0;
Height = 256;
TestX = 0;
TestY = 0;
TestX2 = 0;
TestY2 = 0;
HeadOffset = -20;
BodyOffset = 0;
HeadIndex = 0;
StringWidth = 3.25;
StringOutlineWidth = 4.25;
InitialGrav = 0.4;
Grav = InitialGrav;
Damp = 0.995;
ConstraintRepeats = 8;
SurfSize = 512;
SurfScaleMult = 0.825;
RagdollBaseY = -450;
ShouldersDistanceX = 25;
ShouldersDistanceY = 35;
HipsDistanceX = 15;
HipsDistanceY = 120;
ArmsDistanceX = 100;
ArmsDistanceY = -40;
LegsDistanceX = 10;
LegsDistanceY = 75;
LimbScaleMult = 0.5;
DrawVerletDebug = false;
DescendedTargetY = 25;
DescendSpeed = 0.03;
RagdollCreated = false;
CurrentPhase = "Reset";

function VerletPoint(arg0, arg1) constructor
{
    x = arg0;
    y = arg1;
    px = arg0;
    py = arg1;
    pinned = false;
    pin_x = arg0;
    pin_y = arg1;
}

function VerletLimb(arg0, arg1) constructor
{
    A = arg0;
    B = arg1;
    len = point_distance(A.x, A.y, B.x, B.y);
    enabled = true;
}

function pin(arg0, arg1, arg2)
{
    arg0.pinned = true;
    arg0.pin_x = arg1;
    arg0.pin_y = arg2;
}

function unpin(arg0)
{
    arg0.pinned = false;
}

function cut_string(arg0)
{
    if (CurrentPhase != "InOffice")
    {
        exit;
    }
    
    if (arg0 == -1)
    {
        if (StringCutRight)
        {
            exit;
        }
        
        Limbs[1].enabled = false;
        AnchorL.pin_x = ShoulderL.x;
        AnchorL.x = ShoulderL.x;
        Limbs[0].len = point_distance(Limbs[0].A.x, Limbs[0].A.y, Limbs[0].B.x, Limbs[0].B.y);
        StringCutRight = true;
        StringCutRightTime = global.RunTime;
    }
    else if (arg0 == 1)
    {
        if (StringCutLeft)
        {
            exit;
        }
        
        Limbs[0].enabled = false;
        AnchorR.pin_x = ShoulderR.x;
        AnchorR.x = ShoulderR.x;
        Limbs[1].len = point_distance(Limbs[1].A.x, Limbs[1].A.y, Limbs[1].B.x, Limbs[1].B.y);
        StringCutLeft = true;
        StringCutLeftTime = global.RunTime;
    }
    
    audio_play_sound(((StringsCut % 2) == 0) ? SOUND_StringCut1 : SOUND_StringCut2, 15, false, 2);
    StringsCut++;
    
    if (!IsRattling)
    {
        HeadIndex = 2;
    }
}

create_ragdoll = function()
{
    DescendDelay = DescendDelayTime;
    var basePosX = SurfSize / 2;
    var basePosY = (SurfSize / 2) + RagdollBaseY;
    ShoulderL = new VerletPoint(basePosX - ShouldersDistanceX, basePosY + ShouldersDistanceY);
    ShoulderR = new VerletPoint(basePosX + ShouldersDistanceX, basePosY + ShouldersDistanceY);
    HipL = new VerletPoint(basePosX - HipsDistanceX, basePosY + HipsDistanceY);
    HipR = new VerletPoint(basePosX + HipsDistanceX, basePosY + HipsDistanceY);
    HandL = new VerletPoint(ShoulderL.x - ArmsDistanceX, ShoulderL.y + ArmsDistanceY);
    HandR = new VerletPoint(ShoulderR.x + ArmsDistanceX, ShoulderR.y + ArmsDistanceY);
    FootL = new VerletPoint(HipL.x - LegsDistanceX, HipL.y + LegsDistanceY);
    FootR = new VerletPoint(HipR.x + LegsDistanceX, HipR.y + LegsDistanceY);
    AnchorL = new VerletPoint(HandL.x - 600, HandL.y - 600);
    AnchorR = new VerletPoint(HandR.x + 600, HandR.y - 600);
    Points = [AnchorL, AnchorR, ShoulderL, ShoulderR, HipL, HipR, HandL, HandR, FootL, FootR];
    Limbs = [new VerletLimb(AnchorL, HandL), new VerletLimb(AnchorR, HandR), new VerletLimb(ShoulderL, ShoulderR), new VerletLimb(HipL, HipR), new VerletLimb(ShoulderL, HipL), new VerletLimb(ShoulderR, HipR), new VerletLimb(ShoulderL, HipR), new VerletLimb(ShoulderR, HipL), new VerletLimb(HipL, FootL), new VerletLimb(HipR, FootR), new VerletLimb(ShoulderL, HandL), new VerletLimb(ShoulderR, HandR)];
    pin(AnchorL, AnchorL.x, AnchorL.y);
    pin(AnchorR, AnchorR.x, AnchorL.y);
    RagdollCreated = true;
};

delete_ragdoll = function()
{
    if (!RagdollCreated)
    {
        exit;
    }
    
    RagdollCreated = false;
    Points = [];
    Limbs = [];
};

simulate_physics = function()
{
    for (var i = 0; i < array_length(Points); i++)
    {
        var p = Points[i];
        
        if (p.pinned)
        {
            p.x = p.pin_x;
            p.y = p.pin_y;
            p.px = p.x;
            p.py = p.y;
        }
        else
        {
            var vx = (p.x - p.px) * Damp;
            var vy = (p.y - p.py) * Damp;
            p.px = p.x;
            p.py = p.y;
            p.x += vx;
            p.y += vy + Grav;
        }
    }
    
    repeat (ConstraintRepeats)
    {
        for (var i = 0; i < array_length(Limbs); i++)
        {
            var limb = Limbs[i];
            
            if (!limb.enabled)
            {
                continue;
            }
            
            var distX = limb.B.x - limb.A.x;
            var distY = limb.B.y - limb.A.y;
            var dist = point_distance(0, 0, distX, distY);
            
            if (dist == 0)
            {
                continue;
            }
            
            var diff = (dist - limb.len) / dist;
            var weightA = limb.A.pinned ? 0 : 1;
            var weightB = limb.B.pinned ? 0 : 1;
            var weightTotal = weightA + weightB;
            
            if (weightTotal == 0)
            {
                continue;
            }
            
            limb.A.x += distX * diff * (weightA / weightTotal);
            limb.A.y += distY * diff * (weightA / weightTotal);
            limb.B.x -= distX * diff * (weightB / weightTotal);
            limb.B.y -= distY * diff * (weightB / weightTotal);
        }
    }
};

handle_cutting = function(arg0)
{
    if (!global.TurnedAround)
    {
        exit;
    }
    
    var stringCut = (arg0 <= -1) ? StringCutLeft : StringCutRight;
    
    if (stringCut)
    {
        exit;
    }
    
    var SurfOffset = SurfSize / 2;
    var ScaleSize = SurfScaleMult;
    var HandVerletPoint = (arg0 <= -1) ? HandL : HandR;
    var SurfX = oCamera.x + lengthdir_y(Distance, Angle);
    var SurfY = oCamera.y + lengthdir_x(Distance, Angle);
    var HandX = SurfX - ((HandVerletPoint.x - SurfOffset) * dcos(Angle) * ScaleSize);
    var HandY = SurfY - (dsin(Angle) * ScaleSize);
    var HandZ = (HandVerletPoint.y - SurfOffset) * ScaleSize;
    var HandPosition = world_to_screen(HandX, HandY, Height - HandZ, oCamera.ViewMat, oCamera.ProjMat);
    var DistPrevious = global.PrevMouseX - HandPosition[0];
    var DistCurrent = global.MouseX - HandPosition[0];
    var WentThroughHandThisFrame = sign(DistPrevious) != sign(DistCurrent);
    var IsOverHand = global.MouseY <= HandPosition[1];
    var HasEnoughVelocity = abs(global.PrevMouseX - global.MouseX) >= StringCutRequiredVel;
    var IsTurnedAround = abs(angle_difference(oCamera.CameraRotation, 90)) > 90;
    
    if (WentThroughHandThisFrame && IsOverHand && HasEnoughVelocity && IsTurnedAround && !global.CamUp)
    {
        cut_string(-arg0);
    }
};

skip_spawn_timer = function()
{
    SpawnTimer = 0;
};

create_ragdoll_ref = create_ragdoll;
delete_ragdoll_ref = delete_ragdoll;
dbg_view("TomatoDebug", true);
DebugSection = dbg_section("Behavior");
dbg_watch(ref_create(self, "CurrentPhase"), "Phase");
dbg_watch(ref_create(self, "SpawnTimer"), "SpawnTimer");
dbg_slider(ref_create(self, "KillProgress"), 0, KillTargetProgressMin);
dbg_slider(ref_create(self, "StringCutRequiredVel"), 0, 50);
dbg_button("Spawn", ref_create(self, "skip_spawn_timer"));
DebugSection = dbg_section("Sprite");
dbg_slider(ref_create(self, "Distance"), 0, 200);
dbg_slider(ref_create(self, "Angle"), 0, 360);
dbg_slider(ref_create(self, "Height"), 0, 500);
dbg_slider(ref_create(self, "HeadOffset"), -50, 50);
dbg_slider(ref_create(self, "BodyOffset"), -50, 50);
dbg_slider_int(ref_create(self, "HeadIndex"), 0, 2);
dbg_slider(ref_create(self, "StringWidth"), 0, 20);
dbg_slider(ref_create(self, "StringOutlineWidth"), 0, 20);
dbg_slider(ref_create(self, "SurfScaleMult"), 0, 3);
DebugSection = dbg_section("RagdollCreation");
dbg_text_input(ref_create(self, "RagdollBaseY"), "RagdollBaseY", "f");
dbg_button("Create Ragdoll", ref_create(self, "create_ragdoll_ref"));
dbg_same_line();
dbg_button("Delete Ragdoll", ref_create(self, "delete_ragdoll_ref"));
DebugSection = dbg_section("Physics");
dbg_slider(ref_create(self, "Grav"), 0, 1);
dbg_slider(ref_create(self, "Damp"), 0.95, 1);
dbg_slider(ref_create(self, "DescendedTargetY"), -400, 600);
dbg_slider(ref_create(self, "DescendSpeed"), 0.01, 0.1);
dbg_slider_int(ref_create(self, "ConstraintRepeats"), 1, 10);
dbg_checkbox(ref_create(self, "DrawVerletDebug"), "Verlet Debug");