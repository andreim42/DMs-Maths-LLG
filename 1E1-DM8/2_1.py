def L(n):
    Ln1 = [1, 1]
    for _ in range(n - 1):
        Ln2 = [Ln1[0]]
        for i in range(len(Ln1) - 1):
            Ln2.append(Ln1[i] + Ln1[i + 1])
            Ln2.append(Ln1[i + 1])
        Ln1 = Ln2
    return Ln1

if __name__ == "__main__":
    L11 = L(11)
    print(len(L11), max(L11), sum(L11))
    print(L11)

    for n in range(1, 12):
        assert (sum(L(n + 1)) - (3 * sum(L(n)) - 2)) == 0
    
    prec = 3 * 2 - 2
    for i in range(2, 10):
        print(prec, 3 ** (i - 1) + 1)
        prec = 3 * prec - 2
    
    for n in range(1, 7):
        print(n, L(n))