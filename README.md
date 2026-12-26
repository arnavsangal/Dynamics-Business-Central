# Dynamics 365 Business Central: AL practice projects

Sixteen small Business Central extensions that I wrote while learning AL. They cover tables and pages, events, reports, Excel import, the job queue and web APIs.

These are **personal practice projects**, not production software or client work. Each folder is a separate extension with its own `app.json`. Most have no automated tests, and several are unfinished. The known gaps are listed for each project.

**Built with:** AL (runtime 17.0), Business Central 28 on-premises, Visual Studio Code.

## Overview

| # | Project | What it does | Status |
|---|---|---|---|
| 1 | [ALDemo](#1-aldemo) | Employee and department records with CSV import | Working demo |
| 2 | [CustomerFollowUp](#2-customerfollowup) | Customer follow-up tracking and order layouts | Unfinished |
| 3 | [TaskCustomerFieldFlow](#3-taskcustomerfieldflow) | Carries a customer field through sales posting | Working demo |
| 4 | [TaskEmailOnPost](#4-taskemailonpost) | Emails the customer after an order is posted | Unfinished |
| 5 | [TaskExcelTempSO](#5-taskexceltempso) | Creates sales orders from Excel | Working demo |
| 6 | [TaskFlowFieldFixedAsset](#6-taskflowfieldfixedasset) | Shows book value on the fixed asset list | Working demo |
| 7 | [TaskWordReport](#7-taskwordreport) | Customer statement with a Word layout | Working demo |
| 8 | [TaskReportTrigger](#8-taskreporttrigger) | Report triggers and report extensions | Learning exercise |
| 9 | [JobQueue](#9-jobqueue) | Logs the customer count from the job queue | Working demo |
| 10 | [CustomApiPO](#10-customapipo) | Custom API page for incoming customers | Unfinished |
| 11 | [EmployeeAdvanceManagementSystem](#11-employeeadvancemanagementsystem) | Travel advances with a limit per employee | Unfinished |
| 12 | [CustomerCreditManagement&SalesControl](#12-customercreditmanagementsalescontrol) | Credit limit check with approval on sales orders | Unfinished |
| 13 | [Customer Credit Check Job Queue](#13-customer-credit-check-job-queue) | Flags customers who reached their credit limit | Unfinished |
| 14 | [ExternalApiConsuption](#14-externalapiconsuption) | Reads users and weather from web APIs | Unfinished |
| 15 | [Gen Excel Importer](#15-gen-excel-importer) | Creates general journal lines from Excel | Unfinished |
| 16 | [OAuth API Call](#16-oauth-api-call) | Gets and caches an OAuth 2.0 token | Unfinished, does not compile |

"Working demo" means the main flow is written end to end. It does not mean the project is fully tested or ready for production.

## Setup

You need:

- Business Central 28 on-premises. The projects use the Australian (AU) version, and projects 2 and 7 use its ABN field.
- Visual Studio Code with Microsoft's **AL Language** extension.

To run a project:

1. Clone this repository.
2. In Visual Studio Code, open **one project folder**, not the repository root.
3. Check `.vscode/launch.json`. It expects `http://localhost:8080/BC280`, server instance `BC280` and Windows authentication.
4. Run **AL: Download Symbols** from the Command Palette.
5. Press **F5** to publish the extension and open Business Central.

Use a sandbox or demo database. Some object names and ID ranges overlap between projects, and projects 3 and 6 share an app ID, so install one at a time.

"Search for" in the sections below means the search in Business Central (Alt+Q).

## Projects

### 1. ALDemo

[Open folder](1.%20ALDemo)

A small employee register: departments, employees, status changes and a printed list. This was my introduction to the main AL object types.

- **Concepts:** tables with validation, enums, list and card pages, table and page extensions, a codeunit for shared logic, XMLport, RDLC report
- **Try it:** search for *Employees List*. Use **Import Employee CSV** to load name, email and salary, or run *Employee List Report*.
- **Known gaps:** the HR actions assume that department number 2 is HR.

### 2. CustomerFollowUp

[Open folder](2.%20CustomerFollowUp)

Adds follow-up status, priority, dates and notes to customers. It also contains my first custom purchase order and sales order layouts.

- **Concepts:** table and page extensions, enums, date validation, RDLC reports, logic to fill a printed page with blank lines
- **Try it:** open a customer card and use the **Follow-Up Information** group. For the layouts, search for *Purchase Order Report* or *Sales Order Report*.
- **Known gaps:** **Show Over Due Follow Up** has its empty check reversed, so it shows an error when overdue customers exist.

### 3. TaskCustomerFieldFlow

[Open folder](3.%20TaskCustomerFieldFlow)

Adds a **Reference No.** to the customer and carries it through the sales order, the posted documents and the customer ledger entry.

- **Concepts:** event subscribers, using the same field number across tables so that posting copies the value, general journal line to ledger entry flow
- **Try it:** enter a **Reference No.** on a customer card, create and post a sales order, then open the posted invoice and the customer ledger entries.
- **Known gaps:** no automated tests.

### 4. TaskEmailOnPost

[Open folder](4.%20TaskEmailOnPost)

Sends the customer a short email after the **Post** action on the Sales Order page.

- **Concepts:** extending a standard page action, Email Item, email scenarios
- **Try it:** set up a default email account, then post an order for a customer with an email address.
- **Known gaps:** it does not check that posting succeeded, and it covers only the Sales Order page. An event raised after posting would be the better place.

### 5. TaskExcelTempSO

[Open folder](5.%20TaskExcelTempSO)

Imports order lines from Excel into a staging table, validates them, and creates one sales order per customer.

- **Concepts:** Excel Buffer, staging table with a status, validation against master data, creating sales headers and lines in code
- **Try it:** search for *Sales Staging Page* and run **Import From Excel**, **Validate** and **Copy To Sales Order** in that order. The data starts in row 2:

  | Column | B | C | D | E | F | G | H | I |
  |---|---|---|---|---|---|---|---|---|
  | Value | Customer No. | Posting date | Location | Line type | No. | Quantity | Unit price | Line location |

- **Known gaps:** the posting date is imported but not copied to the order, and allocation account lines are not created correctly.

### 6. TaskFlowFieldFixedAsset

[Open folder](6.%20TaskFlowFieldFixedAsset)

Shows the book value and depreciation starting date directly on the Fixed Asset List.

- **Concepts:** page extension, page variables, reading a FlowField with `CalcFields`
- **Try it:** open the *Fixed Assets* list.
- **Known gaps:** the depreciation book code `COMPANY` is hard-coded.

### 7. TaskWordReport

[Open folder](7.%20TaskWordReport)

A customer statement with my own Word layout.

- **Concepts:** Word report layouts, adding report columns and labels
- **Try it:** search for *Practice Customer Statement*.
- **Origin:** the report code is Microsoft's **Standard Statement** report from the Base Application, copied and adapted. My changes are the added columns, the labels and the Word layout.

### 8. TaskReportTrigger

[Open folder](8.%20TaskReportTrigger)

Two exercises: a report that shows a message in each trigger to make their order visible, and extensions of Microsoft's purchase order, purchase invoice and customer statement reports.

- **Concepts:** report and data item triggers, report extensions, RDLC and Word layouts
- **Try it:** search for *Learn Trigger*, or select the custom layouts under *Report Layouts*.
- **Known gaps:** the trigger example filters on hard-coded customer numbers.

### 9. JobQueue

[Open folder](9.%20JobQueue)

A codeunit made to run in the background. Each run logs the time and the number of customers.

- **Concepts:** codeunit with an `OnRun` trigger, job queue, logging table
- **Try it:** create a job queue entry for codeunit `51001`, then search for *Job Queue Demo Page* to see the log.
- **Known gaps:** the job queue entry has to be created by hand.

### 10. CustomApiPO

[Open folder](10.%20CustomApiPO)

An API page that lets another system send customer names into a staging table.

- **Concepts:** API page, API publisher, group and version, `SystemId` as the key, staging table
- **Try it:** send a `POST` request to `<API base URL>/api/arnavsangal/demo/v2.0/companies(<company ID>)/customerCreation`, then search for *Customer Staging Page*.
- **Known gaps:** nothing turns the staged records into customers yet.

### 11. EmployeeAdvanceManagementSystem

[Open folder](11.%20EmployeeAdvanceManagementSystem)

Records travel advances and approves them only while the employee stays within a travel limit. Employees who reach the limit are blocked.

- **Concepts:** related tables, FlowField total of approved advances, approval logic in a codeunit, RDLC report
- **Try it:** search for *Employee List Page* to add an employee with a limit, then *Travel Advance List Page* to add and approve an advance.
- **Known gaps:** there is no action to reject or close an advance.

### 12. CustomerCreditManagement&SalesControl

[Open folder](12.%20CustomerCreditManagement%26SalesControl)

Checks the customer's credit limit when a sales order is posted. If the order is over the limit, posting stops and an approval request is created.

- **Concepts:** event subscriber, approval entries with a status, table and page extensions, test codeunits
- **Try it:** set a credit limit on a customer, post an order above it, then search for *Credit Appr. Manag. List Page*.
- **Known gaps:**
  - A credit limit of 0 is treated as no credit, but in Business Central it means no limit.
  - The check runs only from the Sales Order page and uses the Sell-to customer, not the Bill-to customer.
  - VAT and foreign currency are not included in the comparison.
  - Each new attempt creates another request, and the approver is not recorded.
  - The tests do not cover an order over the limit.

### 13. Customer Credit Check Job Queue

[Open folder](13.%20Customer%20Credit%20Check%20Job%20Queue)

A background job that marks customers whose balance has reached their credit limit. The mark is shown on the customer card.

- **Concepts:** job queue codeunit, table and page extensions, updating records in a loop
- **Try it:** create a job queue entry for codeunit `50141`, then check **Credit Threshold** on a customer card.
- **Known gaps:** a credit limit of 0 is treated as no credit, and every customer is updated on each run, even when nothing changed.

### 14. ExternalApiConsuption

[Open folder](14.%20ExternalApiConsuption)

Calls two public web APIs and stores the results: sample users from JSONPlaceholder and weather data from HG Brasil.

- **Concepts:** `HttpClient`, reading JSON arrays and nested objects, mapping JSON to a table
- **Try it:** search for *API Users* and choose **Import External User**.
- **Known gaps:** the weather call needs your own API key, which is a placeholder in the code. Importing the same users twice is not handled.

### 15. Gen Excel Importer

[Open folder](15.%20Gen%20Excel%20Importer)

Imports general journal lines from Excel, validates each row, and creates journal lines from the valid ones. Rows with errors stay in the staging table with a message.

- **Concepts:** Excel Buffer, staging table, row-level error messages, creating general journal lines, dimensions
- **Try it:** open a general journal and choose **Import, Validate & Create Journal**, or run the steps one by one from *Gen Journal Import Staging*. The data starts in row 2:

  | Column | A | B | C | D | E | F |
  |---|---|---|---|---|---|---|
  | Value | Date | Description | Reference | Amount | Use tax | Tax type |

  | Column | G | H | I | J | K | L |
  |---|---|---|---|---|---|---|
  | Value | Tax account | Tax amount | Project | Account | Is debit (Y/N) | Document type |

- **Known gaps:** lines always go to template `GENERAL`, batch `DEFAULT`. The tax account and tax amount are imported but not used.

### 16. OAuth API Call

[Open folder](16.%20OAuth%20API%20Call)

Requests an OAuth 2.0 access token with the client credentials flow, stores it, and reuses it until shortly before it expires.

- **Concepts:** `HttpClient` POST request, OAuth 2.0 client credentials, token caching and expiry, setup table
- **Try it:** correct the ID range first (see below). Then search for *Api Setup Page*, enter your own details and run the action.
- **Known gaps:**
  - It does not compile, because its object IDs (50160 to 50162) are outside the range in `app.json`.
  - No API call uses the token yet. The log and user tables are prepared but empty.
  - The client secret and token are stored as plain text. Isolated storage would be the right place.

## Secrets

Projects 14 and 16 need your own API details. Never commit real keys or secrets.
