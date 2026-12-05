# CONTRIBUTING
Read this guide before you open a pull request. PRs that do not follow it may be closed.

You must be in our [Discord](https://discord.gg/NCFXUAgCPT) to make any PRs unless specifically given exemptions. If we cannot communicate with you outside of Github and cannot verify who you are, we may close any and all PRs from you.

Guide adapted and substantially modified from TGStation's CONTRIBUTING.md guide with elements taken from the CM-SS13's guide.

1. [Reporting Issues](#reporting-issues)
2. [Team](#team)
3. [Talk to us before major features](#talk-to-us-before-major-features)
4. [Code Quality](#code-quality)
5. [Generative AI](#generative-ai)
   1. [Art and Sound](#art-and-sound)
   2. [Writing](#writing)
   3. [Code](#code)
   4. [PR Descriptions & Changelogs](#pr-descriptions--changelogs)
   5. [Design](#design)
   6. [Consequences](#consequences)
6. [Pull Request Process](#pull-request-process)
7. [Justifying Your Changes](#justifying-your-changes)
8. [Porting features/sprites/sounds/tools from other codebases](#porting-featuresspritessoundstools-from-other-codebases)
9. [What we don't want](#what-we-dont-want)
   1. [Spriting](#spriting)
   2. [Mapping](#mapping)
   3. [Coding](#coding)
   4. [Frozen](#frozen)
10. [Banned content](#banned-content)
    1. [Real world hate](#real-world-hate)
    2. [Real history and modern politics](#real-history-and-modern-politics)
    3. [Other](#other)
11. [A word on Git](#a-word-on-git)

## Reporting Issues

If you encounter an issue in game, report it in one of the following three channels:
- Bug Reports thread on Discord
- Feedback thread if it is an ongoing testmerge or there is a known and active coder managing the feature
- GitHub Issue Tracker (Note not all coders pay attention to this)

Please limit this to bug reports, unintended exploits or interactions rather than feature requests.

## Team
Azure Peak is maintained by a small team of people.
- Maintainer: @FreeStylaLT - They have the main right for any final merge
- Staff Developers / Coder: @Ryan180602, @WeNeedMorePhoron - They have access to server logs and staff permissions and will generally be handling some reviews and domains they're experienced in.

Consult @FreeStylaLT for everything not covered below or where one of the staff coder / developer disagree with you, major combat rework etc.

Consult @Ryan180602 for most matters related to martial, PVP and performance

Consult @WeNeedMorePhoron for most matters related to economy, mage, PVE, adventurer gameplay loop and server performance

Maintainers and staff developers may close any PR at their discretion, including for reasons not listed in this guide. We will give a reason when we do.

## Talk to us before major features

If your PR is major, or will take a lot of effort, discuss it with a maintainer or staff developer on Discord. This includes:
- New systems, roles, antagonists or game modes
- Major rework / removals of existing systems
- Large balance passes
- Large map changes
- Large refactors and ports from other codebases
- Adding, removing, or substantially changing the availability of races or classes. This requires prior approval from the MAINTAINER of the server.

Your idea may conflict with plans in progress, someone else may already be working on it, it may not fit the direction of the game or the idea is bigger than we can trust you to pull off properly. A short conversation can save you weeks of work.

If it conflicts with what we have in mind or you are unlikely to be able to carry through the PR to a satisfactory conclusion and maintain it afterward, it will be closed.

A major PR opened without this conversation may be closed regardless of how complete it is. We may also close a PR that is too large for our team to review with confidence, without reviewing it in full.

## Code Quality

We reserve the right to reject any PR with serious code quality problems, whether it was written by a person or by AI. This applies regardless of how good the feature, sprites or sounds are. Since the vast majority of merged code tends to fall to the staff coder team to maintain, we hold them to a minimal standard.

This also applies retroactively to previously merged code or PR, if we discover later on that the efforts needed to remedy the issue is substantially more than that needed to remove it, and neither the original author nor any follow on author is willing to perform the work necessary to remedy it.

Common problems:
- **Duplicated code.** Copying an existing proc, type, and editing the copy without reusing, extending or subtyping the original unnecessarily.
- **Performance** - Expensive work in `Life()`, `process()`, movement and per tick loops, large `view()` and `range()` scans. Needless `spawn()` and `sleep()`. Unended timers or processing. Massive amount of unnecessary tgui updates and / or lack of usage of static data.
- **Hard deletes.** - References that are not cleaned in `Destroy()`
- **Ignoring existing systems.** Building a new framework when a component / subsystem etc. already do the job.
- **Magic Numbers** - Large amount of tuning values that is buried in code
- **Leftovers** - Commented out code, debug output and dead code
- **Undocumented changes** - Changes left undocumented through gross negligence or deliberate deception.

## Generative AI
We believe it is important to maintain overall quality and design coherence in our codebase. Thus, we have restrictions on the use of Generative AI. Here are our policies:

### Art and Sound
Do not use generative AI to make any player-facing art or sound. This includes sprites, icons, voices (Excluding voice bank software for example, that merely remixes existing human recorded voice, i.e. some version of vocaloid, provided the license is acceptable for usage here), songs etc. Tracing, painting over or cleaning up an AI generated image is unacceptable. This also applies to art and sound ported from other codebases.

Generative AI Tools that are used to help recolour, cut, convert or rearrange works made by a person are fine. In general, if a non-AI tool can and already do that, you may use AI for it, for example:
- Palette swapping sprites
- Cutting sleeve sprites out of an existing sprite
- Trimming, converting, adjusting the volume of sound files.

Using AI as a sounding board for feedbacks without having it complete the final work is also acceptable.

### Writing
Player facing text must be written by a person. This includes names, descriptions, lore etc.

You may use AI to:
- Catch spelling and grammar mistakes, suggest words
- Find reference, research a topic
- Brainstorm, planning structures before you write.
- Rearrange and do minor corrections / writings without taking over a substantial portion of your work.

We'll reject overly flowery or explanatory text, whether human or AI generated.

### Code
You are responsible for every single line in your PR, whether it is written by hand or by AI. If you cannot explain how your code works, it can and will be closed.

### PR Descriptions & Changelogs
PR descriptions and changelogs is subject to the same rules as player-facing writing. It should be written by human and AI should only be used to summarize data or correct typos / grammatical errors etc.

### Design
You may use AI to substantially refine, brainstorm and help with design documents or even presenting and creating them, but the substance must be made by a human and the final decision should rest with a human.

### Consequences
Violating our generative AI policy may result in the PR being closed or rejected and if egregious and consistent, may result in a ban from contributing to our repository.

If unsure, ask on Discord

## Pull Request Process

There is no strict process when it comes to merging pull requests. Pull requests will sometimes take a while before they are looked at by a maintainer; the bigger the change, the more time it will take before they are accepted into the code. Every team member is a volunteer who is giving up their own time to help maintain and contribute, so please be courteous and respectful. Here are some helpful ways to make it easier for you and for the maintainers when making a pull request.

- Make sure your pull request complies to the requirements outlined here

- You are expected to have tested your pull requests if it is anything that would warrant testing. Text only changes, single number balance changes, and similar generally don't need testing, but anything else does. This means by extension web edits are disallowed for larger changes.

- You are going to be expected to document all your changes in the pull request. Failing to do so will mean delaying it as we will have to question why you made the change. On the other hand, you can speed up the process by making the pull request readable and easy to understand, with diagrams or before/after data. Should you be optimizing a routine you must provide proof by way of profiling that your changes are faster.

- We ask that you use the changelog system to document your player facing changes, which prevents our players from being caught unaware by said changes.

- If you are proposing multiple changes, which change many different aspects of the code, you are expected to section them off into different pull requests in order to make it easier to review them and to deny/accept the changes that are deemed acceptable.

- If your pull request is accepted, the code you add no longer belongs exclusively to you but to everyone; everyone is free to work on it, but you are also free to support or object to any changes being made, which will likely hold more weight, as you're the one who added the feature. It is a shame this has to be explicitly said, but there have been cases where this would've saved some trouble.

- If your pull request is not finished, you may open it as a draft for potential review. If you open it as a full-fledged PR make sure it is at least testable in a live environment. Pull requests that do not at least meet this requirement will be closed. You may request a maintainer reopen the pull request when you're ready, or make a new one.

- While we have no issue helping contributors (and especially new contributors) bring reasonably sized contributions up to standards via the pull request review process, larger contributions are expected to pass a higher bar of completeness and code quality _before_ you open a pull request. Maintainers may close such pull requests that are deemed to be substantially flawed. You should take some time to discuss with maintainers or other contributors on how to improve the changes.

- After leaving reviews on an open pull request, maintainers may convert it to a draft. Once you have addressed all their comments to the best of your ability, feel free to mark the pull as `Ready for Review` again.

## Conduct
The same standards apply on GitHub, on Discord and in game. Being consistently hostile toward players, contributors or staff, in PR discussions, feedback threads or anywhere else, can get your PRs closed and you banned from the repository. A ban from the Discord or the game may also extend to the repository.

## Justifying Your Changes

You must explain why you are submitting the pull request in the "Why It's Good For The Game" section of your pull request, and how you think your change will be beneficial to the game. Failure to do so will be grounds for rejecting your pull request wholesale, or requiring that you fix it before your pull request is merged. A reasonable justification for your changes is a requirement.

Your "Why It's Good For The Game" section must make a good faith and reasonable attempt to:

- Assert and argue that the current state of affairs in the game is not good, and needs changing.
- Assert and argue that your pull request will either fix or help fix the problems you described.
- Assert and argue that any downsides introduced by your solution as a matter of design, if any, are worth it, and why they are worth it.

More controversial changes have higher standards for justification to be considered reasonable. A bugfix for example does not typically require any effort at all in justification as its value to the game is usually self evident, however a major feature overhaul or balance change may require significant explanation to adequately justify its supposed benefit to the game.

This is still a requirement if your pull request is supported and/or requested by maintainers before it is opened. This is still a requirement if your pull request is supported and/or requested by staff developers before it is opened. The purpose of arguing for your changes is not to convince just the maintainer team of its merits, it is to document the "why" behind your changes to the game to a necessary level of detail. The reason behind a change must exist as it is the purpose of this codebase to improve the game, thus said reasoning must be adequately stated and explained.

This is also still a requirement if your pull request has a corresponding design document that justifies your changes inside it. You must always properly justify changes (those that actually need justification) within the pull request, even if you also do it elsewhere. This is to ensure that:

1. All reviewers can easily see the reasoning behind your changes on the pull request itself, no reliance on other sites required.
2. The actual, manifested implementation of the idea behind the design document is being justified after said implementation is actually realized. This is in contrast to any reasoning put on the design document itself, which very well may have been made before any work was done on it, possibly even by an author different from the author of the pull request. Any idea in the design document may have had compromises put into it due to complications not seen in the original vision, thus the current state of the implementation (the pull request as it stands) must be defended, explained, and ultimately justified in and of itself. Of course, you should still list the design document the pull request is implementing, and may even use arguments from the design document if said arguments are applicable to the current reality of your proposed changes.


## Porting features/sprites/sounds/tools from other codebases

If you are porting features/tools from other codebases, you must give them credit where it's due. Typically, crediting them in your pull request and the changelog is the recommended way of doing it. Take note of what license they use though, porting stuff from AGPLv3 and GPLv3 codebases are allowed.

Regarding sprites & sounds, you must credit the artist and possibly the codebase. All assets including icons and sound are under a [Creative Commons 3.0 BY-SA license](https://creativecommons.org/licenses/by-sa/3.0/) unless otherwise indicated.

## What we don't want
The following list is non-exhaustive, but should give you a good idea of what we don't want to see in Pull Requests.

### Spriting
- Sprites that don't match the setting's art style, unless acceptable as a temporary stand in.
- Unique role items in the loadout

### Mapping
- Making a map substantially bigger.
- Expanding faction spaces or giving roles additional utilities that take over other roles' niches.
- Luxuries that do not fit the time period.
- Houses or dungeons with excessive amount of loot.
- Event or unused maps.

### Coding
- Player-facing pure HTML UIs
- Power creep: Free virtues, extra slots, master skill classes w/o prior approval
- Eating another role's niche
- Bringing back removed content without justification
- Prior denied content/PRs (without approval)
- Balance meant solely or mostly for another server
- Player command bars or anything that presents a substantial and unjustified security risk or gives a disproportionate advantage to players who can set up external macros
- Patching legacy UI instead of improving the new one
- Clones of modern published games, even with names or art changed. Well known public games such as chess, poker or blackjack are fine.
- New sexual content, such as ERP mechanics, explicit sprites, or explicit text. This requires prior approval from the MAINTAINER of the server.

### Frozen
- Sometimes, we will declare a month or a time period where we do not accept content of certain type - most often a "No Jak" - no low effort balance or class changes. If you do not receive prior approval after discussion, your PR can be closed unilaterally.

Remember that the list is not exhaustive. And you can freely contribute a PR with content that can be shuffled into the “What we don’t want” category, and still get it merged. It is just unlikely without prior talk/approval from a maintainer or staff developer.

## Banned content

Roguetown and its forks have a troubled history. The codebase was partially founded by people of extremely dubious political affiliations, before our fork was started by people who began ridding it of these problematic elements.

A PR containing any of the following will be closed. Content found after merge can be removed without discussion by any of the coder team. The author may be banned from the repository if it was found to be deliberate and egregious.

This list only covers what we already know about or common cases. Acting in bad faith, adding disguised content, rules lawyering or hostility in review can get you banned from the repository on first notice.

### Real world hate
- Nazi, neo-Nazi and fascist content: names, symbols, uniforms, slogans and anything styled after them.
- The KKK and other hate groups or movements: names, ranks, titles and rituals, including fantasy versions of them.
- Hate symbols and codes, including ones disguised as heraldry, runes, numbers or item names.
- Real religious symbols placed to mock or degrade, such as a Star of David on a carpet.
- Real world slurs anywhere, including variable names, comments and commit messages.
- Modern race science and its language, such as eugenics, racial hygiene, phrenology, "master race", "subhuman", "race mixing", "race wars". These are 19th and 20th century concepts and ideas, widely derided and have no place in the setting.
- Caricatures of real ethnic, religious, sexuial or gender identity groups, including through fantasy cultures based on them.
- Glorifying real terrorists, mass shooters, genocides or atrocities, and memes built on them.

### Real history and modern politics
The world of Azure Peak draws on real history all the time. Atrocities can and do exist in the setting as history or even ongoing events. Treat them with weight.

The line is:
- **No modern politics.** No real politicians, parties, movements or current events from within living memory (roughly the last hundred years), and no jokes about them.
- **No modern real people.** No references to real people from that period, or to players, contributors and staff.
- **No copies of modern atrocities.** Do not build a fantasy version of a modern genocide and do not use terms coined by their perpetrators.
- **Depict, don't endorse.** Characters or in world opinions may believe a massacre was righteous. The content itself cannot present it as good or play it for laughs.
- **Do not caricature cultures.** Fantasy cultures may and will often draw from real ones. They cannot be built as a mockery of a real ethnic or religious group.

Prejudice in Psydonia should take the forms a 14th to 17th century person would know - based on faith, heresy, lineage and foreignness.

Examples that are fine: Inquisition burning heretics, countries expelling and forcibly resettling people in its history, slave trades.

Examples that are not:
- A faction modelled on the KKK
- A crit message that is a direct reference to a modern assassination
- A fantasy race being herded into camps styled after the SS
- Language replacement for cultures that turns non-anglophone cultures into a caricature based on linguistic memes, such as cultivation memes, weeb samurais or fake Slavic accents
- A Star of David on a carpet
- A swastika disguised as heraldry
- An antisemitic reference calling a banking machine a Shylock

Unfortunately, all of the not fine examples are real occurrences on this or other codebases of this lineage.

### Other
- Sexual content involving minors, or characters who look or are described as children.
- Sexual content involving animals, simple animals, familiars or mounts, even when a player controls them.
- Malicious code: backdoors, hidden admin powers, and code that collects player data or contacts outside servers without saying so in the PR.
- Code which violates GitHub's [terms of service](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service).

Just because something isn't on this list doesn't mean that it's acceptable. Use common sense above all else.

## A word on Git

This repository uses `LF` line endings for all code as specified in the **.gitattributes** and **.editorconfig** files.

Unless overridden or a non standard git binary is used the line ending settings should be applied to your clone automatically.

Note: VSC requires an [extension](https://marketplace.visualstudio.com/items?itemName=EditorConfig.EditorConfig) to take advantage of editorconfig.

Github actions that require additional configuration are disabled on the repository until ACTION_ENABLER secret is created with non-empty value.

