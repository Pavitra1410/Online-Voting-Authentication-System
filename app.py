from flask import Flask, request, jsonify, render_template
from flask_cors import CORS
import oracledb

app = Flask(__name__)
CORS(app)

# Replace these with your Oracle Database credentials
USERNAME = "your_oracle_username"
PASSWORD = "your_oracle_password"

DSN = oracledb.makedsn("localhost", 1521, service_name="XE")

def get_connection():
    return oracledb.connect(
        user=USERNAME,
        password=PASSWORD,
        dsn=DSN
    )

@app.route('/')
def home():
    return render_template("index.html")


@app.route('/verify', methods=['POST'])
def verify():

    data = request.get_json()

    aadhaar = data.get("aadhaar")

    if not aadhaar:
        return jsonify({"message":"Invalid Aadhaar"}),400

    conn = get_connection()

    cursor = conn.cursor()

    cursor.execute(
        "SELECT has_voted FROM voters WHERE aadhaar_no=:1",
        [aadhaar]
    )

    row = cursor.fetchone()

    if row is None:
        cursor.close()
        conn.close()
        return jsonify({"message":"Aadhaar not found"})

    if row[0] == 'Y':
        cursor.close()
        conn.close()
        return jsonify({"message":"You have already voted."})

    cursor.execute(
        "UPDATE voters SET has_voted='Y' WHERE aadhaar_no=:1",
        [aadhaar]
    )

    conn.commit()

    cursor.close()
    conn.close()

    return jsonify({"message":"Vote cast successfully!"})


if __name__ == "__main__":
    app.run(debug=True)