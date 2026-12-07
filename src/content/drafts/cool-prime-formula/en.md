## Informal Heuristic

Among the natural numbers, half will be divisible by
`2`. Of the other half, one third will be divisible by
`3`. Of what remains, one fifth will be divisible by
`5`, and so on. If we add all primes, we should cover
`100%` of the natural numbers.

<figure>
1 = 1/2 + (1 - 1/2)(1/3 + (1 - 1/3)(1/5<br>
+ (1 - 1/5)(1/7 + (1 - 1/7)(...))))
</figure>

We can manipulate this algebraically:

<figure>
0 = (-1 + 1/2) + (1 - 1/2)(1/3 + (1 - 1/3)(1/5<br>
+ (1 - 1/5)(1/7 + (1 - 1/7)(...))))<br><br>
0 = (1 - 1/2)((-1 + 1/3) + (1 - 1/3)(1/5<br>
+ (1 - 1/5)(1/7 + (1 - 1/7)(...))))<br><br>
0 = (1 - 1/2)(1 - 1/3)(1 - 1/5)((-1 + 1/7) + ...)<br><br>
0 = ∏<sub>p_i prime</sub> (1 - 1/p_i)
</figure>

We also observe that, if

<figure>
∏ (1 - 1/a_n) = 0, with a_n &gt; 1 for every n,
</figure>

then

<figure>
∑ 1/a_n -> +∞
</figure>

(a known result). Therefore we are also proving that

<figure>
∑ 1/p_i -> +∞.
</figure>

<aside>
Note: proving this heuristic formally may require formal results so
strong that they completely remove the interest of these
observations.
</aside>
