// Isolated k! loop from choose_factorials.qc. k=6 gives 720.
// Valid bounds: 0 <= k <= 12.
let k = 6;
let factorialK = 1;
let i = 2;
for (i = 2; i <= k; i = i + 1) {
    factorialK = factorialK * i;
}
print(factorialK);
