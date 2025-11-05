The goal of this challenge is to test your ability at implementing a full-stack feature. We’re looking to see how you break down the problem and how you organise your code.

### Important aspects of your submission:
- A well-structured code implementation
- Readable and understandable code
- Effective use of core Rails libraries
- A full test suite for the feature
- How you structure your git commits

## Task
- Create a simple app (one page) for uploading user data.

## The app must implement the following functionality:

- There is only one entity, a user, which has the following two attributes: [DONE]
  - name: this is a required attribute
  - password this is required and must be **strong**

- A password is considered **strong** if all of the following conditions are met: [DONE]
  - It has at least 10 characters and at most 16 characters.
  - It contains at least one lowercase character, one uppercase character and one digit.
  - It cannot contain three repeating characters in a row (e.g. "...zzz..." is not strong, but "...zz...z..." is strong, assuming other conditions are met).

  For example, the following passwords are "strong":
  - Aqpfk1swods
  - QPFJWz1343439
  - PFSHH78KSMa

  And the following passwords are not "strong":
  - Abc123 (this is too short)
  - abcdefghijklmnop (this does not contain an uppercase character or a digit)
  - AAAfk1swods (this contains three repeating characters, namely AAA)

When I visit the homepage of the website,[DONE]
  1. I can upload a CSV file of names and passwords (this is all that I can do when I visit the homepage).
  2. After uploading the CSV file, I see the results of the uploaded CSV.
  3. For each row in the CSV file: the system will attempt to create a User in the database and display the result of each row on the website:
  4. If a row leads to a valid User, then the User is saved and the result for this row is a success.
  5. If a row leads to an invalid User, the User should not be saved and an error should be shown in the results on the website.

Sample CSV (users.csv).
```csv
name,password
Muhammad,QPFJWz1343439
Maria Turing,AAAfk1swods
Isabella,Abc123
Axel,000aaaBBBccccDDD
```

# My Submission

## Live Demo
**[View Live Application](https://nearcut.charlesongao.com/)**

## Implementation Overview

This Rails application implements a CSV user import system with the following features:

- **Single-page interface** for CSV file upload
- **Real-time validation** and results display using Turbo Streams
- **Comprehensive password strength validation**
- **Per-row error reporting** for invalid entries
