# XIVPlayer

## 0.12.1

- **Every rank counts**: a buff in your whitelist or blacklist covers all its ranks, so a list made at one rank keeps working once you learn the next, and another player's rank of it counts too.
- The list editor is FrogLib's now (shared with XIVParty); it works as before (FrogLib 1.32.0).

## 0.12.0

- **MP gauge on its own**: Layout has "Detach the MP gauge". Turned on, both gauges stay where they are, and while the bar is unlocked you can drag MP anywhere by itself (or type its place in the new MP position row). HP keeps the cast bar, swing timers, buffs and PvP badge; debuffs stay over MP. The cast bar and swing timers stay put too. The mana gauge a druid's forms show sits beside MP and goes with it, and clicking either gauge still targets you. Turn it off to put MP back beside HP at the gap.

## 0.11.1

- **Type where things go**: the Layout, Pet and Pet's target pages have a Position row, x and y of the frame's middle from the middle of the screen (right and up are +), so you can line frames up exactly. Type a number and press Enter, or use - and + (shift-click for 10); the numbers follow along while you drag. Every number in the settings can be typed now as well as stepped with - and +: click it, type, press Enter (Escape puts it back). That covers the cast bar's and swing timers' left/right and up/down too.

- **Lighter**: changing a buff list, blacklist or count changes the icons in place, where each change used to build a new set and leave the old one in memory. The pet bar redraws its HP and resource only when they change, where it used to redraw everything twenty times a second (the resource, its range and its target's frame are still checked that often, as the game doesn't report them promptly), and nothing runs while you have no pet. It also draws names in Russian, Korean or Chinese. The swing timer runs nothing while neither hand swings, the cast bar listens to your casts only while it's on, and a warrior's or rogue's casts aren't looked up for a mana cost.
- The five-second rule starts after a spell whose mana cost the game keeps hidden (FrogLib 1.27.0).

- **What's new box**: the first login after an update shows what changed since the version you last played, in a box you close with Escape (one box for every Frog Wizard addon that updated); with the gamepad interface on, one line in chat instead ("XIVPlayer updated to 0.11.1 - what's new: /xivp"). The settings have a new What's new page with this version's notes and the two before, and XIVPlayer's page in Options > AddOns shows this version's. Nothing on a new install, and in a fight it waits until it's over.

## 0.11.0

- **PvP flag**: while you're flagged for PvP, your faction's PvP badge shows left of the HP gauge (the free-for-all one where everyone fights everyone), with the time left before the flag drops under it once it's counting down. It's on by default; a new **Status** tab turns it and the countdown on or off, sizes it and nudges it. Unlock the bar (Layout) to see a sample while you place it.
- The resting "Zzz" settings moved to the Status tab too, and the Zzz moves out past the PvP badge while both show.
- Lighter with the swing timer off (the default): it no longer listens to every target change, fight and haste change, and stops turning the game's swing range check back on.
- Shared code (FrogLib 1.26.0): the PvP badge's sample.

## 0.10.3

- **Spell IDs can be turned off**: the "Spell ID: 123" line on buff and spell tooltips now has a setting, "Show Spell IDs on buff and spell tooltips", on the Buffs and Debuffs tabs. It's on by default, as before; untick it to keep tooltips clean.
- With Personal Resource Tweaks loaded too, the line shows once, and while either addon has it on. Shared code (FrogLib 1.25.0).

## 0.10.2

- Under the hood: the HP, MP and TP colours are FrogLib's (1.14.0), shared with the new XIVParty. Nothing changes in how it looks.

## 0.10.1

- Clearer names for the Buffs tab's two choices: "Whitelist: only these" and "Blacklist: all except these", and the list's heading says what it does in each ("only these buffs show" or "every buff shows except these").

## 0.10.0

- **Show every buff**: the Buffs tab has a new "Buffs shown" choice, "All except the ones listed", which shows all your buffs and hides only the ones you add to its list (a blacklist), rather than listing every buff you want to see. Up to 32 show by default ("Most shown"). "Hide if over (mins)" works for it as it does for debuffs, dropping long buffs like an hour's food without listing them, though it also drops buffs that never run out, such as forms and auras. Your whitelist is kept for switching back; it stays the default, so nothing changes until you pick the new choice.

## 0.9.3

