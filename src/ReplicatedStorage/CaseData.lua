-- Case 1 of The Niku Club: "The King Is Dead".
-- Shared by server and client. The solution lives only on the server (MysteryServer).
-- unlock: "start" = in the file from the beginning,
--         "evidence:<Spot>" = found by searching that spot in the castle,
--         "question:<Suspect>" = given when you question that suspect.

local CaseData = {}

CaseData.FileNumber = "FILE 30-1114"
CaseData.Agency = "KINGDOM OF ROSEWOOD · ROYAL GUARD INVESTIGATIONS"
CaseData.Title = "THE KING IS DEAD"
CaseData.Subtitle = "Rosewood Castle · Friday 14 November 1930 · Opened by order of Princess Rosalind"
CaseData.Signature = "Insp. R. Calloway, Royal Guard"

CaseData.Summary = {
	{ "Victim", "King Hollis, 61" },
	{ "Found", "14 Nov 1930, 8:10 PM, the Study, Rosewood Castle" },
	{ "Cause", "Refer to the Royal Coroner's report" },
	{ "Suspects", "6" },
}

CaseData.Intro = "Friday night, 14 November 1930. King Hollis of Rosewood, 61, dines with three guests at Rosewood Castle, his hunting castle, and retires to his study. At 8:10 PM the royal housekeeper carries in his nightly cup of tea and finds him dead on the study floor, with his nephew standing over him. Six people were inside the castle that night. Princess Rosalind, his only daughter, was abroad. She has opened every file of the Royal Guard to the Niku Club. Find who killed her father."

CaseData.Task = "Read the file. Search the castle and question the suspects to complete it. Then name the person who killed King Hollis. There are no hints and only one accusation each. When everyone has accused, or time runs out, the full solution is revealed."

CaseData.HowTo = "Read the folders in any order. Some documents are still in the house: search the glowing spots (R) or click the evidence itself, like the body, the typewriter or what's in the fountain, and open each suspect's profile (E) to take their statement. Nothing is marked, highlighted or pointed out. Keep your own notes."

-- Suspects in the castle. spot = SuspectSpots child name.
CaseData.Suspects = {
	{ name = "Agatha Pryce", role = "Royal housekeeper, 52", spot = "Kitchen", hair = "Grey", coat = "Navy", height = "Short" },
	{ name = "Barnaby Teague", role = "Royal gardener and chauffeur, 38", spot = "Conservatory", hair = "Black", coat = "Green", height = "Tall" },
	{ name = "Colonel Rusk", role = "Retired colonel of the Royal Guard, 64", spot = "Library", hair = "Grey", coat = "Maroon", height = "Tall" },
	{ name = "Dr. Mabel Finch", role = "Royal physician, 45", spot = "HallWest", hair = "Blonde", coat = "Navy", height = "Tall" },
	{ name = "Silas Crowe", role = "The King's nephew, 29", spot = "HallEast", hair = "Black", coat = "Mustard", height = "Tall" },
	{ name = "Ivy Larkspur", role = "The King's private secretary, 27", spot = "LibraryDesk", hair = "Red", coat = "Maroon", height = "Short" },
}

-- Places in the castle that hold evidence. spot = EvidenceSpots child name.
CaseData.Evidence = {
	Body = "The body",
	Desk = "The study desk",
	Diary = "Study bookshelf",
	Fountain = "Conservatory fountain",
	Typewriter = "Library typewriter",
	Towel = "Towel on the fountain rim",
}

CaseData.Folders = {
	{ id = "police", name = "Police Reports", icon = "☗" },
	{ id = "forensics", name = "Forensics", icon = "⚗" },
	{ id = "witness", name = "Witness Statements", icon = "☺" },
	{ id = "photos", name = "Photographs", icon = "▣" },
	{ id = "records", name = "Records", icon = "☰" },
	{ id = "personal", name = "Personal Documents", icon = "✉" },
	{ id = "press", name = "Press", icon = "☷" },
}

