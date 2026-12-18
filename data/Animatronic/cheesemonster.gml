Name: "Cheese Monster",
Mechanic: "Click and drag him all the way down when you see or hear him in your office.",
Tips: ["Listen for a goopy sound to know if he's in your office and on which side", "If you know from which side he's coming, you can stretch him before he's even visible"],

Tags: ["SupportsSkins"],

JumpscareSprite: #s("Jumpscare_CheeseMonster"),
SalvageSprite: #s("CheeseMonster_SalvageLoc"),
Tile: #s("Tile_CheeseMonster"),

Lethality: "Manageable",
ScheduleType: 0,
DefenseProcedure: ["Office", "Point & Click"],
SalvageValue: 1200,

Object: #o("CheeseMonster"),

ExtrasRender: #FB("CheeseMonster"),
ExtrasDesc: ["One of the fellow members of the knockoff band, this cheese monstrosity came from a large batch of special cheese giving him a unique stretchy property, allowing him to stick to walls, carpet, and more! He usually follows the scent of cheese and devours it, this typically doesn't include people... He just really dislikes you...", "[iforgor]\nThe second character designed for this mod, originally his mechanic is that he would instantly show up in the office, but we changed that to a more fun gimmick of him slowly coming down from the celling. Another fun fact; his voice is based on the chocolate goop guy from The Amazing Digital Circus episode 2\n\n[LoulouPopo]\nHis jumpscare in Pizza Tower looks really funny to me like why does he look so flabbergasted lmao"],

JumpscareTemplate:
{
	JumpSide: 0,
	JumpSideVertical: 1
},

Voicelines: 
{
	Selection: #voc("Cheese_Selection"),
	DeathQuips: [#voc("Cheese_Deathquip1"), #voc("Cheese_Deathquip2"), #voc("Cheese_Deathquip3"),],
	Deathcoin: #voc("Cheese_Deathcoin")
},

Scream: #sfx("JumpscarePizza"),

Colors: ["Yellow"],
Debut: { Name: "Pizza Tower", Year: 2023 },
VA: "Dansheno",
AnimatronicSet: "Pizza Tower",
SalvageHeight: 32