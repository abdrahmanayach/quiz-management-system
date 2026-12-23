# Quiz Management System

A web-based quiz management application for administrators and students. Administrators can create quizzes and student accounts, while students can select a quiz, answer timed multiple-choice questions, and view their score.

## Features

### Authentication and Roles
- Username and password login
- Separate administrator and student sessions
- Role-based page access
- Logout support

### Administrator
- Add and manage student accounts
- Create quizzes with:
  - A title
  - A description
  - A time limit in minutes
  - Up to 10 questions
  - Three options per question
  - One marked correct answer per question
- View all submitted quiz results, including quiz title, student name, and score
- View and manage quizzes and questions

### Student
- View the available quizzes
- Start a quiz from the quiz list
- Answer multiple-choice questions
- Use an on-screen countdown timer
- Automatically submit when the timer reaches zero
- Save the result and view the final score

## Technology Stack

- **Framework:** ASP.NET Web Forms, .NET Framework 4.7.2
- **Language:** C#
- **Database:** Microsoft SQL Server LocalDB
- **Data access:** `System.Data.SqlClient`
- **Frontend:** HTML, CSS, JavaScript
- **UI libraries:** Bootstrap 5.2.3, jQuery 3.4.1

## Project Structure

```text
quiz-management-system/
|-- database/
|   `-- setup.sql                 # Database and table creation script
|-- quiz-management-system/
|   |-- App_Start/                # Application routes and asset bundles
|   |-- Content/                  # CSS and Bootstrap styles
|   |-- Scripts/                  # JavaScript and Bootstrap scripts
|   |-- Src/                      # Application Web Forms pages
|   |-- DBHelper.cs               # SQL Server connection helper
|   |-- Web.config                # Connection and framework configuration
|   `-- quiz-management-system.csproj
`-- quiz-management-system.sln
```

## Database Schema

The setup script creates the `QuizManagementSystem` database and five tables:

| Table | Purpose |
|---|---|
| `users` | Student and administrator accounts |
| `Quiz` | Quiz title, description, and time limit |
| `Questions` | Questions belonging to a quiz |
| `Options` | Answer options and their correct-answer status |
| `Result` | Quiz submissions and scores |

The application uses the following connection string from `Web.config`:

```xml
<add name="test"
     connectionString="Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=QuizManagementSystem;Integrated Security=True"
     providerName="System.Data.SqlClient" />
```

The setup script is located at `database/setup.sql`. It does not create a default account.

## Application Pages

| Page | Access | Purpose |
|---|---|---|
| `Login.aspx` | Everyone | Sign in |
| `Dashboard.aspx` | Administrator | Main administration menu |
| `AddStudent.aspx` | Administrator | Add and manage users |
| `CreateQuiz.aspx` | Administrator | Create a quiz and questions |
| `AllQuizzes.aspx` | Administrator | Browse quizzes |
| `QuizQuestions.aspx` | Administrator | Browse and manage questions |
| `Results.aspx` | Administrator | View submitted scores |
| `Home.aspx` | Student | View available quizzes |
| `StartQuiz.aspx` | Student | Take a quiz |
| `Success.aspx` | Student | View the submitted score |