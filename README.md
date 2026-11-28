<div align="center">

# Linux: File Permissions Audit & Remediation

**Reviewing a shared project directory against an access policy and correcting only what needed correcting, completed as part of the Google Cybersecurity Professional Certificate**

![Linux](https://img.shields.io/badge/Linux-Bash-FCC624?style=for-the-badge&logo=linux&logoColor=white)
![Command](https://img.shields.io/badge/Command-chmod-1E90FF?style=for-the-badge&logo=gnubash&logoColor=white)
![Control](https://img.shields.io/badge/Control-Least_Privilege-A22846?style=for-the-badge)
![Focus](https://img.shields.io/badge/Focus-Access_Review-6A5ACD?style=for-the-badge)
![Google](https://img.shields.io/badge/Google-Cybersecurity_Certificate-34A853?style=for-the-badge&logo=google&logoColor=white)

---

</div>

## The Task

A research team's shared project directory had drifted out of line with the organisation's access policy. The job was to read the existing permissions, decide which were actually authorised, and correct only what needed correcting.

## Reading the Permission String

| `d` | `rwx` | `rwx` | `rwx` |
|---|---|---|---|
| Type: `d` directory, `-` file | **User** (owner) | **Group** (research_team) | **Other** (everyone else) |

On a file, `x` means run it. On a directory it means enter it, which is why removing `x` rather than `r` is what actually locked the group out of `drafts`.

---

## What Changed, and Why

| File | Before | Command | After | Reason |
|---|---|---|---|---|
| `project_k.txt` | `-rw-rw-rw-` | `chmod o-w` | `-rw-rw-r--` | Other users could modify the file. Write access for everyone was never authorised |
| `.project_x.txt` | `-rw--w----` | `chmod ug=r` | `-r--r-----` | Archived file. User and group read it, nobody writes to it |
| `drafts/` | `drwx--x---` | `chmod g-x` | `drwx------` | Execute on a directory lets you enter it. Removing `x` revoked group access |
| `project_r.txt`, `project_t.txt` | `-rw-rw-r--` | none | `-rw-rw-r--` | Already met the policy. Left alone |

The commands are in [`commands.sh`](./commands.sh).

---

## What I Got Wrong, and What It Taught Me

- **Removed access that was authorised.** Running `g-r` on `project_m.txt` stripped read access the team needed. Over-restricting is a failure too: it stops people working and gets controls worked around.
- **One wrong letter reversed the intent.** `g+w` instead of `g+r` granted exactly the write access the task existed to prevent.
- **A typo silently did nothing.** A misspelled filename returned `No such file or directory`. Without reading the output I would have recorded it as done.
- **Four commands should have been one.** `=` sets a known state; `+` and `-` only adjust what is already there.

## Why This Sits in a GRC Portfolio

Least privilege is a control before it is a command. This is the same work as an access review: establish who is authorised, compare it against what is granted, correct the difference in both directions, and verify afterwards.

---

## Skills Demonstrated

![Skill](https://img.shields.io/badge/Linux_Permissions-informational?style=flat-square)
![Skill](https://img.shields.io/badge/chmod-informational?style=flat-square)
![Skill](https://img.shields.io/badge/Least_Privilege-informational?style=flat-square)
![Skill](https://img.shields.io/badge/Access_Review-informational?style=flat-square)
![Skill](https://img.shields.io/badge/Verification-informational?style=flat-square)

---

## Full Report

The step-by-step lab write-up with screenshots: [`Linux_File_Permissions_Report.pdf`](./Linux_File_Permissions_Report.pdf)

---

<div align="center">

Part of my portfolio: **[ugartificalg8djpg.github.io](https://ugartificalg8djpg.github.io/)**

</div>
