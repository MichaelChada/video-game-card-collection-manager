Video Game Card Collection Manager 

Author: Michael Chada 

Description: 
The Video Game Card Collection Manager is a database application that stores a user's 
collection of video game cards, along with other information such as favorite games, card quantities, 
and card rarities.

Setup: 
Open the project folder in VS Code (or another applicable application).
Make sure all project files are in the folder: DDL.sql, DML.sql, PLSQL.sql, test_app.py, database_app.py, and CLI_OUT.txt
Make sure MySQL Server is installed and running
Open the MySQL command-line client and create and select the project database:
CREATE DATABASE cs340_chadam;
USE CS340_chadam;
source DDL.sql using the correct file path to create and populate the database.
Source PLSQL.sql using the correct file path to create the stored procedures
(source DML.sql if you need to run the SELECT queries separately.)
Open test_app.py and replace the credentials with your own.
In VS Code, open a new terminal.
Create and activate a Python virtual environment:
- 1: ...\Project> py -m venv venv
- 2: ...\Project> .\venv\Scripts\Activate.ps1
Install the MySQL connector:
- 3: (.venv) ...\Project> python -m pip install mysql-connector-python
Run the test application:
- 4: (.venv) ...\Project> python test_app.py

The application should print all records from the Users, Games, Cards, Collections, and CardCollections 
tables. It should also demonstrate successful INSERT, UPDATE, and DELETE operations on the 
CardCollections table.
The application then calls the RESET procedure to recreate the database tables and restore the 
original sample data. The tables are displayed again after the reset.
The expected terminal output can be found in CLI_OUT.txt.

Acknowledgements: 
All work is originally created by Michael Chada with the exception
of referencing material from OSU CS340 explorations and the pythonCRUD activity.