- Its chat lines (the aura list commands) wait for the end of combat when they come during it; the aura picker's "leave combat" shows on screen at once. Shared code (FrogLib 1.13.0): chat lines that come during combat wait for it to end (a line printed in combat taints the chat history, as EllesmereUI found).

## 0.9.2

- An interrupted channel shows red "Interrupted" rather than ending as if finished.
- The swing bars no longer show an empty off-hand or ranged bar mid-fight when a haste proc makes your attack speed secret, and no longer lay themselves out again on every haste change.
- The cast time is written twenty times a second rather than every frame.
- The pet's portrait no longer goes blank after a loading screen. The pet frame listens only to your pet's and your own unit events, not every unit in a raid.
- Shared code (FrogLib 1.12.0): see its notes for the rest of what's fixed.

## 0.9.1

- Under the hood: the five-second rule's strip under the mana gauge now comes from FrogLib, shared with FrogFrames and Personal Resource Tweaks; clearer names and shorter notes throughout. It looks and works the same.

## 0.9.0

- **Incoming heals** on the HP gauge: while a heal is being cast on you, a teal fill past your health shows where it will be once the heal lands, as Blizzard's personal resource display shows it. Your own heals are a touch brighter than other people's. A shield on you starts where the heals end. On by default; it can be turned off, and its colour changed, on the Layout tab.
- The settings window is a little taller, to fit the new options.

## 0.8.1

- Options > AddOns with the gamepad interface: the Frog Wizard pages no longer upset the game's gamepad navigation (which could bring up errors on opening the settings). From FrogLib 1.5.0.

## 0.8.0

- **Resting**: "Zzz" left of the HP gauge while you're resting (an inn or a city, where rested XP builds up), as Blizzard's player frame shows it, in the bar's font, pulsing slowly. Its text, size, nudge, colour and pulse are on the Text tab, and it can be turned off. A sample shows while the bar is unlocked.

## 0.7.0

### A frame for your pet
- New **Pet** tab: your pet's own frame in the player bar's FFXIV look (the same gauge style, texture and font): its name over an HP gauge and a resource gauge (mana, focus or energy, whatever the pet has, in its colour), each with the small label and big number under it.
- Text under each gauge on the left, in the middle and at the right end, from templates (value, max, percent, name), and the name's own template. Empty hides a text.
- A hunter's pet's happiness, shown or hidden, with its size and place to set; an optional round portrait; gauges that ease to new values or jump.
- Its own place (drag it while unlocked; a sample shows when you have no pet) and scale. Click it to target your pet, right-click for its menu.
- With no pet: hidden, or an empty frame. Pet dead: dimmed, hidden or left as it is. Out of range: dimmed (each opacity yours to set).
- Each part can be turned off: name, portrait, HP gauge, resource gauge, happiness. Blizzard's pet frame can be hidden.

### Your pet's target
- New **Pet's target** tab: an optional frame of its own for what your pet is attacking: its name (coloured by how it feels about you), HP and resource, the same way, with its own place, scale, sizes and text. Off to start with.

- The settings window is wider, its tabs share the width, and it has a search box (from FrogLib).

## 0.6.1

- Settings: a dropdown shows the current choice afresh whenever its page opens, and shift-clicking + or - moves ten steps at once. The settings controls now come from FrogLib, shared with Frog Wizard's other add-ons.
- Where you drag it is now kept only in its own settings, not also in the game's layout file, so the two can't disagree about where it goes.
- The list of auras on you (to pick one to add) leaves out ones the game hides from add-ons instead of failing on them, and says when you have none.

## 0.6.0

### Mana in real time
- The MP gauge and its number now move in real time, the way Blizzard's own mana bar does, instead of jumping every couple of seconds. The gauge eases smoothly to each new value.
- New: your **mana regen** after the MP number, live (for example "+7.5/s"), straight from the game's own figure (the character sheet's Mana Regen). It can show per 5 seconds instead ("+37 mp5").
- New: the **five-second rule**. After you spend mana a thin strip fills under the MP gauge for the five seconds until your regen starts again, and the regen number dims meanwhile.
- Both are on the Text tab and can be turned off. They follow your mana onto the extra MP gauge in bear and cat form.

