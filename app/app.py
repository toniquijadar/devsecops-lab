from flask import Flask, request
import os

app = Flask(__name__)

@app.route('/')
def home():
    return "<h1>DevSecOps Lab App Running</h1>"

@app.route('/search')
def search():
    query = request.args.get('q', '')
    return f"Resultados para: {query}"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
