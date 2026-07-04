Online Voting Authentication System

Project Overview
----------------
This project is a simple Aadhaar-Based Secure Voting System developed using
Python (Flask), Oracle Database, HTML, CSS, and JavaScript.

The main objective of this project is to verify a voter's Aadhaar number before
allowing them to vote. It also prevents duplicate voting by checking whether
the voter has already cast a vote and updating the database accordingly.

This project is created for educational purposes to demonstrate the integration
of a web application with an Oracle database.

------------------------------------------------------------

Technologies Used

- Python
- Flask
- Oracle Database
- HTML
- CSS
- JavaScript

------------------------------------------------------------

Project Files

app.py
    Handles the backend logic and database connectivity.

templates/index.html
    Contains the user interface for Aadhaar verification.

static/css/style.css
    Styles the web page.

static/js/script.js
    Handles the frontend validation and communication with the backend.

VoterSchema.sql
    Creates the required database table and inserts sample voter records.

requirements.txt
    Lists the required Python packages.

------------------------------------------------------------

How to Run the Project

1. Install Python (if not already installed).

2. Install the required packages using:

   pip install -r requirements.txt

3. Open Oracle SQL*Plus or Oracle SQL Developer and log in using your
   Oracle username and password.

4. Run the VoterSchema.sql file.

   If you are using SQL*Plus:

      a. Open Command Prompt.

      b. Start SQL*Plus by typing:

         sqlplus

      c. Log in using your Oracle username and password.

      d. Navigate to the folder where VoterSchema.sql is located.

      e. Run the following command:

         @VoterSchema.sql

      This will create the 'voters' table and insert the sample voter data.

   If you are using Oracle SQL Developer:

      a. Open Oracle SQL Developer.

      b. Connect to your Oracle database.

      c. Open the VoterSchema.sql file.

      d. Click the "Run Script" button (or press F5).

      The table and sample data will be created automatically.

5. Open app.py and update the following with your Oracle credentials:

   USERNAME = "your_oracle_username"
   PASSWORD = "your_oracle_password"

6. Start the Flask application by running:

   python app.py

7. Open your browser and visit:

   http://127.0.0.1:5000

------------------------------------------------------------

Sample Aadhaar Numbers

123456789001
123456789010
123456789020
123456789030

------------------------------------------------------------

How It Works

- The administrator enters a 12-digit Aadhaar number.
- The application checks whether the Aadhaar number exists in the database.
- If the voter has not voted yet, the vote status is updated successfully.
- If the voter has already voted, the system prevents duplicate voting.
- If the Aadhaar number is not found, an appropriate message is displayed.

------------------------------------------------------------

Future Improvements

- OTP-based Aadhaar verification
- Biometric authentication
- Candidate selection page
- Admin dashboard
- Secure vote encryption
- Election result dashboard

------------------------------------------------------------

Disclaimer

The Aadhaar numbers and voter details used in this project are completely
fictional and are included only for testing and demonstration purposes.
This project is not connected to the official Aadhaar database or the
Election Commission of India.

------------------------------------------------------------

Author

Pavithra Galla