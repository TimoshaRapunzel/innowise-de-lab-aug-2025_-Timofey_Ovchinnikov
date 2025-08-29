print('Введите высоту прямоугольника:')
height = int(input())
print('Введите ширину прямоугольника')
width = int(input())
for i in range(height):
    for j in range(width):
        print("*", end=' ')
    print()