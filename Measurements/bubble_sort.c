void bubble_sort(int n, int* arr) {
    for (int i = n - 1; i > 0; i--) {
        for (int j = 0; j < i; j++) {
            if (arr[j] > arr[j + 1]) {
                int temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}

int main(void) {
    static int arr[20] = { 42, -5, 17, 0, 99, 8, -23, 64, 11, 3, 88, -1, 27, 50, 14, -12, 73, 5, 31, 19 };
    int n = 20;

    bubble_sort(n, arr);

    iss_puts("Sorted Array: ");
    for (int i = 0; i < n; i++) {
        iss_putint(arr[i]);
        iss_putchar(' ');
    }
    iss_putchar('\n');

    return 0;
}