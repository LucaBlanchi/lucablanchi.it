## Euristica informale

Tra i numeri naturali, metà saranno divisibili per `2`.
Dell'altra metà, un terzo sarà divisibile per `3`. Dei
rimanenti, un quinto sarà divisibile per `5`, e così via.
Aggiungendo tutti i numeri primi, dovremmo ottenere il
`100%` dei numeri naturali.

<figure>
1 = 1/2 + (1 - 1/2)(1/3 + (1 - 1/3)(1/5<br>
+ (1 - 1/5)(1/7 + (1 - 1/7)(...))))
</figure>

Possiamo manipolare algebricamente:

<figure>
0 = (-1 + 1/2) + (1 - 1/2)(1/3 + (1 - 1/3)(1/5<br>
+ (1 - 1/5)(1/7 + (1 - 1/7)(...))))<br><br>
0 = (1 - 1/2)((-1 + 1/3) + (1 - 1/3)(1/5<br>
+ (1 - 1/5)(1/7 + (1 - 1/7)(...))))<br><br>
0 = (1 - 1/2)(1 - 1/3)(1 - 1/5)((-1 + 1/7) + ...)<br><br>
0 = ∏<sub>p_i primo</sub> (1 - 1/p_i)
</figure>

Osserviamo inoltre che, se

<figure>
∏ (1 - 1/a_n) = 0, con a_n &gt; 1 per ogni n,
</figure>

allora

<figure>
∑ 1/a_n -> +∞
</figure>

(risultato noto). Dunque stiamo anche dimostrando che

<figure>
∑ 1/p_i -> +∞.
</figure>

<aside>
Nota: dimostrare formalmente questa euristica potrebbe richiedere
risultati formali tali da annullare completamente l'interesse verso
queste osservazioni.
</aside>