CaseData.Documents = {
	---------------------------------------------------------------- POLICE
	{
		id = "P1", folder = "police", unlock = "start",
		title = "First Officer's Report: PC J. Hale",
		text = [[Telephone call received at Rosewood station 8:14 PM from Mrs A. Pryce, housekeeper at Rosewood Castle, reporting the King dead.

I arrived by bicycle at 8:28 PM in heavy rain. The front door was unlocked. Mrs Pryce took me to the study, where the deceased, King Hollis, lay on the floor to the left of his desk, his chair pushed back.

Present in the study: Lord Silas Crowe (nephew), much agitated, his overcoat wet through. Dr Mabel Finch, who had still been in the house, had examined the deceased at 8:13 PM and pronounced life extinct.

I instructed all persons to remain in the house. At 8:35 PM I checked the outer doors. The conservatory door to the garden was bolted on the inside. The kitchen door was locked, key on the inside. Only the front door was open.

Inspector Calloway arrived 8:50 PM and took charge.]],
	},
	{
		id = "P2", folder = "police", unlock = "start",
		title = "Search and Condition of Persons: Sgt E. Moss",
		text = [[Each person in the house was seen by me between 9:00 and 9:30 PM.

MR SILAS CROWE: overcoat and shoes soaked through. In his inside pocket, ten new five-pound notes (£50). At first stated his uncle had given them to him. Later admitted he took them from the open desk drawer after finding the body.

MR BARNABY TEAGUE: boots heavily caked with garden mud, trousers wet to the knee.

COLONEL A. RUSK: strong smell of whisky, drowsy, collar undone. Slow to answer.

DR MABEL FINCH: clothes dry. Medical bag with her. Coat and hat in the cloakroom, dry.

MRS AGATHA PRYCE: apron and hands floured from baking.

MISS IVY LARKSPUR: cardigan cuffs damp to the wrist on both arms. Stated she had been watering the orchids in the conservatory. Hands clean, nails freshly scrubbed.

No bloodstained clothing was found in the house.]],
	},
	{
		id = "P3", folder = "police", unlock = "start",
		title = "Fingerprint Bureau Report",
		text = [[Items examined from the study, 15 Nov 1930.

DESK DRAWER HANDLE: Silas Crowe (fresh, lying over dust). King Hollis.

DESK TOP: King Hollis. Ivy Larkspur (many, of various ages). Mabel Finch (one, on the front edge).

REMAINING BRONZE BOOKEND (right-hand): King Hollis. Ivy Larkspur. Agatha Pryce.

BELL PUSH beside the desk: King Hollis only.

STUDY DOOR HANDLE: smeared. No usable prints.

BLUE-AND-WHITE TEACUP on the desk corner: smeared. No usable prints.]],
	},
	{
		id = "P4", folder = "police", unlock = "start", rich = true,
		title = "Crime Scene Report: Rosewood Castle",
		sketch = true,
		text = [[<u><b>PREMISES</b></u>
Rosewood Castle is the King's hunting castle, a single storey of five principal rooms. A long central hall runs north to south, with the front door at the south end. The Library and Kitchen open off the west side of the hall, the Study and Conservatory off the east side. A cloakroom with the house telephone stands at the north-west corner of the hall.

<u><b>THE STUDY</b></u>
Room 30 ft x 30 ft. Desk near the north wall, in front of the fireplace. Desk chair pushed back approx. 3 ft. Deceased lying on his right side to the left (west) of the desk, head toward the door. Blood on the carpet beneath the head, and a small smear on the front corner of the desk at wrist height. No blood on the door or in the hall.

One bronze bookend on the desk; see Evidence Log. Fireplace laid but unlit. Window fastened. Bell push on the wall beside the desk, connected to the indicator board in the kitchen.

<u><b>CONSERVATORY</b></u>
Glass room with tiled floor. Ornamental fountain at the centre. Garden door in the east wall, bolted on the inside. Floor wet in places. See Photograph 2.

<u><b>DOORS</b></u>
Front door unlocked. Kitchen door locked, key inside. Conservatory garden door bolted inside. No sign of forced entry anywhere.

<u><b>SKETCH</b></u> (not to scale)]],
	},
	{
		id = "P5", folder = "police", unlock = "start",
		title = "Evidence and Property Log",
		text = "Items collected 14 to 15 Nov 1930 by Insp. R. Calloway and Sgt E. Moss.",
		table = {
			header = { "Item", "Description", "Location", "Disposition" },
			rows = {
				{ "1", "Bronze horse's-head bookend (right-hand), 6 lb", "Study desk", "Prints: King Hollis, Larkspur, Pryce" },
				{ "2", "Blue-and-white teacup, half full, cold", "Study desk, front corner", "Prints smeared. Matches kitchen tea set" },
				{ "3", "Ink blotter, fresh sheet", "Study desk", "Retained. See Personal Documents" },
				{ "4", "Wristwatch, glass broken, stopped at 7:28", "On deceased", "Retained" },
				{ "5", "Ten five-pound notes (£50)", "Pocket of S. Crowe", "Retained. Same serial run as notes drawn by the King on 13 Nov" },
				{ "6", "Bronze horse's-head bookend (left-hand), 6 lb", "Conservatory fountain", "Retained. See Forensics" },
				{ "7", "Typed pages and carbons", "Library typewriter", "Retained. See Forensics" },
				{ "8", "Bank's letter to the King of 12 Nov", "NOT RECOVERED", "Not found in the study or anywhere in the house. Copy obtained from Dunmore & Hart" },
			},
		},
	},
	---------------------------------------------------------------- FORENSICS
	{
		id = "F1", folder = "forensics", unlock = "evidence:Body", rich = true,
		title = "Post-mortem examination",
		text = [[<u><b>EXTERNAL</b></u>
Well-nourished man of 61. Evening dress: dinner jacket, black trousers, patent shoes. Body temperature at 9:10 PM was 93.1°F; room temperature 64°F, fire unlit. Rigor beginning in the jaw only.

<u><b>INJURIES</b></u>
A single depressed fracture at the back of the skull, left side, about 2 in. long. The edge of the wound is a narrow curve, as if made by the edge of a heavy base or plinth. Laceration of the scalp over it. No other significant injury apart from a bruise and small cut on the left wrist. No defensive injuries to hands or forearms. Fingernails clean.

<u><b>DIRECTION AND POSITION</b></u>
The wound runs slightly downward and forward. It matches a blow delivered from behind and above while the deceased was SEATED, by a right-handed assailant standing behind his left shoulder. He did not see the blow coming.

<u><b>WRISTWATCH</b></u>
Gold wristwatch on the left wrist. Glass shattered, hands stopped at 7:28. The cut and bruise on the wrist, and the blood smear on the desk corner, show the wrist struck the desk in the fall.

<u><b>STOMACH</b></u>
Dinner (soup, roast mutton, potatoes) partly digested, consistent with a meal at 6:00 PM and death roughly 1 to 1 3/4 hours later. No tea in the stomach.

<u><b>TIME OF DEATH</b></u>
Between 7:15 and 7:45 PM. Death followed the blow within minutes. The body was not moved after the fall.

<u><b>CAUSE AND MANNER</b></u>
Cause: blunt force injury to the head. Manner: <b>homicide</b>.]],
	},
	{
		id = "F2", folder = "forensics", unlock = "evidence:Fountain", rich = true,
		title = "Trace evidence report: the bookend",
		text = [[<u><b>ITEM</b></u>
Evidence item 6. Bronze bookend in the form of a horse's head on a square plinth, 6 lb. Recovered 10:10 PM from the basin of the conservatory fountain. It is the left-hand partner of item 1 (still on the study desk).

<u><b>CONDITION</b></u>
Surface washed by the water. In the grooves of the mane and under the rim of the plinth: dried blood (human) and two grey hairs, 2 1/2 in., matching hair from the deceased. The curved edge of the plinth matches the shape and size of the wound.

<u><b>FINGERPRINTS</b></u>
None recoverable after immersion.

<u><b>THE FOUNTAIN</b></u>
Water cloudy and faintly pink when the item was found. A small pink-tinged hand towel from the conservatory potting bench was found folded on the fountain rim, damp.

<u><b>CONCLUSION</b></u>
Item 6 is the weapon. It was carried from the study to the conservatory and deliberately washed before being left in the basin.]],
	},
	{
		id = "F3", folder = "forensics", unlock = "evidence:Typewriter", rich = true,
		title = "Examination of the library typewriter",
		text = [[<u><b>ITEM</b></u>
Imperial typewriter, library reading table. Its dust cover was found folded on the chair beside it.

<u><b>WORK FOUND</b></u>
In the carriage: page 2 of a letter to Messrs Dunmore & Hart, solicitors, 6 lines typed. In the folder beside it: one completed letter dated 14 Nov, with its carbon copy. Total: about one and a half letters.

<u><b>CLAIM</b></u>
Miss Larkspur states she typed four letters between 7:10 and 8:10 PM.

<u><b>TEST</b></u>
On 15 Nov Miss Larkspur typed a full page on the same machine in six minutes. At that speed the work found represents roughly 15 to 25 minutes of typing, not an hour.

<u><b>NOTE</b></u>
The letter in the carriage concerns routine estate business. It does not mention the bank.]],
	},
	{
		id = "F4", folder = "forensics", unlock = "start", rich = true,
		title = "Questioned documents report: the cheques",
		text = [[<u><b>ITEMS</b></u>
Three cheques on the account of King Hollis, payable to "I. Larkin & Co.": 9 Sept (£380), 10 Oct (£460), 6 Nov (£580). Obtained from the Royal Bank of Rosewood.

<u><b>EXEMPLARS</b></u>
Genuine signatures of King Hollis (estate papers, 1925 to 1930). Handwriting of everyone in the house who writes for the King or handles his papers: A. Pryce (household book), M. Finch (prescriptions), I. Larkspur (shorthand notebook and envelopes).

<u><b>FINDINGS</b></u>
All three signatures are careful tracings, not free writing: blunt starts and stops, pen lifts in the middle of letters, and a tremor not seen in the genuine signatures.

The payee line on each cheque is in a hand different from the King's. Compared with the exemplars:

A. Pryce: <b>excluded</b>. Forms her capitals in a different, older school style.
M. Finch: <b>excluded</b>. Strong left slant throughout; payee lines are upright.
I. Larkspur: <b>cannot be excluded</b>. Upright hand; the looped capital L and the open-topped "a" match her envelopes.

<u><b>CONCLUSION</b></u>
The cheques were not signed by King Hollis.]],
	},
	{
		id = "F5", folder = "forensics", unlock = "evidence:Towel", rich = true,
		title = "Trace evidence report: blood swabs and the towel",
		text = [[<u><b>ITEMS SUBMITTED</b></u>
Swab 1: smear on the front corner of the study desk. Swab 2: carpet beneath the head. Swab 3: linen hand towel found folded on the rim of the conservatory fountain. Swab 4: water from the fountain basin.

<u><b>BLOOD</b></u>
Swabs 1, 2 and 3: human blood, group A, the same group as the deceased (group A per Dr Finch's records). No second blood group detected. Swab 4: diluted human blood, too weak to group.

<u><b>THE TOWEL</b></u>
The towel belongs on the conservatory potting bench. The blood on it is diluted and spread evenly, as when wet hands or a wet object are wiped dry. It was folded neatly after use. There is no garden soil or mud on it, although the potting bench itself is covered in soil.

<u><b>CONCLUSION</b></u>
Only the deceased bled. Whoever washed the weapon in the fountain dried it, and their hands, on this towel, and did not come in from the garden.]],
	},
	---------------------------------------------------------------- WITNESS STATEMENTS
	{
		id = "W1", folder = "witness", unlock = "question:Agatha Pryce",
		title = "Statement of Agatha Pryce, housekeeper",
		text = [[I have kept house for the King for eighteen years. Dinner was at 6:00: the King, the Colonel, Dr Finch and Miss Larkspur. From 7:00 I was in the kitchen with Barnaby, who was having his supper.

Q: The study bell. — A: It went at 7:20. I saw the indicator drop on the board myself.

Q: Who answered it? — A: Miss Larkspur. She was in the kitchen just then, making herself a pot of tea in one of the blue-and-white cups. She said, "That'll be for me, Mrs Pryce, I'll go," and off she went with her cup.

Q: And Mr Teague? — A: Went out at 7:30 to get the car ready for the doctor. I stayed and got on with the bread.

Q: The library. — A: About 7:50 I took the Colonel his cocoa. He was fast asleep in the big chair and there was nobody at the typewriter. The cover was on it. When I went back for the cup at about 8:00, Miss Larkspur was there, typing away.

Q: How did you find the King? — A: At 8:10 I took him his tea, same as every night. Lord Silas was standing in the study and the King was on the floor. I screamed, I don't mind saying. Then I telephoned for the police.]],
	},
	{
		id = "W2", folder = "witness", unlock = "question:Barnaby Teague",
		title = "Statement of Barnaby Teague, gardener and driver",
		text = [[I had my supper in the kitchen from 7:00.

Q: Did you hear the study bell? — A: 7:20. Miss Larkspur said she'd go, so that was that.

Q: Where did you go at 7:30? — A: Out the back door to the garage, to get the Daimler ready. The doctor wanted to leave at 8:00.

Q: How did you come back in? — A: The rain came down hard about 7:45. I came across the garden and in through the conservatory at 7:50, and I bolted the garden door behind me like I always do at night.

Q: Did you notice anything in the conservatory? — A: The fountain looked murky. I thought it was leaves blown in.

Q: Then? — A: Told the doctor in the hall the car was ready. She said she'd wait for the rain to ease. Went back to the kitchen. Yes, I tracked mud through. Mrs Pryce gave me an earful.]],
	},
	{
		id = "W3", folder = "witness", unlock = "question:Colonel Rusk",
		title = "Statement of Colonel A. Rusk, dinner guest",
		text = [[Dined, had a glass of port, settled in the library with a whisky. That is the whole of my evening.

Q: Was anyone with you? — A: Miss Larkspur, at her typewriter. The whole evening. Clack, clack, clack. I'll swear to that.

Q: Were you awake the whole evening? — A: I may have closed my eyes for a moment. A man is entitled to after dinner.

Q: Did Mrs Pryce bring you cocoa? — A: Did she? Must have. It was there when I woke.

Q: You owed the King money. — A: Two thousand pounds. He'd been pressing me for it lately. A gentleman's matter, and none of yours.

Q: Did you leave the library? — A: Not until that woman started screaming.]],
	},
	{
		id = "W4", folder = "witness", unlock = "question:Dr. Mabel Finch",
		title = "Statement of Dr Mabel Finch, family doctor",
		text = [[I examined Hollis in his study from 7:00 until 7:15. His heart was no worse.

Q: How did he seem? — A: Troubled. He said he had "an unpleasant interview to get through tonight, with someone I trusted".

Q: Where did you go then? — A: At about 7:22 I went to the telephone in the cloakroom to ring my surgery. A long call with my locum about a patient. It ended a little after 7:30.

Q: Did you hear anything? — A: A heavy thud somewhere in the house, a few minutes before 7:30. I thought it was a door in the wind.

Q: When you came out? — A: About 7:42. Miss Larkspur was crossing the hall from the conservatory passage, shaking her hands dry. Her cuffs were wet. She said she had been watering the orchids.

Q: And after that? — A: At 7:50 Barnaby told me the car was ready, but I waited for the rain to ease. At 8:10 I heard Mrs Pryce scream and went to the study. Hollis was dead.

Q: The King refused you a loan. — A: Last month, for the practice. I was disappointed. I did not kill him for it.]],
	},
	{
		id = "W5", folder = "witness", unlock = "question:Silas Crowe",
		title = "Statement of Silas Crowe, nephew",
		text = [[I came down from the city on the 7:10 train, got into Rosewood at 7:35 and took Pim's taxi. I got to the house at about 7:58, soaked.

Q: Why had you come? — A: I needed money. I'm not going to pretend otherwise. Uncle had already said no by letter.

Q: What did you do when you arrived? — A: Went straight to the study. The door was shut. I knocked, no answer, went in, and he was on the floor.

Q: The fifty pounds. — A: The desk drawer was open and there was money in it. I took it. I know how that looks. I panicked.

Q: Did you touch the body? — A: No. I swear I didn't touch him. I was still standing there when Mrs Pryce came in with his tea.]],
	},
	{
		id = "W6", folder = "witness", unlock = "question:Ivy Larkspur",
		title = "Statement of Ivy Larkspur, private secretary",
		text = [[I was in the library from 7:10 until the police came, typing the King's letters for the morning post. Four letters. The Colonel was with me the whole time.

Q: Did you leave the library? — A: Only to fetch tea from the kitchen, at about 7:20.

Q: The study bell rang then. — A: I heard it. The King often rang for me and then forgot what he wanted, so I went back to the library and carried on.

Q: Your cuffs were wet. — A: I watered the orchids in the conservatory. It's one of my jobs.

Q: When? — A: Earlier in the evening. Before dinner, I think. Or just after. I don't remember exactly.

Q: Did you go into the study at any time after dinner? — A: No. Never.

Q: Do you know a firm called I. Larkin & Co.? — A: No. Should I?]],
	},
	{
		id = "W7", folder = "witness", unlock = "start",
		title = "Statement of Walter Pim, taxi driver",
		text = [[Q: Who did you pick up on Friday night? — A: The young gentleman, Lord Crowe, off the 7:10 at Rosewood station. Train was in at 7:35, near enough.

Q: Where did you take him? — A: Out to Rosewood Castle in the rain. Twenty-odd minutes. Dropped him at the front door at 7:58.

Q: How do you know the time? — A: Checked my watch for the fare book, same as always. He didn't tip.]],
	},
	{
		id = "W8", folder = "witness", unlock = "start",
		title = "Statement of Doris Kemp, telephone operator",
		text = [[Rosewood Castle is Rosewood 21.

Q: Calls from Rosewood 21 on Friday night? — A: One at 7:22 PM, to Dr Finch's surgery. I put it through myself. The line was cleared at 7:39 PM.

Q: Any others? — A: None until 8:14 PM, when Mrs Pryce asked for the police station.

Q: Could anyone have used the line without you knowing? — A: No. Every call from the house goes through my board.]],
	},
	---------------------------------------------------------------- PHOTOGRAPHS
	{
		id = "PH1", folder = "photos", unlock = "evidence:Desk", image = "rbxassetid://109151230827445",
		title = "Photograph 1: The Study, 8:50 PM",
		text = [[[Police photograph, described by Sgt Moss]

The deceased lies on the floor to the left of the desk. The desk chair is pushed back.

On the right end of the desk stands one bronze horse's-head bookend. On the left end, where its partner stood, there is a clean rectangle in the dust. The books it held have slid over.

The top desk drawer is open.

On the front corner of the desk stands a blue-and-white teacup, half full of cold tea. The King did not take tea after dinner until his nightly cup at 8:10.

The ink blotter on the desk is fresh.]],
	},
	{
		id = "PH2", folder = "photos", unlock = "evidence:Fountain", image = "rbxassetid://139687564163641",
		title = "Photograph 2: The Conservatory, 10:15 PM",
		text = [[[Police photograph, described by Sgt Moss]

Two sets of footprints show on the tiled floor.

First: large boot prints caked with garden mud, running from the garden door straight to the door into the hall.

Second: smaller damp prints of a woman's narrow-heeled shoe, running from the hall door to the fountain, and back again. There is no mud in them. Whoever made them came from inside the house.

On the shelf by the fountain stand six orchids in pots. The soil in every pot is bone dry.]],
	},
	{
		id = "PH3", folder = "photos", unlock = "start", portraits = true,
		title = "Persons of Interest",
		text = "Photographed at Rosewood Castle on the morning of 15 Nov 1930.",
		notes = {
			["Agatha Pryce"] = "Found the body at 8:10 PM.",
			["Barnaby Teague"] = "Out at the garage 7:30 to 7:50 PM.",
			["Colonel Rusk"] = "Owed the deceased £2,000.",
			["Dr. Mabel Finch"] = "Last to see the deceased alive (by her account).",
			["Silas Crowe"] = "Heir. Found with £50 from the desk.",
			["Ivy Larkspur"] = "Kept the household accounts.",
		},
	},
	---------------------------------------------------------------- RECORDS
	{
		id = "R1", folder = "records", unlock = "start",
		title = "Letter from the Royal Bank of Rosewood",
		text = [[12 November 1930. To His Majesty King Hollis (copy sent to Messrs Dunmore & Hart)

Dear Sir,

We write concerning three cheques drawn on your account and paid in at our Mill Street branch:

  9 Sept    £380
  10 Oct    £460
  6 Nov     £580

All three are payable to "I. Larkin & Co.", an account opened at Mill Street in June of this year, address given as 7 Mill Street, Rosewood.

Our clerk has noted that the signatures differ in small respects from your specimen signature. We would be grateful if you would confirm that these payments were made with your authority.

Your obedient servant,
H. Gaunt, Manager]],
	},
	{
		id = "R2", folder = "records", unlock = "start",
		title = "Rosewood Castle Household Register",
		text = [[MRS AGATHA PRYCE. Housekeeper. In service since 1912. Lives in at the Castle.

MR BARNABY TEAGUE. Gardener and driver. Since 1925. Lives at the Lodge cottage.

MISS IVY LARKSPUR. Private secretary. Since March 1929. Lodging: 7 Mill Street, Rosewood. Previous employment: typist, Larkin's Typing Bureau (closed 1928). Duties include the King's correspondence and household accounts.

DR MABEL FINCH. Royal physician (not of the household). Attends the King on Fridays.]],
	},
	{
		id = "R3", folder = "records", unlock = "start",
		title = "Will of King Hollis: Summary by Messrs Dunmore & Hart",
		text = [[Made 1927, unchanged since.

To Mrs Agatha Pryce: £500.
To Mr Barnaby Teague: £200.
To Colonel A. Rusk: release of all debts owed to the deceased at the date of death.
To Dr Mabel Finch: nothing.
To Miss Ivy Larkspur: nothing (not then in service).
The Crown passes by law to his daughter, Princess Rosalind. The residue of his private estate, including the collection of bronzes: to his nephew, Lord Silas Crowe.]],
	},
	{
		id = "R4", folder = "records", unlock = "start",
		title = "Weather Record: Rosewood Observatory",
		text = [[Friday 14 November 1930.

Overcast, dry and windy through the evening. Rain began at 7:44 PM and was heavy until after midnight. Wind westerly, strong gusts.]],
	},
	{
		id = "R5", folder = "records", unlock = "start",
		title = "Telephone Exchange Call Register",
		text = "Calls from Rosewood 21 (Rosewood Castle), Friday 14 November 1930. Copied from the exchange register.",
		table = {
			header = { "Time", "Called", "Cleared", "Operator" },
			rows = {
				{ "4:45 PM", "Rosewood 4 (Bell's, grocer)", "4:48 PM", "D.K." },
				{ "7:22 PM", "Rosewood 9 (Dr Finch's surgery)", "7:39 PM", "D.K." },
				{ "8:14 PM", "Rosewood 1 (Police station)", "8:17 PM", "D.K." },
			},
		},
	},
	{
		id = "R6", folder = "records", unlock = "start",
		title = "W. Pim, Taxi: Fare Book",
		text = "Page for Friday 14 November 1930, entries in pencil.",
		table = {
			header = { "Time", "From", "To", "Fare / note" },
			rows = {
				{ "6:18 PM", "Station (6:00 train)", "Church Lane", "1s 6d" },
				{ "7:35 PM", "Station (7:10 train)", "Rosewood Castle, 7:58", "4s. Young gent, no tip" },
				{ "8:20 PM", "Rosewood Castle", "Station", "Empty. Heavy rain" },
			},
		},
	},
	---------------------------------------------------------------- PERSONAL
	{
		id = "PD1", folder = "personal", unlock = "evidence:Desk",
		title = "Blotter Impression from the Study Desk",
		text = [[[Read in a mirror from the fresh blotting paper on the King's desk. The letter itself was not found.]

"...Dunmore, I can no longer doubt it. The three cheques the bank has queried are in her hand, not mine. I have been a fool to trust her these eighteen months or more. I shall have it out with her tonight, and telephone Inspector Calloway in the morning. Kindly..."]],
	},
	{
		id = "PD2", folder = "personal", unlock = "evidence:Diary",
		title = "King Hollis's Pocket Diary",
		text = [[Wed 12 Nov: Letter from the bank. Can it be?

Thu 13 Nov: Compared the signatures. Not mine. Very like, but not mine.

Fri 14 Nov: Finch 7:00. Afterwards ring for the one concerned and have it out.

Sat 15 Nov: Rusk, about his debt. Must be firm.

(Loose note inside the cover:) Silas wrote again asking for money. No.]],
	},
	{
		id = "PD3", folder = "personal", unlock = "evidence:Desk",
		title = "Memorandum: King Hollis to I. Larkspur",
		text = [[Found in the desk drawer, carbon copy, typed.

FROM: King Hollis
TO: Miss I. Larkspur
DATE: 13 November 1930
RE: Household accounts

Please bring to my study tomorrow evening, after Dr Finch has gone, the household account book and all cheque counterfoils from September to date. I wish to go through them with you personally. There is no need to mention this to Mrs Pryce.

H.V.]],
	},
	{
		id = "PD4", folder = "personal", unlock = "start",
		title = "Memorandum: Dunmore & Hart re Colonel Rusk",
		text = [[FROM: J. Dunmore
TO: His Majesty King Hollis
DATE: 10 November 1930
RE: Loan to Col. A. Rusk, £2,000

As instructed, we wrote to Colonel Rusk on 3 November demanding repayment in full within fourteen days. He has not replied.

Unless you instruct otherwise, we shall begin proceedings against him on Monday 17 November. You will recall that under your will, any debt still owing at your death is forgiven.

J.D.]],
	},
	---------------------------------------------------------------- PRESS
	{
		id = "N1", folder = "press", unlock = "start", newspaper = true,
		title = "Rosewood Gazette, Saturday 15 November 1930",
		headline = "KING SLAIN AT ROSEWOOD CASTLE",
		subhead = "Nephew held for questioning. Police silent on weapon.",
		photo = "Silas Crowe",
		caption = "Lord Silas Crowe, nephew and heir, photographed leaving Rosewood Castle in the company of a constable.",
		text = [[King Hollis, King of Rosewood and a well-known collector of bronzes, was found dead in the study of his castle last night. Police are treating the death as murder.

The alarm was raised at 8:15 by Mrs Agatha Pryce, housekeeper at the Castle for eighteen years, who is said to have found the King on the floor of his study when she brought him his customary cup of tea.

The Gazette understands that Lord Silas Crowe, the deceased's nephew and the principal heir to the estate, was discovered in the study beside the body with a large sum of money about his person. Lord Crowe, who lives in London, is known to have heavy debts and to have quarrelled with his uncle by letter this autumn. He was questioned at length last night.

Also in the house were Colonel A. Rusk, a friend of the deceased since the South African war, the royal physician Dr Mabel Finch, the deceased's private secretary Miss Ivy Larkspur, and members of the household staff.

A neighbour on the Church Lane road reported hearing nothing unusual, the evening being "loud with wind and then rain".

Inspector Calloway of the Royal Guard, who has taken charge, declined to say what weapon had been used or whether an arrest was expected. "Every person in that house will be seen," he told this newspaper. "Nobody is being ruled in or out."

The King leaves one daughter, Princess Rosalind, who was abroad on a royal visit and returns today. She has ordered that her father's killer be found. The royal funeral will be announced.]],
	},
}

-- Letterhead, stamp and signature for each document.
-- badge = the round seal, docType = report name, meta = case line, sig = handwritten signature.
local POLICE = "ROSEWOOD ROYAL GUARD"
local CASE_NO = "Case 30-1114"
CaseData.Style = {
	P1 = { badge = "ACC", docType = POLICE .. " · INCIDENT REPORT", meta = CASE_NO .. " · PC J. Hale · 14 NOV 1930", sig = "PC J. Hale, No. 41", stamp = "HOMICIDE" },
	P2 = { badge = "ACC", docType = POLICE .. " · SEARCH REPORT", meta = CASE_NO .. " · Sgt E. Moss · 14 NOV 1930, 9:00 PM", sig = "Sgt E. Moss" },
	P3 = { badge = "CFB", docType = "ROYAL FINGERPRINT BUREAU · REPORT", meta = CASE_NO .. " · Examined 15 NOV 1930", sig = "D. Ashworth, Examiner" },
	P4 = { badge = "ACC", docType = POLICE .. " · CRIME SCENE REPORT", meta = CASE_NO .. " · Insp. R. Calloway · 14 NOV 1930, 8:50 PM", sig = "Insp. R. Calloway" },
	P5 = { badge = "ACC", docType = POLICE .. " · EVIDENCE / PROPERTY LOG", meta = CASE_NO .. " · Collected by Insp. Calloway, Sgt Moss", sig = "E. Moss" },
	F1 = { badge = "MED", docType = "ROYAL CORONER · POST-MORTEM EXAMINATION", meta = CASE_NO .. " · Dr H. Pell · 15 NOV 1930, 9:00 AM · Rosewood Royal Infirmary", sig = "H. Pell, M.D.", stamp = "CONFIDENTIAL" },
	F2 = { badge = "CL", docType = "ROYAL LABORATORY · TRACE EVIDENCE REPORT", meta = CASE_NO .. " · R. Okafor, analyst · 16 NOV 1930", sig = "R. Okafor" },
	F5 = { badge = "CL", docType = "ROYAL LABORATORY · TRACE EVIDENCE", meta = CASE_NO .. " · J. Whitcombe, analyst · 17 NOV 1930", sig = "J. Whitcombe" },
	F4 = { badge = "CL", docType = "ROYAL LABORATORY · QUESTIONED DOCUMENTS", meta = CASE_NO .. " · M. Lindqvist, examiner · 18 NOV 1930", sig = "M. Lindqvist" },
	F3 = { badge = "ACC", docType = POLICE .. " · EXAMINATION NOTE", meta = CASE_NO .. " · Insp. R. Calloway · 15 NOV 1930", sig = "Insp. R. Calloway" },
	W1 = { badge = "ACC", docType = "WITNESS STATEMENT · AGATHA PRYCE", meta = CASE_NO .. " · Taken by Insp. Calloway · 15 NOV 1930", sig = "Agatha Pryce" },
	W2 = { badge = "ACC", docType = "WITNESS STATEMENT · BARNABY TEAGUE", meta = CASE_NO .. " · Taken by Insp. Calloway · 15 NOV 1930", sig = "B. Teague" },
	W3 = { badge = "ACC", docType = "WITNESS STATEMENT · COL. A. RUSK", meta = CASE_NO .. " · Taken by Insp. Calloway · 15 NOV 1930", sig = "A. Rusk, Col." },
	W4 = { badge = "ACC", docType = "WITNESS STATEMENT · DR MABEL FINCH", meta = CASE_NO .. " · Taken by Insp. Calloway · 15 NOV 1930", sig = "Mabel Finch" },
	W5 = { badge = "ACC", docType = "WITNESS STATEMENT · SILAS CROWE", meta = CASE_NO .. " · Taken by Insp. Calloway · 15 NOV 1930", sig = "Silas Crowe" },
	W6 = { badge = "ACC", docType = "WITNESS STATEMENT · IVY LARKSPUR", meta = CASE_NO .. " · Taken by Insp. Calloway · 15 NOV 1930", sig = "Ivy Larkspur" },
	W7 = { badge = "ACC", docType = "WITNESS STATEMENT · WALTER PIM", meta = CASE_NO .. " · Taken by PC Hale · 15 NOV 1930", sig = "W. Pim" },
	W8 = { badge = "ACC", docType = "WITNESS STATEMENT · DORIS KEMP", meta = CASE_NO .. " · Taken by PC Hale · 15 NOV 1930", sig = "D. Kemp" },
	PH1 = { badge = "ACC", docType = POLICE .. " · PHOTOGRAPH LOG", meta = CASE_NO .. " · Plate 1 of 2", sig = "E. Moss" },
	PH2 = { badge = "ACC", docType = POLICE .. " · PHOTOGRAPH LOG", meta = CASE_NO .. " · Plate 2 of 2", sig = "E. Moss" },
	R1 = { badge = "A&C", docType = "ROYAL BANK OF ROSEWOOD · MILL STREET BRANCH", meta = "Correspondence · 12 NOV 1930", sig = "H. Gaunt", stamp = "COPY" },
	R2 = { badge = "VM", docType = "ROSEWOOD CASTLE · HOUSEHOLD REGISTER", meta = "Kept by A. Pryce · Extract supplied 15 NOV 1930" },
	R3 = { badge = "D&H", docType = "DUNMORE & HART, SOLICITORS", meta = "Summary of testamentary dispositions · 16 NOV 1930", sig = "J. Dunmore" },
	R4 = { badge = "OBS", docType = "ROSEWOOD OBSERVATORY · WEATHER RECORD", meta = "Daily register · 14 NOV 1930" },
	PD1 = { badge = "ACC", docType = POLICE .. " · DOCUMENT TRANSCRIPT", meta = CASE_NO .. " · Evidence item 3", sig = "Insp. R. Calloway" },
	PD2 = { badge = "ACC", docType = POLICE .. " · DOCUMENT TRANSCRIPT", meta = CASE_NO .. " · Diary found on study shelf", sig = "Insp. R. Calloway" },
	PH3 = { badge = "ACC", docType = POLICE .. " · PERSONS OF INTEREST", meta = CASE_NO .. " · Photographed by Sgt E. Moss", sig = "E. Moss" },
	R5 = { badge = "GPO", docType = "ROSEWOOD TELEPHONE EXCHANGE · CALL REGISTER", meta = "Extract certified by D. Kemp · 15 NOV 1930", sig = "D. Kemp" },
	R6 = { badge = "WP", docType = "W. PIM · HACKNEY CARRIAGE · FARE BOOK", meta = "Licence 12 · Taken into evidence 15 NOV 1930" },
	PD3 = { badge = "HV", docType = "ROSEWOOD CASTLE · INTERNAL MEMORANDUM", meta = CASE_NO .. " · Found in study desk drawer", stamp = "PRIVATE" },
	PD4 = { badge = "D&H", docType = "DUNMORE & HART, SOLICITORS · MEMORANDUM", meta = "Supplied by J. Dunmore · 16 NOV 1930", stamp = "CONFIDENTIAL" },
	N1 = { badge = "AG", docType = "THE ROSEWOOD GAZETTE", meta = "Saturday 15 November 1930 · Price one penny" },
}

CaseData.Fields = {
	W1 = { { "Name", "PRYCE, Agatha Mary" }, { "Age", "52" }, { "Address", "Rosewood Castle (lives in)" }, { "Relation", "Housekeeper since 1912" } },
	W2 = { { "Name", "TEAGUE, Barnaby John" }, { "Age", "38" }, { "Address", "The Lodge, Rosewood Castle" }, { "Relation", "Gardener and driver since 1925" } },
	W3 = { { "Name", "RUSK, Col. Alistair" }, { "Age", "64" }, { "Address", "The Grange, Little Rosewood" }, { "Relation", "Dinner guest, friend of the deceased" } },
	W4 = { { "Name", "FINCH, Dr Mabel Ann" }, { "Age", "45" }, { "Address", "The Surgery, 2 Church Lane, Rosewood" }, { "Relation", "Physician to the deceased" } },
	W5 = { { "Name", "CROWE, Silas Edward" }, { "Age", "29" }, { "Address", "14 Albany Court, London" }, { "Relation", "Nephew and heir" } },
	W6 = { { "Name", "LARKSPUR, Ivy Rose" }, { "Age", "27" }, { "Address", "7 Mill Street, Rosewood" }, { "Relation", "Private secretary since March 1929" } },
	W7 = { { "Name", "PIM, Walter" }, { "Age", "51" }, { "Address", "Station Yard, Rosewood" }, { "Relation", "Taxi driver" } },
	W8 = { { "Name", "KEMP, Doris" }, { "Age", "33" }, { "Address", "Exchange House, High Street, Rosewood" }, { "Relation", "Night operator, Rosewood exchange" } },
	F1 = { { "Deceased", "HOLLIS II, King of Rosewood" }, { "Age", "61" }, { "Height / weight", "5 ft 9 in / 168 lb" }, { "Identified by", "A. Pryce; S. Crowe" } },
}

-- Interview questions every suspect can be asked from their profile page.
-- Their statement's own Q&A is offered as well (read from the W document).
-- Answers match the statements, lies included.
CaseData.Interviews = {
	["Agatha Pryce"] = {
		{ q = "Where were you around 7:30?", a = "In my kitchen, from 7:00 until I took the Colonel his cocoa at 7:50. Barnaby was with me until 7:30." },
		{ q = "What did you see or hear tonight?", a = "The study bell at 7:20, and Miss Larkspur going to answer it. After that, nothing but the wind and the rain, and Barnaby's muddy boots at 7:50." },
		{ q = "How did you get on with the King?", a = "Eighteen years I've kept his house. He was particular, but he was fair to me." },
		{ q = "Who do you think did it?", a = "It isn't my place to say. But Lord Silas was standing over him, wasn't he?" },
	},
	["Barnaby Teague"] = {
		{ q = "Where were you around 7:30?", a = "In the kitchen till 7:30, then out at the garage with the car until the rain came. I came back in through the conservatory at 7:50." },
		{ q = "What did you see or hear tonight?", a = "The fountain looking murky when I came through the conservatory. Nobody in the garden that I saw. Too dark and too wet." },
		{ q = "How did you get on with the King?", a = "Well enough. Five years I've driven for him. He paid me and left me be." },
		{ q = "Who do you think did it?", a = "Not my business to guess. I just look after the car and the garden." },
	},
	["Colonel Rusk"] = {
		{ q = "Where were you around 7:30?", a = "In the library with my whisky. I've told you that already." },
		{ q = "What did you see or hear tonight?", a = "The young woman at her typewriter. Clack, clack, clack. Then that dreadful scream." },
		{ q = "How did you get on with the King?", a = "I've known Hollis since the South African war. Lately he was stubborn as a mule about money." },
		{ q = "Who do you think did it?", a = "The nephew, obviously. Turns up in the rain with his pockets full of his uncle's money. What more do you want?" },
	},
	["Dr. Mabel Finch"] = {
		{ q = "Where were you around 7:30?", a = "On the telephone in the cloakroom, from about 7:22 until a little after 7:30. The exchange will have a record of it." },
		{ q = "What did you see or hear tonight?", a = "A heavy thud a few minutes before 7:30. Then, at 7:42, Miss Larkspur in the hall with wet cuffs, shaking her hands dry." },
		{ q = "How did you get on with the King?", a = "I attended him every Friday. He refused me a loan last month, which I minded, but we stayed on good terms." },
		{ q = "Who do you think did it?", a = "He told me he had an unpleasant interview tonight with someone he trusted. I would ask who he trusted." },
	},
	["Silas Crowe"] = {
		{ q = "Where were you around 7:30?", a = "On the train. It got into Rosewood at 7:35. Ask the taxi driver, Pim. He brought me to the door." },
		{ q = "What did you see or hear tonight?", a = "My uncle on the floor, the drawer open, and money in it. That's all. I couldn't hear a thing over the rain." },
		{ q = "How did you get on with the King?", a = "Badly. He thought I was a waster, and he was probably right. He wrote this autumn to say there'd be no more money." },
		{ q = "Who do you think did it?", a = "Not me. Somebody already in that house. He'd been lying there a while when I came in, I'm sure of it." },
	},
	["Ivy Larkspur"] = {
		{ q = "Where were you around 7:30?", a = "In the library, typing. From 7:10 until the police came, apart from fetching my tea." },
		{ q = "What did you see or hear tonight?", a = "Nothing at all. I was concentrating on the letters. The Colonel can tell you, he was there the whole time." },
		{ q = "How did you get on with the King?", a = "He was a kind employer. I've worked for him since last spring. I can't believe he's gone." },
		{ q = "Who do you think did it?", a = "Lord Crowe, I suppose. Everyone knows how badly he needed money." },
	},
}

-- Profile page for each suspect: details, and their own account of the murder hour.
CaseData.Profiles = {
	["Agatha Pryce"] = {
		details = { { "Lives", "In at the castle" }, { "Service", "Housekeeper since 1912" }, { "To the victim", "His housekeeper for eighteen years" } },
		during = "Says she was in the kitchen from 7:00 with Barnaby, who left at 7:30. She saw the study bell drop at 7:20. She took the Colonel his cocoa at about 7:50 and found the King dead when she brought his nightly tea at 8:10.",
	},
	["Barnaby Teague"] = {
		details = { { "Lives", "The Lodge cottage" }, { "Service", "Gardener and driver since 1925" }, { "To the victim", "His driver" } },
		during = "Says he had supper in the kitchen until 7:30, then went out to the garage to get the car ready for Dr Finch. He came back through the conservatory at 7:50 when the rain started, and bolted the garden door.",
	},
	["Colonel Rusk"] = {
		details = { { "Here as", "Dinner guest" }, { "To the victim", "Friend since the South African war" }, { "Money", "Owed the deceased \u{00a3}2,000" } },
		during = "Says he sat in the library with a whisky all evening while Miss Larkspur typed, and did not leave until he heard the scream at 8:10.",
	},
	["Dr. Mabel Finch"] = {
		details = { { "Lives", "Rosewood, at her practice" }, { "Service", "Attends the King on Fridays" }, { "To the victim", "His doctor" } },
		during = "Says she examined the King in the study from 7:00 to 7:15, then telephoned her surgery from the cloakroom from about 7:22 until just after 7:30. She waited in the hall for the rain to ease.",
	},
	["Silas Crowe"] = {
		details = { { "Lives", "London" }, { "To the victim", "Nephew and principal heir" }, { "Money", "Heavily in debt" } },
		during = "Says he was on the train from the city, reached Rosewood at 7:35, and came to the house in Pim's taxi, arriving at about 7:58.",
	},
	["Ivy Larkspur"] = {
		details = { { "Lives", "Lodging in Rosewood" }, { "Service", "Private secretary since March 1929" }, { "To the victim", "His secretary; kept the household accounts" } },
		during = "Says she typed the King's letters in the library from 7:10 until the police came, leaving only to fetch tea from the kitchen at about 7:20. Says the Colonel was with her the whole time.",
	},
}

-- Statement questions are written as interviewer's notes; in the live interview they read as full questions.
CaseData.QuestionText = {
	["The study bell."] = "When did the study bell ring?",
	["And Mr Teague?"] = "Where did Mr Teague go?",
	["The library."] = "What did you see in the library?",
	["Then?"] = "What did you do after that?",
	["You owed the King money."] = "Did you owe the King money?",
	["When you came out?"] = "What did you see when you came out of the cloakroom?",
	["And after that?"] = "What happened after that?",
	["The King refused you a loan."] = "Did the King refuse you a loan?",
	["Why had you come?"] = "Why did you come to the castle tonight?",
	["The fifty pounds."] = "Tell me about the fifty pounds in your pocket.",
	["The study bell rang then."] = "The study bell rang at 7:20. Did you answer it?",
	["Your cuffs were wet."] = "Why were your cuffs wet?",
	["When?"] = "When did you water the orchids?",
}

CaseData.ById = {}
for _, d in CaseData.Documents do
	CaseData.ById[d.id] = d
end

return CaseData

