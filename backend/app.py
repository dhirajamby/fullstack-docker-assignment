
from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route("/", methods=["GET"])
def home():
    return jsonify({
        "message": "Flask backend is running successfully"
    })

@app.route("/submit", methods=["POST"])
def submit():

    data = request.get_json()

    if not data:
        return jsonify({
            "error": "Invalid request"
        }), 400

    name = data.get("name", "").strip()
    email = data.get("email", "").strip()
    message = data.get("message", "").strip()

    if not name or not email or not message:
        return jsonify({
            "error": "All fields are required"
        }), 400

    if "@" not in email:
        return jsonify({
            "error": "Invalid email address"
        }), 400

    return jsonify({
        "message": "Data submitted successfully",
        "received_data": {
            "name": name,
            "email": email,
            "message": message
        }
    }), 200


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
