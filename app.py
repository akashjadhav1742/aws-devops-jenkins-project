from flask import Flask, jsonify
import datetime

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({
        "status": "success",
        "message": "Welcome to AWS DevOps Internship Project!",
        "timestamp": datetime.datetime.now().isoformat()
    })

if __name__ == '__main__':
    # App la 0.0.0.0 var run karne garjeche ahe jyamule docker baherun access karta yeil
    app.run(host='0.0.0.0', port=5000)