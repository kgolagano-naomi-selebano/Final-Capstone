# Business Questions

This project answers the following questions for Sizwe Coffee (Pty) Ltd leadership — Nomsa Dlamini (Financial Director), Bongani Twala (National Sales Manager), and the Board.

Sizwe closed FY2025 with R480m revenue, up 8.8%. Gross margin fell from 34.7% to 33.0%. The overdraft was drawn twice in a year when revenue grew. The management pack shows every channel at ~33%, so it explains neither.

**Overarching question:** What is actually happening to this business, and where should the next R5 million go?

## Phase 1 — Understand the Business

1. What tables do we have, and how do they join?
2. What is the grain of each table — what does one row represent?
3. What are the primary keys, foreign keys, and cardinality?
4. Can an invoice be joined to an order? If not, what does that prevent us from proving?
5. What are the row counts and date ranges? Does the data cover full FY24 + FY25?
6. Where are the missing values — and which are data errors vs real business features?
7. What does not join the way we expected? How many orphans, and what Rand value do they represent?
8. Does FY2025 revenue tie to the control total of R480,000,023.35?
9. Which tables will we use, which will we leave out, and why?

## Phase 2 — Diagnose the Margin

10. What is total revenue, COGS, gross profit, and gross margin in FY24 vs FY25?
11. Did we sell less, or did COGS outgrow revenue?
12. Did margin fall because of channel mix — Subscription vs Wholesale?
13. Did each product line become less profitable, or did we just sell more of the cheap one?
14. Which product line grew, and what margin does it carry?
15. Was the margin fall caused by discounting? Test it properly and report the figure either way.
16. How much of the 1.69pp fall is mix shift vs within-line price, discount, and cost?

## Phase 3 — Follow the Cash

17. How much cash is sitting in debtors at year-end FY24 vs FY25?
18. How much of the debtors book is overdue vs not yet due?
19. How long does it take to collect in FY24 vs FY25 — in days?
20. Is the slowdown in Subscription or Wholesale?
21. Did customers become slower to pay, or did Sizwe decide to let them pay later?
22. What are the contract terms vs actual days to pay?
23. What costs of selling to a customer never reach COGS and are therefore invisible to gross margin?
24. How much are listing fees and trade promotions, and which parts of the business carry them?

## Phase 4 — Build the Venture Case

25. If we compare on gross margin alone, what do we see — and why is that the wrong lens?
26. What does R1 of revenue cost to win, to service, and to finance in each part of the business?
27. What is contribution per R1 of revenue for Subscription vs Wholesale, using a measure that captures those costs?
28. What is it worth to shift revenue from one part of the business to the other?
29. What are the explicit assumptions — acquisition cost, new revenue, ramp, contribution rate, cost of capital, debtor days target?
30. What limits how fast the opportunity could grow — capacity, customers, cash, people?
31. What is the realistic ceiling for growth?
32. What would have to be true for this to fail? Name at least three specific risks, each with evidence from the data.
33. What should Nomsa do with the R5 million, in concrete terms, and what return should she expect by when?
34. Should the funding be released all at once, or gated — and what is the gate?

## Phase 5 — Present It

35. What is the decision the Board is being asked to make?
36. What does Nomsa need to hear to trust the numbers?
37. What will Bongani push back on, and how do we handle it without blaming Wholesale?
38. Can a sceptic trace every number in the board paper back to the data behind it?

---

Each question maps to one or more queries in `02_analysis.sql`, to a cell in `03_analysis.ipynb`, and to a visual in `05_pack.pbix`.
