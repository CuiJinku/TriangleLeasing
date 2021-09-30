# Triangle Leasing System

## 1. Preconfigured accounts
admin: 
       
       admin_id: Admin 
       name: John
       password: Csc@517#2021
       email: admin@gmail.com
       phone number: (333) 999 - 2222

## 2. Heroku Online App

You can click the link: [Triangle Leasing System](https://trileas.herokuapp.com/) to try the online `Ruby on Rails` online app.

The system provide some accounts for leasing agent and applicants, you can play the system with these accounts.

| Role      | Email                  | Password      |
|-----------|------------------------|---------------|
| Admin     | admin@gmail.com        | Csc@517#2021  |
| Applicant | rachel@gmail.com       | Rachel@2021   |
| Applicant | monica@gmail.com       | Monica@2021   |
| Applicant | joey@hotmail.com       | Joey@2021     |
| Applicant | ross@outlook.com       | Ross@2021     |
| Applicant | chandler@gmail.com     | Chandler@2021 |
| Applicant | phoebe@gmail.com       | Phoebe@2021   |
| Agent     | megan@oval.com         | Oval@2021     |
| Agent     | michael@crownepolo.com | Michael@2021  |
| Agent     | daniel@crownepark.com  | Daniel@2021   |
| Agent     | peter@crowneoaks.com   | Peter@2021    |
| Agent     | iris@alarisvillage.com | Iris@2021     |
| Agent     | lucy@centennial.com    | Lucy@2021     |

## 3. Screenshots of some use cases

The screenshots has been uploaded on to the GitHub repo.
If you cannot view pictures, please access the GitHub link:

> [Triangle Github Repo](https://github.ncsu.edu/jcui23/TriangleLeasing.com/tree/kyao) 

to skim the system.


This is admin page. If a user login as an administer, he/her will have functions as below.
![admin page](admin-page.png)

Administer can edit profile.
![editing administer](editing-administer.png)

Administer can view all applicants and create new applicant.
![view applicants](ad-applicants.png)

Administer can also view applications, leasing agents, properties and waitlists.
![view applications](ad-view-applications.png)
![view leasingagents](ad-view-leasingagents.png)
![view properties](ad-view-properties.png)
![view waitlists](ad-view-waitlists.png)

Leasing agent can view properties, applications and waitlists.
![la view properties](la-view-properties.png)
![la view applications](la-view-applications.png)
![la view waitlists](la-view-waitlists.png)

Leasing agent can also check in/out a tenant to/from a property.
![check in](la-check-in.png)
![check out](la-check-out.png)

Applicant can view properties, applications and waitlists. An applicant can only view his/her own applications and withdraw.
![ap view properties](ap-view-properties.png)
![ap view applications](ap-view-applications.png)
![ap view waitlists](ap-view-waitlists.png)

## Edge case scenarios

We do not grant the leasing agent the permission to remove a property that has been occupied by some tenants.