## Task 1

I used a temp table named FinanceMeeting
In 1.1 => I loaded the late invoices An invoice is late when DueAtUtc is in the past and PaidAmount is less than TotalAmount
Then I filled the student name in two small steps invoice to student profile then student profile to user I did not use JOIN

In 1.2 => Priority uses a CASE It is Urgent if the invoice is more than 2 months late or the remaining amount is more than 10,000
It is Medium if it is more than 1 month late Otherwise it is Low

In 1.3 => I put Urgent first then Medium then Low I used a CASE in ORDER BY because alphabetical order would put Low first
Inside each group the biggest remaining amount comes first

## Task 2

In 2.1 and 2.2 => I inserted the department DSAI and the course DSAI-101 The course has 3 credits and pass mark 60 Price is required so I set it to 0

In 2.3 => I added the Summer 2027 term I copied the style of the old terms so TermCode is SUMMER I chose Status = 1 because the other future term Fall 2027 has 1

In 2.4 => I added an announcement for everyone so SectionId is NULL I chose Status = 2 because all the rows with status 2 have a publish date The rows with status 1 have no publish date so they look like drafts

## Task 3

In 3.1 => I used a SEQUENCE named finance.InvoiceNumberSeq It does not depend on any table so every application can get the next number The format is
[LAB-INV-year-6 digits]

In 3.2 => I added a new invoice of 4,500 EGP It is due in 30 days and nothing is paid I used Status = 1 because the old unpaid invoices use it Its number ended with 000004 because numbers 1 to 3 were already used by my tests

In 3.3 => a number taken inside a transaction is not given back after ROLLBACK FILL write the two numbers you saw The first is the number taken
inside the transaction The second is the next number after the rollback and it should be one higher
A sequence works outside the transaction on purpose so applications do not wait for each other The price is that gaps can appear

## Task 4

By most recent term I mean Fall 2026 (TermId = 5) It is the latest term that has already started and has sections It has 1,274 sections

## Task 5

In 5.1 => I used ORDER BY CreditHours DESC Title For readable column names I used AS [Course Code] and so on

In 5.2 => ORDER BY NEWID() gives a different random order each time and TOP 5 takes 5 rows

In 5.3 => the signs = <> and LEN() ignore spaces at the end of a text So the obvious way misses them LIKE N' %' OR LIKE N'% ' sees both sides The result on my data is empty

In 5.4 => the database is case-insensitive so Email <> LOWER(Email) finds nothing I compare with COLLATE Latin1_General_BIN2 which compares the real characters
The result on my data is empty

In 5.5 => an email is invalid if it has no @ or starts with @ or has no dot after the @ To check the dot I cut the text after the @ and look for a dot there

In 5.6 => I used DISTINCT on the text after @ in alphabetical order

In 5.7 => ORDER BY CASE WHEN LastLoginAtUtc IS NULL THEN 1 ELSE 0 END LastLoginAtUtc DESC puts the users who never logged in at the end

In 5.11 => an Egyptian mobile number is 01 then one of 0, 1, 2 or 5, then 8 digits 010 is Vodafone 011 is Etisalat 012 is Orange and 015 is WE
I matched it with a LIKE pattern

In 5.12 => I took the first 3 characters then REPLICATE('\*', length - 5) then the last 2 characters

In 5.13 => I need the text after the last dash REVERSE and CHARINDEX find the last dash RIGHT cuts the text and TRY_CAST makes it a number Invoice numbers like [INV-F26-NB1043083] have letters in the last part so they give NULL because it is not a number

In 5.14 => I used a CASE NULL becomes Not set Under 60 gives 45 min Exact hours give 2 h Anything else gives 1 h 25 min using / 60 for hours and % 60 for minutes

In 5.15 => % is a wildcard in LIKE I put it inside brackets like [%] so it means the real character with a digit before it LIKE N'%[0-9][%]%'

In 5.16 => TOP (5) WITH TIES also returns the invoices that have the same amount as the fifth one It needs ORDER BY

In 5.20 => page 3 with 20 rows per page is OFFSET 40 ROWS FETCH NEXT 20 ROWS ONLY I used Id DESC as a tie-breaker so the order stays stable

## Task 6

The biggest cost is the Clustered Index Scan on Invoices 78% of the work There is no index on DueAtUtc or PaidAmount
so SQL Server has to read the whole table and check every row It guessed 204,855 rows but the real number was 399,521 So its guess was about half of the truth

After that SQL Server calculates Remaining (TotalAmount - PaidAmount) and sorts by it This sort is 21% of the work We only need the top 15 so it keeps only the best rows Because the work runs on several threads at the same time each thread keeps its own top rows so the real number (111) was bigger than the guess (15)

Then for each of those few invoices SQL Server finds the student in StudentProfiles by the primary key Id This is a Clustered Index Seek and it is very cheap (1%)
It uses Nested Loops for this because only a few rows are left Reading the whole StudentProfiles table would be a waste

Finally the rows from all threads are collected into one stream (Parallelism) the first 15 rows are taken (Top) and the Urgency text is calculated

SQL Server also shows a green warning for a missing index It suggests an index on DueAtUtc which would let it skip reading the whole table SQL Server says this would improve the query by about 62.9%

The properties worth knowing are these Estimated vs Actual Rows is what SQL Server guessed against what really came out Cost % is how much of the total work an operator takes Number of Executions is how many times the operator ran Predicate is the filter applied to each row Actual Elapsed Time is how long the operator took

Where my guess was wrong I thought the Sort would be the most expensive part because the query orders by Remaining But the biggest cost was the Clustered Index Scan on Invoices (78%) because there is no index on DueAtUtc I also thought SQL Server knew how many rows it would read but its guess was about half of the real number
(204,855 vs 399,521)

## Task 10 => Numbers or GUIDs for ids?

use BIGINT or INT IDENTITY as the main key Add a GUID only when ids must be created outside the database or shown to the public
On size numbers take 4 or 8 bytes GUIDs take 16 bytes so every index gets bigger
On inserts numbers always increase so they go to the end of the index Random NEWID() causes page splits and fragmentation
On creating ids only the database creates numbers With GUIDs the app a mobile device or other services can create them before saving
On merging systems numbers can collide GUIDs are globally unique
On security numbers are guessable like /invoice/1001 GUIDs are hard to guess but you still need permission checks
On readability numbers are easy to read and GUIDs are hard
My recommendation has three points
First => the default is BIGINT IDENTITY as the clustered key
Second => if a GUID must be the key use sequential GUIDs instead of random ones You can use NEWSEQUENTIALID() or the sequential GUID that EF Core makes
Third => if many applications need ordered numbers use a SEQUENCE like in Task 3
