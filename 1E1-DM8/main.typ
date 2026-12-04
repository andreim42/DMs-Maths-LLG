#import "../templates/dm.typ": dm, olympiades, etapes-algo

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
Par évidence (ou magie, je ne sais pas trop), les entiers pair sont bleus et les entiers impairs sont rouges. $2016$ est donc bleu.

===
De même, si $n$ est pair, alors $x+n$ est de la même couleur que $x$, sinon, $x+n$ est de la couleur inverse.

===
$2016/2015=1+1/2015$ \
Or $2015$ est impair, donc rouge donc $1/2015$ l'est aussi. Donc $2016/2015$ est bleu.

$4/13 = 1/(13/4)=1/(3+1/4)$\
$4$ est pair, donc bleu, donc $3+1/4$ est rouge et $1/(3+1/4)$ aussi. Donc $4/13$ est rouge.

===
Les deux règles sont fausses. \
Contre-exemple:

- $3/2=1+1/2$ \
$2$ est pair donc bleu, donc $3/2$ est rouge.

Or $3/2+3/2 = 6/2 = 3$\
Or $3$ est impair, donc $3$ est rouge.

La règle "La somme de deux nombres rouges est un nombre bleu" est fausse.

- $2$ est pair donc bleu.

Or $2+2=4$ #emoji.face.shock \
Or 4 est pair, donc bleu. 

La règle "La somme de deux nombres bleus est un nombre rouge" est fausse.

===

$235/68=3+1/(2+1/(5+1/6))$ \
$6$ et $2$ sont pairs donc bleus. \
$5$ et $3$ sont impairs donc rouges. \
Donc $5+1/6$ est rouge. \
Donc $2+1/(5+1/6)$ est rouge. \
Donc $3+1/(2+1/(5+1/6))$ est bleu. \
Donc $235/68$ est bleu.

===
#etapes-algo(
  columns: (auto, 1.5cm, 1.5cm, 1.5cm, 1.5cm),
  
  [*Étape*], [*$a$*], [*$b$*], [*$c$*], [*$q$*],
  
  [Initialisation], [$235$], [$68$], [$0$], [$-$], 
  [Itération n°1], [$68$], [$31$], [$3$], [$3$], 
  [Itération n°2], [$31$], [$6$], [$5$], [$2$],  
  [Itération n°3], [$6$], [$1$], [$10$], [$5$], 
  [Itération n°4], [$1$], [$0$], [$10$], [$6$],  
)
_(Note: La colonne *$r$* n'est pas incluse car elle est égale à *$b$*)_

L'algorithme calcule à chaque fois le quotient de la division euclidienne de *$a$* et *$b$*.
Il inverse ensuite la fraction : *$a$* prend la valeur de *$b$* et *$b$* prend la valeur du reste, de manière à avoir toujours une fraction supérieure à $1$.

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
&= 1/(1+1/(5+1/(1+1/(1+1/(129/16))))) \
&= 1/(1+1/(5+1/(1+1/(1+1/(8+1/16))))) \
$
La somme des quotients de chaque division nous donne $1+5+1+1+8+16=32$. Or $32$ est pair, donc $1515/1789$ est bleu. (Marignan divisé par la Révolution française donne du bleu.)
= #olympiades #h(0.5em) Intercaler la somme

===

===

===

====

====

===

===

====

====

====

===

====

====

====

====


]
