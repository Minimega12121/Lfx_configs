#include<iostream>
#include<string_view>

int main() {
    std::cout << "Hello, World!" << std::endl;

    std::cout << "Alignment of char: " << alignof(char) << std::endl;


    std::cout << "Alignment of uint8_t: " << alignof(uint8_t) << std::endl;

    return 0;
}