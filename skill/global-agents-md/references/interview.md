# Interview for a new file

Send these in one message. Leave out a question the request already answers, and tell the user that a skipped question means that section is not written. Each answer feeds the section named in brackets.

1. Needed: how do you want results reported: what comes first, how long, lists or prose? (Talking to me)
2. Needed: what may the agent decide and do alone, and what needs your yes first? Think of spending money, deleting, publishing or sending, pushing code. (Working, Limits)
3. In which language and tone should the agent talk to you, and do files and code follow a different language? In which language should this file itself be written (English usually takes fewer tokens; your own is easier for you to maintain)? (Talking to me)
4. What has an agent done more than once that you had to correct? (any section; each answer is a candidate rule)
5. Which of your own commands, scripts or tools would a model not know, and on which of your machines is each installed? (Tools you will not know)
6. What about your machines breaks the usual assumptions, such as a synced folder, a network disk or an unusual shell, and on which machine does each hold? (Machine facts)
7. What do you use agents for most: coding, writing, admin? Do you have a file or a skill that loads only for that work? (the optional section)
8. Which agent harnesses do you use, and on which machines and operating systems (Linux, macOS, Windows, WSL) will this file load? (wiring, Machine facts)

The first two must be answered before a draft; ask again for those two only.
Turn each answer into rules with the line test and "Writing a rule". Where an answer matches a rule in `rules.md`, start from that rule's wording and keep what the user said beyond it. An answer a current model would follow anyway produces no line.
