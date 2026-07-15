from flask import Flask, render_template, request, redirect
from pymongo import MongoClient
app = Flask(__name__)
# MongoDB Connection
client = MongoClient("mongodb://localhost:27017/")
db = client["note_app_db"]
notes_collection = db["notes"]
# HOME PAGE (Show all notes)
@app.route('/')
def index():
    notes = notes_collection.find()
    return render_template("index.html", notes=notes)
# ADD NOTE
@app.route('/add', methods=["POST"])
def add_note():
    title = request.form["title"]
    content = request.form["content"]
    notes_collection.insert_one({
        "title": title,
        "content": content
    })
    return redirect('/')
# DELETE NOTE
@app.route('/delete/<title>')
def delete_note(title):
    notes_collection.delete_one({"title": title})
    return redirect('/')
# UPDATE NOTE
@app.route('/update/<title>', methods=["POST"])
def update_note(title):
    new_content = request.form["content"]

    notes_collection.update_one(
        {"title": title},
        {"$set": {"content": new_content}}
    )
    return redirect('/')
if __name__ == "__main__":
    app.run(debug=True)