def calculate_average_score(scores, ignore_lowest=False): # создаем функцию с параметрами scores, ignore_lowest по дефолту False

    scores_to_use = scores.copy() #создаем второй список, чтобы не изменять основной
    if ignore_lowest: #условие для игнорирования наименьшей оценки
        scores_to_use.remove(min(scores_to_use)) #удаляем минимальную оценку

    average = sum(scores_to_use) / len(scores_to_use) #вычисление среднего балла
    return average

student_data = [         #словарь с данными студентом
    {'name': 'Алексей', 'scores': [85, 92, 78, 95]},
    {'name': 'Марина', 'scores': [65, 70, 58, 82]},
    {'name': 'Светлана', 'scores': [98, 95, 100]}
]

#первый цикл с учетом всех оценок студентов
for student in student_data:
    average = calculate_average_score(student['scores'])
    print(f"{student['name']}: {average}")

#второй цикл без учета наименьшей оценки
for student in student_data:
    average = calculate_average_score(student['scores'], ignore_lowest=True)
    print(f"{student['name']}: {average}")