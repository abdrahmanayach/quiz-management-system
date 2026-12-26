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
- **UI libraries:** Bootstrap 5.2.3, Bootstrap Icons

## Project Structure

    database/setup.sql
    quiz-management-system.sln
    quiz-management-system/
        App_Start/
        Content/
        Controls/
        Data/
        Models/
        Pages/
            Account/
            Admin/
            Student/
            AuthenticatedPage.cs
        Properties/
        Scripts/
        Services/
        Default.aspx
        Global.asax
        Web.config
        quiz-management-system.csproj

Keep each Web Form with its code-behind and designer. Use the matching role base class for protected pages. Shared navigation, pagination, sign-out and confirmation controls live in Controls. The repositories in Data handle login, student creation, quiz creation, loading and submissions. GridViews retain their declarative SqlDataSource bindings for paging, sorting and editing. Quiz drafts live in Models and scoring in Services.

Open the solution in Visual Studio with ASP.NET web development and the .NET Framework 4.7.2 targeting pack. Restore NuGet packages, run the database script against LocalDB and provision an administrator before starting IIS Express. The entry page opens /Pages/Account/Login. Legacy /Src/ routes remain available. The score page uses the latest submission in the current session.

## Accounts and verification

For a fresh database, run database/setup.sql, then run .\database\CreateAdmin.ps1 -Username admin in PowerShell from the solution folder. The command prompts for the password.

For an existing database, back it up securely before launching this version. Stop older instances. On the first sign-in attempt, the application hashes every legacy account password and renames the column to password_hash in one transaction. The connection needs permission to rename the column. This holds a users table lock during conversion and can take time for larger account lists. Empty password fields during account editing preserve the current hash. Avoid restoring old application binaries against the migrated schema.

Run .\tests\Verify.ps1 from PowerShell with Visual Studio and LocalDB installed. The tests use a separate randomly named database and drop it after the run. Use .\tests\Verify.ps1 -Offline for password tests alone.

## Styling

Each quiz page loads Content/bootstrap.min.css followed by Content/Quiz.css. Edit the custom properties at the top of Quiz.css to change colors and corner radii. The same stylesheet loads the local Bootstrap Icons font. Client scripts use vanilla JavaScript.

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
<add name="QuizDatabase"
     connectionString="Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=QuizManagementSystem;Integrated Security=True"
     providerName="System.Data.SqlClient" />
```

The setup script is located at `database/setup.sql`. It does not create a default account.

## Application Pages

| Page | Access | Purpose |
|---|---|---|
| `Pages/Account/Login.aspx` | Everyone | Sign in |
| `Pages/Admin/Dashboard.aspx` | Administrator | Main administration menu |
| `Pages/Admin/AddStudent.aspx` | Administrator | Add and manage users |
| `Pages/Admin/CreateQuiz.aspx` | Administrator | Create a quiz and questions |
| `Pages/Admin/AllQuizzes.aspx` | Administrator | Browse quizzes |
| `Pages/Admin/QuizQuestions.aspx` | Administrator | Browse and manage questions |
| `Pages/Admin/Results.aspx` | Administrator | View submitted scores |
| `Pages/Student/Home.aspx` | Student | View available quizzes |
| `Pages/Student/StartQuiz.aspx` | Student | Take a quiz |
| `Pages/Student/Success.aspx` | Student | View the submitted score |

