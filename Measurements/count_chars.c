int Count_Chars(const char* str) {
    int length = 0;
    while (str[length] != '\0' && str[length] != '\n') {
        length++;
    }
    return length;
}

int main(void) {
    const char str[] = "Hello World\n";
    int len = Count_Chars(str);
    iss_putint(len);
    return 0;
}