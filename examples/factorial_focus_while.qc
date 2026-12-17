// Isolated k! loop from choose_factorials.qc. k=6 gives 720.
// Valid bounds: 0 <= k <= 12.
let k = 6;
let factorialK = 1;
let i = 2;
while (i <= k) {
    factorialK = factorialK * i;
    i = i + 1;
}
print(factorialK);
