from flask import Flask, render_template, request
from datetime import datetime

app = Flask(__name__)





@app.route("/", methods=["POST"])
def index():
	zasifrovani=request.form.get("zasifrovani")
    desifrovani=request.form.get("desifrovani")
    if zasifrovani:



@app.route("/tajemstvi", methods=["POST"])
def tajemstvi():
    tajemstvi=request.form.get("tajemstvi")



if __name__=="__main__":
	app.run(debug=True)
