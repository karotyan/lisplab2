<p align="center"><b>МОНУ НТУУ КПІ ім. Ігоря Сікорського ФПМ СПіСКС</b></p>
<p align="center">
<b>Звіт з лабораторної роботи 2</b><br/>
"Рекурсія"<br/>
дисципліни "Вступ до функціонального програмування"
</p>
<p align="right"><b>Студент(-ка)</b>: Кукса Кирило Віталійович</p>
<p align="right"><b>Рік</b>: 2025</p>

## Загальне завдання

Реалізуйте дві рекурсивні функції, що виконують деякі дії з вхідним(и) списком(-ами), за
можливості/необхідності використовуючи різні види рекурсії. Функції, які необхідно
реалізувати, задаються варіантом (п. 2.1.1). Вимоги до функцій:
1. Зміна списку згідно із завданням має відбуватись за рахунок конструювання нового
списку, а не зміни наявного (вхідного).
2. Не допускається використання функцій вищого порядку чи стандартних функцій
для роботи зі списками, що не наведені в четвертому розділі навчального
посібника.
3. Реалізована функція не має бути функцією вищого порядку, тобто приймати функції
в якості аргументів.
4. Не допускається використання псевдофункцій (деструктивного підходу).
5. Не допускається використання циклів.
Кожна реалізована функція має бути протестована для різних тестових наборів. Тести
мають бути оформленні у вигляді модульних тестів (див. п. 2.3).

## Варіант 8
1. Написати функцію reverse-and-nest-tail , яка обертає вхідний список та утворює
вкладeну структуру з підсписків з його елементами, починаючи з хвоста:
```lisp
CL-USER> (reverse-and-nest-tail '(a b c))
(C (B (A)))
```
2. Написати функцію compress-list , яка заміщає сукупності послідовно
розташованих однакових елементів списку двоелементними списками виду (кількість-повторень елемент):
```lisp
CL-USER> (compress-list '(1 a a 3 3 3 b))
((1 1) (2 A) (3 3) (1 B))
```
## Лістинг функції reverse-and-nest-tail
```lisp
(defun reverse-and-nest-tail (lst)
  (labels ((helper (rest result)
             (if (null rest)
                 result
                 (helper (cdr rest)
                         (if (null result)
                             (list (car rest))        
                             (list (car rest) result))))))
    (helper lst nil)))

### Виклик функції
CL-USER> (reverse-and-nest-tail '(a b c d))
(D (C (B (A))))
```
### Тестові набори та утиліти
```lisp
(defun check-my-reverse-and-nest-tail (name input expected)
  (format t "~:[FAILED~;passed~]... ~a~%"
          (equal (reverse-and-nest-tail input) expected)
          name))

(defun test-my-reverse-and-nest-tail ()
  (check-my-reverse-and-nest-tail "test 1" '(1 2 3) '(3 (2 (1))))
  (check-my-reverse-and-nest-tail "test 2" nil nil)
  (check-my-reverse-and-nest-tail "test 3" '(nil (nil)) '((nil) (nil))  )
  (check-my-reverse-and-nest-tail "test 4" '((a b) ((a b c)) a b (a) ) '( (a) (b (a ((( a b c)) (( a b))))))  )
  (check-my-reverse-and-nest-tail "test 5" '(x)  '(x))
  (check-my-reverse-and-nest-tail "test 6" '(nil x nil y nil) '(nil (y (nil (x (nil))))))

  )
```
### Тестування

```lisp
CL-USER> (test-my-reverse-and-nest-tail)
passed... test 1
passed... test 2
passed... test 3
passed... test 4
passed... test 5
passed... test 6
NIL
```
## Лістинг функції compress-list
```lisp
(defun compress-list (lst)
  (labels ((count-same (x rest n)
             (if (and rest (equal (car rest) x))  
                 (count-same x (cdr rest) (+ n 1))
                 (cons (list n x) (compress-list rest)))))
    (if (null lst)
        nil
        (count-same (car lst) (cdr lst) 1)))

### Виклик функції
CL-USER> (compress-list '(a a b b c c c 1))
((2 A) (2 B) (3 C) (1 1))
```
### Тестові набори та утиліти
```lisp
(defun check-my-compress-list (name input expected)
  (format t "~:[FAILED~;passed~]... ~a~%"
          (equal (compress-list input) expected)
          name))

(defun test-my-compress-list ()
  (check-my-compress-list "test 1" '(1 1 1 2 2 3)  '( (3 1) (2 2) (1 3)  )  )
  (check-my-compress-list "test 2" '(a a a a a a)  '((6 a)) )
  (check-my-compress-list "test 3" nil nil)
  (check-my-compress-list "test 4" '(nil nil) '((2 nil))  )
  (check-my-compress-list "test 5" '((x) (x) x x x ((x)) ((x)))  '( (2 (x))  (3 x)  (2 ((x))) ))
  (check-my-compress-list "test 6" '(x)  '((1 x)))
  )

```
### Тестування
```lisp
CL-USER> (test-my-compress-list)
passed... test 1
passed... test 2
passed... test 3
passed... test 4
passed... test 5
passed... test 6
NIL
```