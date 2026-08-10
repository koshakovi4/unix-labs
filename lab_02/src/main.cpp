#include <iostream>
#include <chrono>
#include <limits>

using namespace std;
using namespace chrono;

// Функция вычисления выражения: x^2 - x^2 + x*4 - x*5 + x + x
double compute(double x) {
    return x * x - x * x + x * 4 - x * 5 + x + x;
}

int main() {
    while (true) {
        cout << "Enter number of iterations (or non-number to exit): ";
        long long n;
        
        // Проверка ввода
        if (!(cin >> n)) {
            cout << "Incorrect input. Exiting program." << endl;
            break;
        }

        // Засекаем время
        auto start = high_resolution_clock::now();
        
        // Выполняем вычисления n раз
        double result = 0;
        for (long long i = 0; i < n; i++) {
            result = compute(2);
        }
        
        // Засекаем время окончания
        auto end = high_resolution_clock::now();
        auto duration = duration_cast<milliseconds>(end - start).count();
        
        cout << "Time taken: " << duration << " ms" << endl;
        cout << "Last result: " << result << endl;
        cout << endl;
    }
    return 0;
}
