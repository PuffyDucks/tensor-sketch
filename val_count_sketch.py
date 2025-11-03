import numpy as np

def hash_int(x_in, P, A, B, M):
   return ((A * x_in + B) % P) % M

def count_sketch(x_in, D=256, M=64, W=16):
    # constants
    P = 2**61 - 1
    A_bin, B_bin = 123412341234, 8756875687568756
    A_sign, B_sign = 129812981298, 48723192837

    sketch_out = np.zeros(M, dtype=np.int64)
    bins = hash_int(x_in, P, A_bin, B_bin, M)
    signs = hash_int(x_in, P, A_sign, B_sign, 2)
    print(bins)

    for idx in range(D):
        bin = bins[idx]
        sign = signs[idx]
        if sign == 1:
            sketch_out[bin] += x_in[idx]
        else:
            sketch_out[bin] -= x_in[idx]
        print("idx:", idx, "bin_idx:", bin, "sign_val:", sign, "sketch_out:", sketch_out)

    return sketch_out

if __name__ == "__main__":
    D = 8
    M = 4
    x_in = np.arange(D)

    sketch = count_sketch(x_in, D=D, M=M)
    print("Input x_in (first 10):", x_in[:10])
    print("Output sketch_out:", sketch)
