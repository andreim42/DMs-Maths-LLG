def BinL(n):
    if n == 1:
        return [1,1]
    else:
        L = BinL(n-1)
        for i in range(len(L)-1):
            L.insert(i * 2 + 1, L[i * 2] ^ L[i * 2 + 1])
        return L

if __name__ == "__main__":
    for n in range(1, 10):
        print(n, BinL(n), sum(BinL(n)), (2 ** n - (-1) ** n) // 3 + 1)
        print(BinL(n), BinL(n + 1), (2 ** n + 2 * (-1) ** n + 3 * sum(BinL(n)))//3)

    for n in range(1, 15):
        assert sum(BinL(n)) == (2 ** n - (-1) ** n) // 3 + 1
        assert sum(BinL(n + 1)) == (2 ** n + 2 * (-1) ** n + 3 * sum(BinL(n)))//3