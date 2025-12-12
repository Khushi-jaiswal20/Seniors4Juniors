from flask import Flask, render_template, request, redirect, url_for, session

app = Flask(__name__)
app.secret_key = "your_secret_key_here"

# -------------------------
#          ROUTES
# -------------------------

@app.route('/')
def home():
    return render_template('index.html')

@app.route('/ask')
def ask():
    return render_template('ask_question.html')

@app.route('/answer')
def answer():
    return render_template('answer.html')

@app.route('/community')
def community():
    return render_template('community.html')

@app.route('/job_trends')
def job_trends():
    return render_template('job_trends.html')

@app.route('/post_experience')
def post_experience():
    return render_template('post_experience.html')

@app.route('/profile')
def profile():
    return render_template('profile.html')

@app.route('/login')
def login():
    return render_template('login.html')

@app.route('/signup')
def signup():
    return render_template('signup.html')

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('home'))

# -------------------------
# RUN
# -------------------------

if __name__ == "__main__":
    app.run(debug=True)
