/**
 * ================================================
 * PROGRAMMER TEST - LOGIC PROGRAMMING SOLUTIONS
 * ================================================
 * 
 * Soal 2: Buatlah coding pemrograman dengan menggunakan 
 * logical (For/While/Do While) untuk memunculkan output
 * 
 * @author Dayat
 * @date 2025
 */

console.log("========================================");
console.log("   PROGRAMMER TEST - LOGIC PATTERNS    ");
console.log("========================================\n");

// ================================================
// PATTERN A: Bintang Segitiga
// ================================================
console.log("=== PATTERN A: Bintang Segitiga ===");
console.log("Output:");

for (let i = 1; i <= 5; i++) {
    let row = "";
    for (let j = 1; j <= i; j++) {
        row += "*";
    }
    console.log(row);
}
console.log();

// ================================================
// PATTERN B: Angka Descending (5 4 3 2 1)
// ================================================
console.log("=== PATTERN B: Angka Descending ===");
console.log("Output:");

for (let i = 5; i >= 1; i--) {
    let row = "";
    for (let j = 5; j >= i; j--) {
        row += j + " ";
    }
    console.log(row);
}
console.log();

// ================================================
// PATTERN C: Angka Ganjil (1 3 5 7 9)
// ================================================
console.log("=== PATTERN C: Angka Ganjil ===");
console.log("Output:");

for (let i = 1; i <= 5; i++) {
    let row = "";
    for (let j = 1; j <= i; j++) {
        row += (2 * j - 1) + " ";
    }
    console.log(row);
}
console.log();

// ================================================
// PATTERN D: Diamond Pattern (3 2 1)
// ================================================
console.log("=== PATTERN D: Diamond Pattern ===");
console.log("Output:");

// Bagian atas (descending)
for (let i = 3; i >= 1; i--) {
    let row = "";
    for (let j = 3; j >= i; j--) {
        row += j + " ";
    }
    console.log(row);
}

// Bagian bawah (ascending kembali)
for (let i = 2; i <= 3; i++) {
    let row = "";
    for (let j = 3; j >= i; j--) {
        row += j + " ";
    }
    console.log(row);
}
console.log();

// ================================================
// PATTERN E: 5 Bilangan Prima Pertama
// ================================================
console.log("=== PATTERN E: 5 Bilangan Prima Pertama ===");
console.log("Output:");

/**
 * Fungsi untuk mengecek apakah bilangan prima
 * 
 * @param {number} num - Bilangan yang akan dicek
 * @returns {boolean} True jika prima, False jika bukan
 */
function isPrime(num) {
    if (num < 2) return false;
    if (num === 2) return true;
    if (num % 2 === 0) return false;
    
    for (let i = 3; i <= Math.sqrt(num); i += 2) {
        if (num % i === 0) return false;
    }
    return true;
}

let count = 0;
let num = 2;
let primes = [];

while (count < 5) {
    if (isPrime(num)) {
        primes.push(num);
        count++;
    }
    num++;
}

console.log(primes.join(" "));

console.log("\n========================================");
console.log("     SEMUA PATTERN SELESAI DIBUAT       ");
console.log("========================================");