### Swing timers
- New **Swing timer** tab: main hand, off hand (when you dual wield) and ranged timers in the same FFXIV look as the cast bar (same gauge style, texture and font, the hand's name on the left and the time to your next swing on the right).
- Show them in combat, with an enemy targeted, either, or always. Each hand can be turned on or off, and the size, colours, name and time text are yours to set.
- Out of range of your target, a timer dims and its time turns red.
- Can hide Blizzard's own swing timers.
- Off until you turn it on. Unlock the bar (Layout tab) to see samples and drag the timers where you want them.

### HP and MP further apart
- The gap between the HP and MP gauges now goes up to the width of your screen, with a slider. With a wide gap the two sit either side of your action bars, which suits gamepad players. A new button centres the bar across the screen so they spread out evenly. Shift-click - or + for bigger steps.
- Clicking the gauges to target yourself now only works on the gauges themselves, so the space between them (your action bars) gets its own clicks.
- Existing layouts don't change.

### Fixes
- The cast bar no longer errors when the game hides the spell's start and end times: the latency shade is left off for that cast. While unlocked, a cast of yours shows over the sample.
- **Hide Blizzard's cast bar** now works with the gamepad interface. The game uses a separate cast bar in gamepad mode, and only the usual one was being hidden.
- **Hide Blizzard's cast bar** and **Hide Blizzard's player frame** now hold during combat as well. Before, when the game re-laid out the bottom of the screen mid-fight, Blizzard's cast bar could come back until the fight ended. They're now also hidden again after loading screens and Edit Mode layout changes.
- With Blizzard's cast bar locked under the player frame (Edit Mode), hiding the player frame no longer hides that cast bar along with it.
- Hiding Blizzard's frames now goes through code shared with the other Frog Wizard add-ons, so two of them hiding the same frame (FrogUI or FrogFrames hiding the player frame, say) agree: it stays hidden until neither wants it hidden. A cast bar you lock under the player frame while it's hidden now stays on screen too.
- The spell ID line on tooltips no longer causes an error when the game hides an aura's spell.
- HP and MP number templates with more than six words now keep updating.

### Under the hood
- The click buttons, power colours, percentages and text templates are FrogLib's, shared with the other Frog Wizard add-ons.

## 0.5.3

### Under the hood
- Shares its options page and its texture and font lists with the other Frog Wizard add-ons (one copy of the code, so a fix reaches them all at once). Nothing changes in how it looks or works.

## 0.5.2

### Options
- Listed with the rest of Frog Wizard's add-ons: under a "Frog Wizard" heading in the AddOn list, and in its own "Frog Wizard" section of Options > AddOns, whose page lists them all with a button to each one's settings.

## 0.5.1

### Fixes
- Fixed a "file not found" font error after EllesmereUI is turned off or removed while its font (Expressway) is chosen. The game's standard font is used until you pick another.
- Hiding Blizzard's player frame now works alongside other add-ons that hide it the same way, instead of the two undoing each other.

## 0.5.0

### Mana in forms
- In a druid's bear or cat form, a third **MP** gauge beside the form's resource shows the mana you'll have back in caster form. Shadow priests and Elemental shamans get it too.
- Can be turned off on the Layout tab ("Show my mana in forms").

### Blizzard's player frame
- New **Hide Blizzard's player frame** setting (Layout tab), off by default. Your pet frame and totems stay where they were. Turned on or off in combat, it takes effect once combat ends.

## 0.4.2

### Debuffs
- New **Hide if over** setting (Debuffs tab): hides debuffs lasting longer than the minutes you choose, e.g. 30 to hide Boosted Rest's hour. Combat debuffs and short lockouts still show.
- The game only lets addons hide a few of your own debuffs by name, so the "Debuffs to hide" list often can't hide one (like Boosted Rest). The Debuffs tab now says so and points to Hide if over.

## 0.4.1

- No changes in the game. From this version, releases are published automatically to CurseForge and GitHub.

## 0.4.0

### Cast bar
- Shows your latency: the end of the bar your connection takes up is shaded (on the left for channels), so you can see when it's safe to queue your next cast. Its colour can be changed.
- Can show the spell's icon to the left of the bar, at a size of your choosing.

### Options
- Now listed in the game's Options > AddOns, with a button that opens its settings and a list of its slash commands.

### Fixes
- Fixed a "forbidden object" error that could appear when status-effect text updated in restricted content (for example in combat).
