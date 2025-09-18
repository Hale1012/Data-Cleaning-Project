from faker import Faker
import random
import csv
from datetime import date

fake = Faker()

print('This generates dummy data to be used in my data cleaning project.\n\nThe format is name, address, birthday, email, occupation,. ')

#Sample occupations
occupationList = [
    "Accountant", "Lawyer", "Software Engineer", "Financial Analyst", "Marketing Manager",
    "Human Resources Manager", "Data Scientist", "Project Manager", "Management Consultant", "Investment Banker"
]

redundantOccupations = {
    'Accountant': 'Accounting',
    'Lawyer': 'Criminal Lawyer',
    'Software Engineer': 'Software Engineering',
    'Financial Analyst': 'Fin-Analyst',
    'Marketing Manager': 'Marketing Mangagement',
    'Human Resources Manager': 'HR Manager',
    'Data Scientist': 'Data Science',
    'Project Manager': 'Project Managment',
    'Management Consultant': 'Management Consulting',
    'Investment Banker': 'Investment Banking'
}

while True:
    numRows = input("\nTo start, how many rows would you like? ")
    
    try:
        finalRows = int(numRows)
        break

    except ValueError:
        print("Please enter an integer value.")

print('\n----Unclean Data Configuration----\n')

while True:
    numNull = input('How many null values should be added? ')
    
    try:
        finalNull = int(numNull)
        break
      
    except ValueError:
        print("Please enter an integer value.")

while True:
    numFormat = input('How many errors in formating should be added? ')
    
    try:
        finalFormat = int(numFormat)
        break
      
    except ValueError:
        print("Please enter an integer value.")

while True:
    numDupe = input('How many duplicate rows should be added? ')
    
    try:
        finalDupe = int(numDupe)
        break
      
    except ValueError:
        print("Please enter an integer value.")

head = ['NAME', 'ADDRESS','BIRTHDAY', 'EMAIL', 'OCCUPATION']

data = []

#creates total rows
for i in range(finalRows):
    row = [fake.name() , fake.address().replace('\n',', '), fake.date_of_birth(minimum_age= 18, maximum_age= 99), fake.email(),
           random.choice(occupationList)]
    data.append(row)

#Format error functions
def spacePadding(data):
    randRow = random.randint(0, len(data)-1)
    # data[randRow][randCol] = ' ' + data[randRow][randCol] + ' '
    data[randRow][0] = ' ' + data[randRow][0] + ' '

def nonStandardDate(data):
    targetDate = "base"
    while isinstance(targetDate, str):
        randRow = random.randint(0, len(data) - 1)
        targetDate = data[randRow][2]

    data[randRow][2] = targetDate.strftime("%B %d, %Y")

tracker = {}

def redundantProfession(data,tracker):
    randRow = None
    while randRow is None or randRow in tracker:
        randRow = random.randint(0, len(data) - 1)

    tracker[randRow] = True

    targetProf = data[randRow][4]
    newProf = redundantOccupations.get(targetProf)

    data[randRow][4] = newProf

# Injects various errors in format using the above functions
for i in range(int(finalFormat)):
    randFunc = random.randint(0, 2)

    if(randFunc == 0):
        spacePadding(data)
    elif randFunc == 1:
        nonStandardDate(data)
    else:
        redundantProfession(data,tracker)
# for i in range(int(finalFormat)):
#     nonStandardDate(data)

#Injects null values into data
for i in range(int(numNull)):
    randRow = random.choice(data)
    index = random.randint(0,4)
    randRow[index] = None

#Random duplicate function
for i in range(int(finalDupe)):
    targetIndex = random.randint(0,int(finalRows)-1)
    dupeIndex = targetIndex
    while dupeIndex == targetIndex:
        dupeIndex = random.randint(0,int(finalRows)-1)
    data[targetIndex] = data[dupeIndex]

data.insert(0,head)

fileName = input('Enter a file name (specify csv file type): ')

with open(fileName,'w', newline= '') as file:
    writer = csv.writer(file, delimiter=';')
    writer.writerows(data)

print('\nCSV file written')

# print(data)