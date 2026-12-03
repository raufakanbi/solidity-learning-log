# solidity-learning-log
# Solidity Learning Log

Contract I wrote while learning Solidity with Cyfrin Updraft.
These are learning exercises only: not audited and not for production use.

## Contracts

| Contract | What it does |

| SupportDesk | Tracks support tickets: open, escalate (up to 3 times), and rate once. |

## What I practiced

- Structs and dynamic arrays in storage
- Data locations: storage, memory and calldata
- Visibility (external, private) and state mutability (view)
- Input validation with require, including boundary values
- Keeping one rule in one place with a private helper function
- Why editing a memory copy never changes what is saved in storage

## Known issues

**GradeBook**
- Anyone can grade any student, and a grade is permanent, so a stranger could lock in a wrong grade.
- addStudent shows "Name too long" even when the name is too short.

**Library**
- Books can be registered and read, but there is no way to borrow or return them yet, so timesBorrowed stays 0 and isOnShelf stays true.
- A title or author made only of spaces passes the length check.
- One shared error message covers both title and author problems.

**SupportDesk**
- Anyone can escalate or rate any ticket, because the contract does not record who opened it. Planned fix: store the opener's address and compare it with msg.sender once I have covered it in the course.
- Small cleanup left: the struct name should be capitalized and one error message has a typo.

**All contracts**
- Length limits count bytes, not characters. Plain English letters are one byte each, but accented letters use more.

## Edge cases checked in Remix

| Input | Allowed range | Boundary values |
| SupportDesk title length | 3 to 50 bytes | 2, 3, 50, 51 |
| SupportDesk description length | 10 to 200 bytes | 9, 10, 200, 201 |
| SupportDesk priority | 1 to 5 | 0, 1, 5, 6 |
| SupportDesk rating | 0 to 10 | 0, 10, 11 |
| SupportDesk escalations | at most 3 | 3rd works, 4th fails |

## How I built these

I wrote these myself, step by step. An AI tutor reviewed my code and
explained my bugs, but did not write my solutions. I used Google and an AI assistant
to look up syntax I had forgotten.
