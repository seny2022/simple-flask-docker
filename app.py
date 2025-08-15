from flask import Flask, jsonify

app = Flask(__name__)

@app.route("/")
def home():
    return jsonify(message="Hello from Docker!")

if __name__ == "__main__":
    # Debug server for local runs (not used in Docker image)
    app.run(host="0.0.0.0", port=5000, debug=True)