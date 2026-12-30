# The Niku Club: Murder Mystery, 1st Edition

![Murder Mystery](images/thumbnail-pink-girl.png)

A pink, lavender and blood-red murder mystery for Roblox, for 1 to 4 players.

**The King Is Dead.** King Hollis of Rosewood is found dead in the study of Rosewood Castle at 8:10 PM. Princess Rosalind has opened the royal case file to the Niku Club. Search the castle, check the body, read the forensic reports, question the six members of the royal court, and name the killer. Each player gets one accusation.

## How it plays

- **Case file:** 32 documents in 7 folders: police reports, forensics, witness statements, photographs, records, personal papers and the press.
- **Evidence:** press R at a glowing spot or click the object itself. Checking the body (E) opens the autopsy report.
- **Suspects:** press E on a suspect to open their profile, then ASK A QUESTION. Every answer is saved in your notes bag.
- **Accusation:** one per player. The full solution is revealed when everyone has accused or the 20 minutes run out.
- **Rooms:** every case is a private server. Press PLAY to open your room, then send your friends its 5-character code. Only people with the code can join, up to 4 per room.

## Files

| Path | What it is |
|---|---|
| `src/ReplicatedStorage/CaseData.lua` | All case documents, suspect profiles and interview answers (ModuleScript) |
| `src/ServerScriptService/MysteryServer.server.lua` | Round loop, evidence, suspects and the solution (Script) |
| `src/ServerScriptService/RoomServer.server.lua` | Private room codes (Script) |
| `src/StarterPlayerScripts/MysteryClient.client.lua` | Welcome page, HUD and case-file screens (LocalScript) |
| `images/` | Game icons and thumbnails |

The castle map itself lives in the Roblox place, not in this repository.

All story, names and documents are original.
