#import "../templates/dm.typ": dm, olympiades, etapes-algo, code, int

#dm(
  titre: "Divers",
  problems_name: "Problème",
  numbers: true,
  auteurs: "BONNET Zéphyr, FERRAOUN Rayane, MELLIER Raphaël, MITROI Andrei",
  classe: $1^"ère"1$,
  numero: 8,
)[
= #olympiades #h(0.5em) La couleur des nombres

===
Pour $n in NN^*$, on note $cal(P)(n)$ l'assertion "$n$ est bleu s'il est pair et rouge s'il est impair". Démontrons par récurrence que $cal(P)(n)$ est vraie pour tout $n in NN^*$.

- Initialisation : Pour $n = 1$, $1$ est impair et est colorié en rouge par définition. Donc $cal(P)(1)$ est vraie.

- Hérédité : Soit $n in NN^*$. Supposons que $cal(P)(n)$ est vraie. Montrons que $cal(P)(n + 1)$ est vraie.

Par hypothèse de récurrence, $n$ est bleu s'il est pair et rouge s'il est impair. Or $n + 1$ a la parité et la couleur opposées à celles de $n$ (d'après la troisième règle), donc $n + 1$ est bleu s'il est pair et rouge s'il est impair. Donc $cal(P)(n + 1)$ est vraie.

- Conclusion : pour tout $n in NN^*$, $n$ est bleu s'il est pair et rouge s'il est impair, par le principe de récurrence.

$2016$ étant pair, il est donc bleu.

===
De même, par une récurrence immédiate sur $n in NN$ (vraie pour $n = 0$ car $x + 0 = x$, et la couleur s'inverse à chaque ajout de $1$), si $n$ est pair, alors $x+n$ est de la même couleur que $x$, sinon, $x+n$ est de la couleur opposée.

===
$2016/2015=1+1/2015$ \
Or $2015$ est impair, donc rouge donc $1/2015$ l'est aussi. Donc $2016/2015$ est bleu.

$4/13 = 1/(13/4)=1/(3+1/4)$\
$4$ est pair, donc bleu, donc $1/4$ est bleu. Comme $3$ est impair, $3+1/4$ est rouge et $1/(3+1/4)$ aussi. Donc $4/13$ est rouge.

===
Les deux règles sont fausses. \
Contre-exemple:

- $3/2=1+1/2$ \
$2$ est pair donc bleu, donc $1/2$ est bleu et $3/2 = 1 + 1/2$ est rouge.

Or $3/2+3/2 = 6/2 = 3$\
Or $3$ est impair, donc $3$ est rouge.

La règle "La somme de deux nombres rouges est un nombre bleu" est fausse.

- $2$ est pair donc bleu.

Or $2+2=4$ \
Or 4 est pair, donc bleu. 

La règle "La somme de deux nombres bleus est un nombre rouge" est fausse.

===
$235/68=3+1/(2+1/(5+1/6))$ \
$6$ est pair donc bleu, donc $1/6$ est bleu. \
Comme $5$ est impair, $5+1/6$ est rouge, donc $1/(5+1/6)$ est rouge. \
Comme $2$ est pair, $2+1/(5+1/6)$ est rouge, donc $1/(2+1/(5+1/6))$ est rouge. \
Enfin, comme $3$ est impair, $3+1/(2+1/(5+1/6))$ est bleu. \
Donc $235/68$ est bleu.

===
#etapes-algo(
  columns: (auto, 1.5cm, 1.5cm, 1.5cm, 1.5cm),
  
  [*Étape*], [*$a$*], [*$b$*], [*$c$*], [*$q$*],
  
  [Initialisation], [$235$], [$68$], [$0$], [$-$], 
  [Itération n°1], [$68$], [$31$], [$3$], [$3$], 
  [Itération n°2], [$31$], [$6$], [$5$], [$2$],  
  [Itération n°3], [$6$], [$1$], [$10$], [$5$], 
  [Itération n°4], [$1$], [$0$], [$16$], [$6$],  
)
_(Note: La colonne *$r$* n'est pas incluse car elle est égale à *$b$*)_

En sortie de boucle, $c = 16$ est pair, donc l'algorithme affiche "fraction Bleue".

#underline[Terminaison :]

$b$ prend la valeur du reste de la division euclidienne de $a$ par $b$ à chaque itération, ce dernier est toujours strictement plus petit que $b$. Donc les valeurs de $b$ décroissent à chaque itération. Or, il n'existe pas de suite d'entiers positifs strictement décroissante, donc l'algorithme termine bien.

#underline[Correction :]

L'algorithme calcule à chaque fois le quotient $q$ et le reste $r$ de la division euclidienne de $a$ par $b$ (donc $a/b = q + r/b$), puis inverse la fraction : $a$ prend la valeur de $b$ et $b$ prend la valeur de $r$.
- Tant que $r != 0$, d'après la question 2 et la règle de l'inverse, $a/b$ et $b/r$ ont la même couleur si $q$ est pair, et des couleurs opposées si $q$ est impair.
- À la dernière itération ($r = 0$), la fraction vaut l'entier $q in NN^*$, qui est bleu si $q$ est pair et rouge sinon.

La couleur de la fraction de départ ne dépend donc que de la parité de la somme $c$ de tous les quotients : elle est bleue si $c$ est pair, rouge sinon.

#pagebreak()

===
$
1515/1789 &= 1/(1789/1515) \
&= 1/(1+274/1515) \
&= 1/(1+1/(1515/274)) \
&= 1/(1+1/(5+145/274)) \
&= 1/(1+1/(5+1/(274/145))) \
&= 1/(1+1/(5+1/(1+129/145))) \
&= 1/(1+1/(5+1/(1+1/(145/129)))) \
&= 1/(1+1/(5+1/(1+1/(1+16/129)))) \
$
$
&= 1/(1+1/(5+1/(1+1/(1+1/(129/16))))) \
&= 1/(1+1/(5+1/(1+1/(1+1/(8+1/16))))) \
$

La somme des quotients de chaque division nous donne $1+5+1+1+8+16=32$. Or $32$ est pair, donc $1515/1789$ est bleu. 

= #olympiades #h(0.5em) Intercaler la somme

===
Voici une fonction L(n) qui renvoie la liste $L_n$.

#align(center)[
  #code("1E1-DM8/2_1.py")
]

===
On a $|L_11| = 1025$, $limits(max)_(l in L_11){l} = 144$ et $limits(sum)_(l in L_11) l = 59050$

#let L11 = (1, 11, 10, 19, 9, 26, 17, 25, 8, 31, 23, 38, 15, 37, 22, 29, 7, 34, 27, 47, 20, 53, 33, 46, 13, 45, 32, 51, 19, 44, 25, 31, 6, 35, 29, 52, 23, 63, 40, 57, 17, 62, 45, 73, 28, 67, 39, 50, 11, 49, 38, 65, 27, 70, 43, 59, 16, 53, 37, 58, 21, 47, 26, 31, 5, 34, 29, 53, 24, 67, 43, 62, 19, 71, 52, 85, 33, 80, 47, 61, 14, 65, 51, 88, 37, 97, 60, 83, 23, 78, 55, 87, 32, 73, 41, 50, 9, 49, 40, 71, 31, 84, 53, 75, 22, 79, 57, 92, 35, 83, 48, 61, 13, 56, 43, 73, 30, 77, 47, 64, 17, 55, 38, 59, 21, 46, 25, 29, 4, 31, 27, 50, 23, 65, 42, 61, 19, 72, 53, 87, 34, 83, 49, 64, 15, 71, 56, 97, 41, 108, 67, 93, 26, 89, 63, 100, 37, 85, 48, 59, 11, 62, 51, 91, 40, 109, 69, 98, 29, 105, 76, 123, 47, 112, 65, 83, 18, 79, 61, 104, 43, 111, 68, 93, 25, 82, 57, 89, 32, 71, 39, 46, 7, 45, 38, 69, 31, 86, 55, 79, 24, 89, 65, 106, 41, 99, 58, 75, 17, 78, 61, 105, 44, 115, 71, 98, 27, 91, 64, 101, 37, 84, 47, 57, 10, 53, 43, 76, 33, 89, 56, 79, 23, 82, 59, 95, 36, 85, 49, 62, 13, 55, 42, 71, 29, 74, 45, 61, 16, 51, 35, 54, 19, 41, 22, 25, 3, 26, 23, 43, 20, 57, 37, 54, 17, 65, 48, 79, 31, 76, 45, 59, 14, 67, 53, 92, 39, 103, 64, 89, 25, 86, 61, 97, 36, 83, 47, 58, 11, 63, 52, 93, 41, 112, 71, 101, 30, 109, 79, 128, 49, 117, 68, 87, 19, 84, 65, 111, 46, 119, 73, 100, 27, 89, 62, 97, 35, 78, 43, 51, 8, 53, 45, 82, 37, 103, 66, 95, 29, 108, 79, 129, 50, 121, 71, 92, 21, 97, 76, 131, 55, 144, 89, 123, 34, 115, 81, 128, 47, 107, 60, 73, 13, 70, 57, 101, 44, 119, 75, 106, 31, 111, 80, 129, 49, 116, 67, 85, 18, 77, 59, 100, 41, 105, 64, 87, 23, 74, 51, 79, 28, 61, 33, 38, 5, 37, 32, 59, 27, 76, 49, 71, 22, 83, 61, 100, 39, 95, 56, 73, 17, 80, 63, 109, 46, 121, 75, 104, 29, 99, 70, 111, 41, 94, 53, 65, 12, 67, 55, 98, 43, 117, 74, 105, 31, 112, 81, 131, 50, 119, 69, 88, 19, 83, 64, 109, 45, 116, 71, 97, 26, 85, 59, 92, 33, 73, 40, 47, 7, 44, 37, 67, 30, 83, 53, 76, 23, 85, 62, 101, 39, 94, 55, 71, 16, 73, 57, 98, 41, 107, 66, 91, 25, 84, 59, 93, 34, 77, 43, 52, 9, 47, 38, 67, 29, 78, 49, 69, 20, 71, 51, 82, 31, 73, 42, 53, 11, 46, 35, 59, 24, 61, 37, 50, 13, 41, 28, 43, 15, 32, 17, 19, 2, 19, 17, 32, 15, 43, 28, 41, 13, 50, 37, 61, 24, 59, 35, 46, 11, 53, 42, 73, 31, 82, 51, 71, 20, 69, 49, 78, 29, 67, 38, 47, 9, 52, 43, 77, 34, 93, 59, 84, 25, 91, 66, 107, 41, 98, 57, 73, 16, 71, 55, 94, 39, 101, 62, 85, 23, 76, 53, 83, 30, 67, 37, 44, 7, 47, 40, 73, 33, 92, 59, 85, 26, 97, 71, 116, 45, 109, 64, 83, 19, 88, 69, 119, 50, 131, 81, 112, 31, 105, 74, 117, 43, 98, 55, 67, 12, 65, 53, 94, 41, 111, 70, 99, 29, 104, 75, 121, 46, 109, 63, 80, 17, 73, 56, 95, 39, 100, 61, 83, 22, 71, 49, 76, 27, 59, 32, 37, 5, 38, 33, 61, 28, 79, 51, 74, 23, 87, 64, 105, 41, 100, 59, 77, 18, 85, 67, 116, 49, 129, 80, 111, 31, 106, 75, 119, 44, 101, 57, 70, 13, 73, 60, 107, 47, 128, 81, 115, 34, 123, 89, 144, 55, 131, 76, 97, 21, 92, 71, 121, 50, 129, 79, 108, 29, 95, 66, 103, 37, 82, 45, 53, 8, 51, 43, 78, 35, 97, 62, 89, 27, 100, 73, 119, 46, 111, 65, 84, 19, 87, 68, 117, 49, 128, 79, 109, 30, 101, 71, 112, 41, 93, 52, 63, 11, 58, 47, 83, 36, 97, 61, 86, 25, 89, 64, 103, 39, 92, 53, 67, 14, 59, 45, 76, 31, 79, 48, 65, 17, 54, 37, 57, 20, 43, 23, 26, 3, 25, 22, 41, 19, 54, 35, 51, 16, 61, 45, 74, 29, 71, 42, 55, 13, 62, 49, 85, 36, 95, 59, 82, 23, 79, 56, 89, 33, 76, 43, 53, 10, 57, 47, 84, 37, 101, 64, 91, 27, 98, 71, 115, 44, 105, 61, 78, 17, 75, 58, 99, 41, 106, 65, 89, 24, 79, 55, 86, 31, 69, 38, 45, 7, 46, 39, 71, 32, 89, 57, 82, 25, 93, 68, 111, 43, 104, 61, 79, 18, 83, 65, 112, 47, 123, 76, 105, 29, 98, 69, 109, 40, 91, 51, 62, 11, 59, 48, 85, 37, 100, 63, 89, 26, 93, 67, 108, 41, 97, 56, 71, 15, 64, 49, 83, 34, 87, 53, 72, 19, 61, 42, 65, 23, 50, 27, 31, 4, 29, 25, 46, 21, 59, 38, 55, 17, 64, 47, 77, 30, 73, 43, 56, 13, 61, 48, 83, 35, 92, 57, 79, 22, 75, 53, 84, 31, 71, 40, 49, 9, 50, 41, 73, 32, 87, 55, 78, 23, 83, 60, 97, 37, 88, 51, 65, 14, 61, 47, 80, 33, 85, 52, 71, 19, 62, 43, 67, 24, 53, 29, 34, 5, 31, 26, 47, 21, 58, 37, 53, 16, 59, 43, 70, 27, 65, 38, 49, 11, 50, 39, 67, 28, 73, 45, 62, 17, 57, 40, 63, 23, 52, 29, 35, 6, 31, 25, 44, 19, 51, 32, 45, 13, 46, 33, 53, 20, 47, 27, 34, 7, 29, 22, 37, 15, 38, 23, 31, 8, 25, 17, 26, 9, 19, 10, 11, 1)

$L_11 = [$#L11.map(n => $#n$).join(", ")$]$

===
====
Lorsque l'on intercale la somme de deux nombres dans la liste, on ajoute un nouveau nombre après chaque nombre de la liste, sauf le dernier.

On a donc $N_(n+1) = N_n + N_n - 1 = 2N_n - 1$

====
Pour $n in NN^*$, on note $cal(P)(n)$ l'assertion "$N_n = 2^(n - 1) + 1$".
Démontrons par récurrence que $cal(P)(n)$ est vraie pour tout $n in NN^*$.

- Initialisation : Pour $n = 1$, $L_1$ contient $2$ éléments par définition donc $N_1 = 2 = 2^0 + 1$. Donc $cal(P)(1)$ est vraie.

- Hérédité : Soit $n in NN^*$. Supposons que $cal(P)(n)$ est vraie. Montrons que $cal(P)(n + 1)$ est vraie.

D'après la *a)*, on a $N_(n + 1) = 2N_n - 1$.

Donc, par hypothèse de récurrence, $N_(n + 1)= 2(2^(n - 1) + 1) - 1 = 2^n + 1$.
Donc $cal(P)(n + 1)$ est vraie.

- Conclusion : pour tout $n in NN^*$, $N_n = 2^(n - 1) + 1$, par le principe de récurrence.

===
Déterminons la somme $S_n$ des éléments de la liste $L_n$ pour $n in NN^*$.

Montrons que pour tout $n in NN^*$, $S_(n + 1) = 3 S_n - 2$.

Soit $n in NN^*$, on note les éléments de $L_n$ par la suite $(a_j)_(j in NN^*)$.

On remarque que pour $L_(n + 1) = [a_1, #text[*$a_1 + a_2$*], a_2, #text[*$a_2 + a_3$*], dots, a_(N_n - 1), #text[*$a_(N_n - 1) + a_(N_n)$*], a_(N_n)]$,

on peut écrire $S_(n + 1) = (a_1 + a_2 + dots + a_(N_n)) + (a_1 + a_2) + (a_2 + a_3) + dots + (a_(N_n - 1) + a_(N_n))$

En regroupant les termes, on a $S_(n + 1) = (a_1 + a_2 + dots + a_(N_n)) + 2(a_1 + a_2 + dots + a_(N_n)) - (a_1 + a_(N_n))$

Or, $S_n = a_1 + a_2 + dots + a_(N_n)$, donc $S_(n + 1) = 3S_n - (1 + 1) = 3S_n - 2$ car $a_1 = a_(N_n) = 1$ pour tout $n in NN^*$.

On a $S_1 = 2$ et $S_(n + 1) = 3S_n - 2$

Pour $n in NN^*$, on note $cal(P)(n)$ l'assertion "$S_n = 3^(n - 1) + 1$". Démontrons par récurrence que $cal(P)(n)$ est vraie pour tout $n in NN^*$.

- Initialisation : Pour $n = 1$, on a $L_1 = [1, 1]$ donc $S_1 = 2 = 3^0 + 1$. Donc $cal(P)(1)$ est vraie.

- Hérédité : Soit $n in NN^*$. Supposons que $cal(P)(n)$ est vraie. Montrons que $cal(P)(n + 1)$ est vraie.

On a que $S_(n + 1) = 3 S_n - 2 =^"hr" 3(3^(n - 1) + 1) - 2 = 3^n + 3 - 2 = 3^n + 1$. Donc $cal(P)(n + 1)$ est vraie.

- Conclusion : pour tout $n in NN^*$, $S_n = 3^(n - 1) + 1$, par le principe de récurrence.

===
====
Soit $M_n$ le maximum de la liste $L_n$ pour $n in NN^*$
On pose $M_0 = 1$.

Pour $n in NN^*$, on note $cal(P)(n)$ l'assertion "Pour tout $(a, b) in L_(n)$ avec $a, b$ consécutifs, $a + b <= M_(n-1) + M_n$ et il existe deux entiers consécutifs dans $L_(n)$ qui forment la paire ${M_(n - 1), M_n}$".
Démontrons par récurrence que $cal(P)(n)$ est vraie pour tout $n in NN^*$.

- Initialisation : Pour $n = 1$, on a $L_1 = [1, 1]$, $M_0 = 1$ et $M_1 = 1$. On trouve bien la paire ${1, 1}$ dans $L_1$ et $1 + 1 <= 1 + 1$.

- Hérédité : Soit $n in NN^*$. Supposons que $cal(P)(n)$ est vraie. Montrons que $cal(P)(n + 1)$ est vraie.

Par hypothèse de récurrence, on sait que pour tout $(a, b) in L_n$ avec $a, b$ consécutifs, on a $a + b <= M_(n - 1) + M_n$ et qu'il existe deux entiers consécutifs dans $L_n$ qui forment la paire ${M_(n - 1), M_n}$.

Notons les éléments de $L_n$ par la suite entière $(a_j)_(j in NN^*)$.
Sans perte de généralité, supposons que la paire ${M_(n-1), M_n}$ est formé au rang $k$ et $k + 1$ de manière à ce que $a_k = M_n$ et $a_(k + 1) = M_(n - 1)$ (l'ordre n'est pas important ici).
On a donc : $L_n = [a_1, a_2, dots, a_k, a_(k + 1), dots, a_N_n]$.

On a donc que $forall i in int(1, N_n - 1), a_i + a_(i+1) <= M_(n-1) + M_n = a_k + a_(k + 1)$

On a aussi que $L_(n+1) = [a_1, a_1 + a_2, a_2, dots, a_k, a_k + a_(k+1), a_(k + 1), dots, a_(N_n-1) + a_N_n, a_N_n]$.

Or, $forall i in int(1, N_n - 1), a_i + a_(i+1) <= a_k + a_(k + 1)$, et puisque $(a_j)_(j in NN^*)$ est une suite d'entiers positifs, on a aussi que $forall i in int(1, N_n), a_i <= M_n <= M_n + M_(n - 1) = a_k + a_(k + 1)$. Donc le terme $a_k + a_(k + 1)$ majore bien tous les autres termes de $L_(n + 1)$ et est bien atteint.

Donc $M_(n + 1) = a_k + a_(k + 1) = M_n + M_(n-1)$ (et $M_n = a_k$).

Or, toute paire d'éléments consécutifs dans $L_(n + 1)$ est soit de la forme $(a_i, a_i + a_(i + 1))$, soit de la forme $(a_i + a_(i + 1), a_(i + 1))$ avec $i in int(1, N_n - 1)$.

Pour $i in int(1, N_n - 1)$, on a $forall j in int(1, N_n), a_j <= M_n$ et $a_i + a_(i + 1) <= M_(n - 1) + M_n = M_(n + 1)$, la somme des deux éléments d'une telle paire vaut donc au plus $M_n + M_(n + 1)$.

De plus, les termes $a_k$ et $a_k + a_(k + 1)$ sont consécutifs dans $L_(n + 1)$ et forment bien la paire ${M_n, M_(n + 1)}$.

Donc $cal(P)(n + 1)$ est vraie.

- Conclusion : pour tout $n in NN^*$, le majorant de $L_(n + 1)$ est $M_(n - 1) + M_n$ et est atteint par le principe de récurrence,
donc $M_(n + 1) = M_n + M_(n - 1)$ ($star$).

====
Soit $phi = (1 + sqrt(5))/2$ et $overline(phi) = (1 - sqrt(5))/2$.
Soient $a, b in RR$, et $(u_n)_(n in NN^*)$ la suite de terme général $u_n = a phi^n + b overline(phi)^n$.

Soit $n in NN^*$. Montrons que $u_(n + 2) = u_(n + 1) + u_n$.

On remarque que :
$
phi^2 = ((1 + sqrt(5))/2)^2 = (1 + 2sqrt(5) + 5)/4 = (6 + 2sqrt(5))/4 = (3 + sqrt(5))/2 = (1 + sqrt(5))/2 + 1 = phi + 1
$
et de même :
$
overline(phi)^2 = ((1 - sqrt(5))/2)^2 = (6 - 2sqrt(5))/4 = (3 - sqrt(5))/2 = (1 - sqrt(5))/2 + 1 = overline(phi) + 1
$

On a donc :
$
u_(n + 2) &= a phi^(n + 2) + b overline(phi)^(n + 2) \
&= a phi^n phi^2 + b overline(phi)^n overline(phi)^2 \
&= a phi^n (phi + 1) + b overline(phi)^n (overline(phi) + 1) \
&= a phi^(n + 1) + a phi^n + b overline(phi)^(n + 1) + b overline(phi)^n \
&= (a phi^(n + 1) + b overline(phi)^(n + 1)) + (a phi^n + b overline(phi)^n) \
&= u_(n + 1) + u_n
$

Donc, pour tous $a, b in RR$, la suite $(u_n)_(n in NN^*)$ vérifie la relation ($star$).

====
Soient $a, b in RR$. On a :

$
cases(
  u_1 = 1,
  u_2 = 2
)
&<==> cases(
  a phi + b overline(phi) = 1,
  a phi^2 + b overline(phi)^2 = 2
) \
&<==> cases(
  a phi + b overline(phi) = 1 &#h(3em) L_1,
  a (phi + 1) + b (overline(phi) + 1) = a phi + a + b overline(phi) + b = 2 &#h(3em) L_2
) \
&<==> cases(
  a phi + b overline(phi) = 1 &#h(16.3em) L_1,
  a + b = 1 &#h(16.3em) L_2 <- L_2 - L_1
) \
&<==> cases(
  a (1 + sqrt(5))/2 + b (1 - sqrt(5))/2 = 1,
  a + b = 1
) \
&<==> cases(
  a + b + (a - b) sqrt(5) = 2,
  a + b = 1
) \
&<==> cases(
  a - b = 1/sqrt(5),
  a + b = 1
) \
$
$
&<==> cases(
  a = b + 1/sqrt(5),
  b + 1/sqrt(5) + b = 1
) \
&<==> cases(
  a = b + 1/sqrt(5),
  b = (1 - 1/sqrt(5))/2
) \
&<==> cases(
  a = (sqrt(5) - 1)/(2sqrt(5)) + 1/sqrt(5),
  b = (sqrt(5) - 1)/(2sqrt(5))
) \
&<==> cases(
  a = (sqrt(5) + 1)/(2sqrt(5)) = (5 + sqrt(5))/10,
  b = (sqrt(5) - 1)/(2sqrt(5)) = (5 - sqrt(5))/10
) \
$

Donc $S = {((5 + sqrt(5))/10, (5 - sqrt(5))/10)}$.

====
On traitera ici de la suite $(u_n)_(n in NN^*)$ de terme général $u_n = ((5 + sqrt(5))/10) phi^n + ((5 - sqrt(5))/10) overline(phi)^n$.

Pour $n in NN^*$, on note $cal(P)(n)$ l'assertion "$u_n = M_n$". Démontrons par récurrence que $cal(P)(n)$ est vraie pour tout $n in NN^*$.

- Initialisation : Pour $n = 1$, on a $u_1 = 1$ d'après la *c)*. Or, $L_1 = [1, 1]$ donc $M_1 = 1$, d'où $u_1 = M_1$.

Pour $n = 2$, on a $u_2 = 2$ d'après la *c)*. Or, $L_2 = [1, 2, 1]$ donc $M_2 = 2$, d'où $u_2 = M_2$.

- Hérédité : Soit $n in NN^*$. Supposons que $cal(P)(n)$ et $cal(P)(n + 1)$ sont vraies. Montrons que $cal(P)(n + 2)$ est vraie.

On a $u_(n + 2) = u_(n + 1) + u_n$ d'après la *b)*. Donc $u_(n + 2) =^#text[hr] M_(n + 1) + M_n = M_(n + 2)$ d'après la *a)* (relation $star$).

Donc $cal(P)(n + 2)$ est vraie.

- Conclusion : pour tout $n in NN^*, u_n = M_n$ par le principe de récurrence.

===
====
Voici une fonction BinL(n) qui renvoie la liste $L'_n$

#align(center)[
  #code("1E1-DM8/2_6_a.py")
]

====
$S'_n$ représente le nombre d'entiers impairs dans la liste $L_n$ (et le nombre de $1$ dans $L'_n$). En effet, la somme binaire correspond à l'addition modulo $2$ et $L'_1 = L_1 = [1, 1]$ : par récurrence immédiate, chaque terme de $L'_n$ vaut $1$ si le terme correspondant de $L_n$ est impair, et $0$ s'il est pair.

====
Pour $n in NN^*$, on note $cal(P)(n)$ l'assertion "$S'_(n + 1) = (2^n + 2(-1)^n + 3S'_n)/3$". Démontrons par récurrence que $cal(P)(n)$ est vraie pour tout $n in NN^*$.

- Initialisation : Pour $n = 1$, on a $L'_1 = [1, 1]$ donc $S'_1 = 2$. Donc $(2^1 + 2(-1) + 3 times 2)/3 = 2$.
De plus $L'_2 = [1, 0, 1]$ donc $S'_2 = 2 = (2^1 + 2(-1) + 3 times 2)/3$. Donc $cal(P)(1)$ est vraie.

- Hérédité : Soit $n in NN^*$. Supposons que $cal(P)(n)$ est vraie. Montrons que $cal(P)(n + 1)$ est vraie.

D'après le *3.b* (la preuve reste la même pour l'opération binaire car seul la valeur des éléments change mais pas leur nombre), $N_n = 2^(n - 1) + 1$.

Donc, d'après la *6.b*, le nombre de zéros dans $L'_n$ vaut $N_0 = N_n - S'_n = 2^(n - 1) + 1 - S'_n$ puisque $S'_n$ représente le nombre de $1$ et que notre liste prend des valeurs dans ${0, 1}$.

On sait qu'un $1$ ne peut être engendré que par un $1$ et un $0$ (ou un $0$ et un $1$). De plus, il n'existera aucun rang $n$ où on trouvera dans $L'_n$ un couple d'entiers consécutifs $(0, 0)$, puisque $L'_1 = [1, 1]$ et qu'un $0$ n'est inséré qu'entre deux $1$ identiques (puisque $1 xor 1 = 0$) ou deux $0$, alors que les extrémités de $L'_n$ valent toujours $1$.

Donc, dans une liste $L'_(n + 1)$ tous les $0$ engendreront *deux* $1$ (car il n'y a pas de couple $(0, 0)$ à gauche mais aussi à droite), donc $S'_(n + 1) = S'_n + 2N_0 = S'_n + 2(2^(n - 1) + 1 - S'_n) = 2^n + 2 - S'_n$.

Or, par hypothèse de récurrence, $S'_(n + 1) = (2^n + 2(-1)^n + 3S'_n)/3$, donc :
$
3S'_(n + 1) &= 2^n + 2(-1)^n + 3(2^n + 2 - S'_(n + 1)) \
6S'_(n + 1) &= 4 times 2^n + 2(-1)^n + 6 \
3S'_(n + 1) &= 2^(n + 1) + (-1)^n + 3
$

