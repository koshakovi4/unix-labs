import time

def compute(x):
    return x*x - x*x + x*4 - x*5 + x + x

def main():
    while True:
        try:
            n = input("Enter number of iterations (or non-number to exit): ")
            n = int(n)
        except ValueError:
            print("Incorrect input. Exiting program.")
            break

        start = time.time()
        result = 0
        for _ in range(n):
            result = compute(2)
        end = time.time()

        elapsed_ms = (end - start) * 1000
        print(f"Time taken: {elapsed_ms:.2f} ms")
        print(f"Last result: {result}")
        print()

if __name__ == "__main__":
    main()

