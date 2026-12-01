# CS193-Final-Project

Keeps track of practice time & consistency to help user improve in an easier-to-see way

## The Problem

It's easy to lose track of how consistently I practice my instrument. College only makes consistently practice more difficult. The problem compounds with multiple instruments & keeping up with all of them.

## How It Works

- User can add an instrument to a list and tell the program how long they practiced it today
- Program keeps track of when the user practiced what instrument

![System diagram](Downloads/SystemDiagram.png)

## Tech Stack

- **Language** Bash / awt
- **External Tools** cron

## Setup

```bash
git clone https://github.com/TadhgM6/CS193-Final-Project
cd CS193-Final-Project
./install.sh
crontab -e
# write the following lines to the crontab
0 0 * * * CS193-Final-Project/daily.sh
0 0 * * 1 CS193-Final-Project/daily.sh
```

## Usage

- ./add.sh can take either 1 or 2 argumnts
- With 1 argument, add an instrument to the Instruments.txt file
- With 2 arguments, first is the instrument, second is the amount of time practiced
- automatically adds practice time to the correct day and keeps track of practice streak
- cat Instruments.txt to see info
- Format: InstrumentName-MondayPracticeTime-Tue-Wed-Thu-Fri-Sat-Sun-LastWeek-Streak-HasPracticedToday-LongestStreak

## Roadmap

- [ ] Display info in a cooler display
- [ ] Record & play audio
- [ ] Bully you into practicing more with notifications
- [ ] Tuner

## Author

Tadhg Mckiernan, [link github](https://github.com/TadhgM6)
