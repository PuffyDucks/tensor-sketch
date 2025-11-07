import numpy as np

def hash_int(x_in, P, A, B, M):
   return ((A * x_in + B) % P) % M

def count_sketch(x_in, D=256, M=64, W=16):
    # constants
    P = 2**61 - 1
    A_bin, B_bin = 2297359619001564596, 1396682528897996046
    A_sign, B_sign = 1973689801170867272, 1819927849474927636

    sketch_out = np.zeros(M, dtype=np.int64)
    bins = hash_int(x_in, P, A_bin, B_bin, M)
    signs = hash_int(x_in, P, A_sign, B_sign, 2) * 2 - 1 # {0, 1} -> {-1, 1}
    np.add.at(sketch_out, bins, signs*x_in)

    print("Bins:", bins)
    print("Signs:", signs)
    print("Out:", sketch_out)

    return sketch_out

if __name__ == "__main__":
    D = 128
    M = 4
    x_in = np.arange(D)
    sketch = count_sketch(x_in, D=D, M=M)
