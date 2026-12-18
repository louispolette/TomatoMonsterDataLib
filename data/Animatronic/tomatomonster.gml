Name: "Tomato Monster",
Mechanic: "Will appear at one of your doorways, swipe your cursor over his wires when he shows up. Doors will stall him, but won't get rid of him",
Tips: ["Use the doors if you can't immediatly deal with him, this works wether he's at the cameras or the doorway"],

Tags: ["SupportsSkins"],

JumpscareSprite: #s("Jumpscare_TomatoMonster"),
SalvageSprite: #s("TomatoMonster_SalvageLoc"),
Tile: #s("Tile_TomatoMonster"),

Lethality: "Manageable",
ScheduleType: 0,
DefenseProcedure: ["Cameras", "Office", "Point & Click"],
SalvageValue: 1000, // Adjust later

Object: #o("TomatoMonster"),

ExtrasRender: #FB("TomatoMonster"),
ExtrasDesc: ["TBA", "[iforgor]\nTBA\n\n[LoulouPopo]\nTBA"],

JumpscareTemplate: function(jumpID, jumpSprite) 
{
    return
    {
        JumpID: jumpID,
        JumpSprite: jumpSprite,
        JumpSide: jumpID == 0 ? -1 : 1,
        JumpSideVertical: -1
    }
},

JumpscareCount: 2,

Voicelines: 
{
	Selection: sfxNOTHING,
	DeathQuips: sfxNOTHING,
	Deathcoin: sfxNOTHING
},

Scream: #sfx("JumpscarePizza"),

Colors: ["Red", "Green"],
Debut: { Name: "Pizza Tower", Year: 2023 },
VA: "TBA",
AnimatronicSet: "Pizza Tower",
SalvageHeight: 64