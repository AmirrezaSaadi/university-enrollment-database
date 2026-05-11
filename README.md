# SchoolDB - University Database Project
A database designed for my university's database class.

## Description
A comprehensive university database system for managing students, teachers, courses, and enrollments. Built with MariaDB for academic purposes.

## Technologies
- **Database**: [MariaDB](https://mariadb.org/) / [MySQL](https://www.mysql.com/)
- **GUI Tool**: [DBeaver](https://dbeaver.io/)

## Schema Structure
- **Departments**: Academic departments
- **Students**: Student information
- **Teachers**: Faculty members
- **Courses**: Available courses
- **Classes**: Course instances per semester
- **Enrollments**: Student registrations and grades

## Entity Relationship Diagram
![ER Diagram](docs/ER_diagram.png)

---

## Setup Instructions

### Prerequisites
- MariaDB (10.x or higher) or MySQL
- DBeaver (recommended) or any SQL client

### Installation
1. Clone the repository

   ```bash
    git clone https://github.com/AmirrezaSaadi/university-enrollment-database.git
   ```
3. Run the schema:

   ```bash
   mysql -u root -p < database/01_schema.sql
   ```
4. Load the data:

   ```bash
   mysql -u root -p < database/02_data.sql
   ```

### Reset Database
To completely reset the database (drop and recreate with fresh data), run:

```bash
mysql -u root -p < scripts/reset_database.sql
```
Or execute the [`scripts/reset_database.sql`](scripts/reset_database.sql) file in your SQL client.

### Sample Queries
See [`database/03_queries.sql`](database/03_queries.sql) for example queries.
