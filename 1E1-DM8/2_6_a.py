def somme_bin(nb1,nb2):
    if nb1 + nb2 == 1:
        return 1
    else:
        return 0


def BinL(n):
    if n == 1:
        return [1,1]
    else:
        L = BinL(n-1)
        for i in range(len(L)-1):
            L.insert(i*2+1, somme_bin(L[i*2],L[i*2+1]))
        return L