Name: "Tomato Monster",
Mechanic: "Will silently appear on the back of the office. Swipe your cursor over his wires to get rid of him. He will make a rattling sound when he's about to attack, but you'll have to act very quickly by that point",
Tips: ["Avoid waiting for him to make a sound to deal with him, or else he might catch you at a bad time", "He reappears rather quickly, but takes a while to actually attack you"],

Tags: ["SupportsSkins"],

JumpscareSprite: #s("Jumpscare_TomatoMonster"),
SalvageSprite: #s("TomatoMonster_SalvageLoc"),
Tile: #s("Tile_TomatoMonster"),

Lethality: "Manageable",
ScheduleType: 0,
DefenseProcedure: ["Office", "Turnaround", "Point & Click"],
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
        JumpSide: 0,
        JumpSideVertical: -1
    }
},

JumpscareCount: 2,

Voicelines: 
{
	Selection: #voc("Cheese_Selection"),
	DeathQuips: [#voc("Cheese_Deathquip1")],
	Deathcoin: #voc("Cheese_Deathcoin")
},

Scream: #sfx("JumpscarePizza"),

Colors: ["Red", "Green"],
Debut: { Name: "Pizza Tower", Year: 2023 },
VA: "N/A",
AnimatronicSet: "Pizza Tower",
SalvageHeight: 64