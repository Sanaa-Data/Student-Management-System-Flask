import mysql.connector
from flask import Flask, render_template, request, redirect

app = Flask(__name__)

mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="flask_practice"
)

if mydb.is_connected():
    print("Successfully connected to MySQL!")
else:
    print("Failed to connect to MySQL!")

mycursor = mydb.cursor()

@app.route('/')
def home():
    return render_template('home.html')

@app.route('/admin')
def admin():
    sql = "SELECT * FROM students"
    mycursor.execute(sql)
    students = mycursor.fetchall()   # all rows

    return render_template('admin.html', students=students)
     #This line connects your Flask/Python code to your HTML template:
   


@app.route('/add_student',methods=['POST'])
def add():
    values=(request.form['student_name'],request.form['major'],request.form['gpa'])
    sql = "INSERT INTO students (Name,Major,GPA) VALUES (%s,%s,%s)"
    mycursor.execute(sql,values)
    mydb.commit() #saves the new student.
    return redirect('/')


@app.route('/admin/add_student',methods=['POST'])
def admin_add_student():
    values=(request.form['student_name'],request.form['major'],request.form['gpa'])
    sql = "INSERT INTO students (Name,Major,GPA) VALUES (%s,%s,%s)"
    mycursor.execute(sql,values)
    mydb.commit() #saves the new student.
    return redirect('/admin')


@app.route('/delete_student/<int:id>', methods=['POST'])
def delete_student(id):
    sql = "DELETE FROM students WHERE ID = %s"
    mycursor.execute(sql, (id,))
    mydb.commit()
    return redirect('/admin')

@app.route('/edit_student/<int:id>', methods=['POST'])
def edit_student(id):

    sql = "SELECT * FROM students WHERE ID=%s"
    mycursor.execute(sql, (id,))
    student = mycursor.fetchone()

    sql_all = "SELECT * FROM students"
    mycursor.execute(sql_all)
    students = mycursor.fetchall()

    return render_template(
        'admin.html',
        students=students,
        edit_student=student
    )


@app.route('/update_student/<int:id>', methods=['POST'])
def update_student(id):
    sql="UPDATE students SET Name=%s , Major=%s ,GPA=%s WHERE ID=%s"
    values=(request.form['student_name'],request.form['major'],request.form['gpa'],id)
    mycursor.execute(sql,values)
    mydb.commit()
    return redirect('/admin')




@app.route('/search_student',methods=['GET'])
def search_student():
    search = request.args.get('search')
    sql = "SELECT * FROM students WHERE Major LIKE %s OR Name LIKE %s"
    mycursor.execute(sql,('%'+ search +'%', '%' +search+'%'))
    students=mycursor.fetchall()
    return render_template('admin.html', students=students)








if __name__ == '__main__':
    app.run(debug=True)