Ainsi,
$
S'_(n + 2) &= 2^(n + 1) + 2 - S'_(n + 1) \
&= (3 times 2^(n + 1) + 6 - (2^(n + 1) + (-1)^n + 3))/3 \
&= (2^(n + 2) - (-1)^n + 3)/3 \
&= (2^(n + 1) + 2(-1)^(n + 1) + 2^(n + 1) + (-1)^n + 3)/3 \
&= (2^(n + 1) + 2(-1)^(n + 1) + 3S'_(n + 1))/3
$

Donc $cal(P)(n + 1)$ est vraie.

- Conclusion : pour tout $n in NN^*, S'_(n + 1) = (2^n + 2(-1)^n + 3S'_n)/3$, par le principe de récurrence.

#v(1em)

Pour $n in NN^*$, on note $cal(Q)(n)$ l'assertion "$S'_n = (2^n - (-1)^n)/3 + 1$". Démontrons par récurrence que $cal(Q)(n)$ est vraie pour tout $n in NN^*$.

- Initialisation : Pour $n = 1$, on a $(2^1 - (-1))/3 + 1 = 2 = S'_1$. Donc $cal(Q)(1)$ est vraie.

- Hérédité : Soit $n in NN^*$. Supposons que $cal(Q)(n)$ est vraie. Montrons que $cal(Q)(n + 1)$ est vraie.

D'après le résultat précédent, on a $S'_(n + 1) = (2^n + 2(-1)^n + 3S'_n)/3$.

Or, par hypothèse de récurrence, $S'_n = (2^n - (-1)^n)/3 + 1$.

D'où $S'_(n + 1) = (2^n + 2(-1)^n + 3((2^n - (-1)^n)/3 + 1))/3 = (2^n + 2(-1)^n + 2^n - (-1)^n + 3)/3 = (2^(n + 1) + (-1)^n + 3)/3 = (2^(n + 1) - (-1)^(n + 1))/3 + 1$

Donc $cal(Q)(n + 1)$ est vraie.

- Conclusion : pour tout $n in NN^*, S'_n = (2^n - (-1)^n)/3 + 1$, par le principe de récurrence.

#align(center + bottom)[*Merci pour la lecture de ce devoir !*]

#align(center + bottom)[
L'ensemble de nos devoirs maison, fichiers PDF et codes sont disponibles sur : \ #link("https://github.com/andreim42/DMs-Maths-LLG")
]

]