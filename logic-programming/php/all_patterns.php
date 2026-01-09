<?php
/**
 * ================================================
 * PROGRAMMER TEST - LOGIC PROGRAMMING SOLUTIONS
 * ================================================
 * 
 * Soal 2: Buatlah coding pemrograman dengan menggunakan 
 * logical (For/While/Do While) untuk memunculkan output
 * 
 * @author Dayat
 * @date 2026
 */

echo "========================================\n";
echo "   PROGRAMMER TEST - LOGIC PATTERNS    \n";
echo "========================================\n\n";

// ================================================
// PATTERN A: Bintang Segitiga
// ================================================
echo "=== PATTERN A: Bintang Segitiga ===\n";
echo "Output:\n";

for ($i = 1; $i <= 5; $i++) {
    for ($j = 1; $j <= $i; $j++) {
        echo "*";
    }
    echo "\n";
}
echo "\n";

// ================================================
// PATTERN B: Angka Descending (5 4 3 2 1)
// ================================================
echo "=== PATTERN B: Angka Descending ===\n";
echo "Output:\n";

for ($i = 5; $i >= 1; $i--) {
    for ($j = 5; $j >= $i; $j--) {
        echo $j . " ";
    }
    echo "\n";
}
echo "\n";

// ================================================
// PATTERN C: Angka Ganjil (1 3 5 7 9)
// ================================================
echo "=== PATTERN C: Angka Ganjil ===\n";
echo "Output:\n";

for ($i = 1; $i <= 5; $i++) {
    for ($j = 1; $j <= $i; $j++) {
        echo (2 * $j - 1) . " ";
    }
    echo "\n";
}
echo "\n";

// ================================================
// PATTERN D: Diamond Pattern (3 2 1)
// ================================================
echo "=== PATTERN D: Diamond Pattern ===\n";
echo "Output:\n";

// Bagian atas (descending)
for ($i = 3; $i >= 1; $i--) {
    for ($j = 3; $j >= $i; $j--) {
        echo $j . " ";
    }
    echo "\n";
}

// Bagian bawah (ascending kembali)
for ($i = 2; $i <= 3; $i++) {
    for ($j = 3; $j >= $i; $j--) {
        echo $j . " ";
    }
    echo "\n";
}
echo "\n";

// ================================================
// PATTERN E: 5 Bilangan Prima Pertama
// ================================================
echo "=== PATTERN E: 5 Bilangan Prima Pertama ===\n";
echo "Output:\n";

/**
 * Fungsi untuk mengecek apakah bilangan prima
 * 
 * @param int $num Bilangan yang akan dicek
 * @return bool True jika prima, False jika bukan
 */
function isPrime($num) {
    if ($num < 2) return false;
    if ($num == 2) return true;
    if ($num % 2 == 0) return false;
    
    for ($i = 3; $i <= sqrt($num); $i += 2) {
        if ($num % $i == 0) return false;
    }
    return true;
}

$count = 0;
$num = 2;
$primes = [];

while ($count < 5) {
    if (isPrime($num)) {
        $primes[] = $num;
        $count++;
    }
    $num++;
}

echo implode(" ", $primes) . "\n";

echo "\n========================================\n";
echo "     SEMUA PATTERN SELESAI DIBUAT       \n";
echo "========================================\n";
?>