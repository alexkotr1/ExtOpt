// Isolated k! loop from choose_factorials_do_while.qc. k=6 gives 720.
// The guard skips the loop for k = 0 and k = 1, so 0! and 1! stay 1.
// Valid bounds: 0 <= k <= 12.
let k = 6;
let factorialK = 1;
let i = 2;
if (k >= 2) {
    do {
        factorialK = factorialK * i;
        i = i + 1;
    } while (i <= k);
}
print(factorialK);
