def BinL(n):
    Ln1 = [1, 1]
    for _ in range(n - 1):
        Ln2 = [Ln1[0]]
        for i in range(len(Ln1) - 1):
            Ln2.append(Ln1[i] ^ Ln1[i + 1])
            Ln2.append(Ln1[i + 1])
        Ln1 = Ln2
    return Ln1

if __name__ == "__main__":
    for n in range(1, 10):
        print(n, BinL(n), sum(BinL(n)), (2 ** n - (-1) ** n) // 3 + 1)
        print(BinL(n), BinL(n + 1), (2 ** n + 2 * (-1) ** n + 3 * sum(BinL(n)))//3)

    for n in range(1, 15):
        assert sum(BinL(n)) == (2 ** n - (-1) ** n) // 3 + 1
        assert sum(BinL(n + 1)) == (2 ** n + 2 * (-1) ** n + 3 * sum(BinL(n)))//3