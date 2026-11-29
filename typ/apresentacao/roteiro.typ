// Roteiro de fala da apresentação: palavras-chave por slide (numeração
// exibida no canto do slide), não frases completas.

#set page(paper: "a4", margin: 1.6cm, columns: 2)
#set columns(gutter: 1cm)
#set text(font: ("IBM Plex Sans", "Arial"), size: 9.5pt, lang: "pt")
#set par(leading: 0.45em, spacing: 0.6em)
#set list(spacing: 0.45em, indent: 0pt)

#let verde = rgb("#1D6933")
#let s(n, titulo) = block(above: 0.9em, below: 0.35em,
  text(weight: "bold", fill: verde)[#n · #titulo])
#let bloco(t, tempo) = block(above: 1.2em, below: 0.4em,
  text(size: 10.5pt, weight: "bold")[#t #h(1fr) #text(fill: luma(110))[#tempo]])

#place(top, scope: "parent", float: true,
  text(size: 14pt, weight: "bold")[Roteiro da apresentação])

#bloco[Introdução][\~4 min]

#s[1][Busca de caminhos em 3D]
- Pathfinding: partida → objetivo; jogos e simulações em tempo real
- 2D: aresta custa 1 · 3D: altura muda o custo
- Representação + algoritmo → desempenho e qualidade

#s[2][Pergunta e contribuições]
- Ler a pergunta: *representação* e *características do terreno*
- Mesmos terrenos → 4 grafos → mesmos algoritmos
- Sementes registradas, ANOVA · código aberto (Graph, IFCG)

#s[3][Objetivos]
- Passar rápido: a lista é o caminho da implementação

#s[4][Trabalhos relacionados]
- Lacuna: cada estudo avalia *uma* representação
- Ninguém compara representações estatisticamente
- Dang: voxels 3D · Kapi: grades 2D

#bloco[Fundamentação][\~4 min]

#s[5][Algoritmos]
- Diferença está só em $f(n)$
- A\*: ótimo com $h$ consistente · WA\*: $w$ = 1,5, custo ≤ 1,5·ótimo
- GBFS: só $h$, rápido, sem garantia
- Heurística euclidiana 3D: peso da aresta é distância euclidiana → nunca superestima

#s[6][Mapa de altura e Perlin]
- Matriz $[0, 1]$ × altura $H$ · pixel → vértice
- Perlin: ruído gradiente, contínuo, relevo natural

#s[6][Oitavas]
- Cada oitava: mais frequência, menos amplitude
- Soma = terreno · 6 oitavas em todos os testes

#s[7][Lacunaridade · persistência · onda]
- Lac.: quanto a frequência sobe → detalhe fino, irregular
- Pers.: quanto a amplitude cai → alta = áspero
- Onda: tamanho da 1ª oitava → menor = feições menores

#s[8][Representações]
- 2.5D: altura contínua, 8 vizinhos, sem cavidades
- Voxel: altura inteira, 4 vizinhos
- Vértices: malha do Marching Cubes · dual: triângulo → vértice (navmesh), \~2× vértices
- Peso = distância 3D · nada removido por transitabilidade

#bloco[Implementação e metodologia][\~4 min]

#s[9][Pipeline]
- Semente → mapa → grades direto
- Malhas: volume de voxels → Marching Cubes → vértices/dual
- Consulta → vértice mais próximo · 4 algoritmos no mesmo grafo
- Construção do grafo fora do tempo medido

#s[10][Variáveis e níveis]
- 4 × 4 × 4 · um parâmetro por vez
- 50 terrenos/nível, os mesmos nas 4 representações
- 2 consultas: diagonais, canto a canto · $H$ = dimensão
- Custo relativo = custo ÷ Dijkstra (ótimo)

#s[11][Protocolo estatístico]
- Unidade = terreno · log: efeitos multiplicativos
- Nível entre terrenos; algoritmo e representação dentro
- Tukey: quem difere de quem · $eta^2_p$: tamanho do efeito (0 a 1)

#bloco[Resultados][\~8 min]

#s[12][Tempo de busca]
- Como ler: painel = algoritmo, linha = representação, *eixo log*
- GBFS \~2 ms vs. Dijkstra centenas de ms
- Dual mais lento (\~2× vértices) · ordem igual nos 4 testes
- Dijkstra: 2.5D mais lenta que voxel (2× arestas) · WA\*: o contrário

#s[13][A\* × Dijkstra]
- Tudo é A\* ÷ Dijkstra no mesmo terreno
- 2.5D: 35–42% menos expansões, *mesmo tempo*
- Voxel: \~3% (não signif.), 22–26% *mais lento*
- Inicialização < 0,5%: não explica
- Hipótese: custo por vértice ($h$ + lista aberta 2×) → A1

#s[14][Custo relativo]
- 1 = ótimo (Dijkstra)
- WA\* \~3% acima (bem abaixo do limite de 50%)
- GBFS 18–28% acima

#s[15][Efeito do terreno]
- Razão = maior nível ÷ menor nível
- Mais detalhe → mais tempo · persistência: 4×
- Onda maior → relevo suave → 0,41
- Escala: tempo ×2,81, custo não muda (p = 0,059)

#s[16][Depende da combinação]
- *Eixo log!*
- WA\*: 39,9× na 2.5D vs. 2,4× na voxel
- $eta^2_p$ = 0,915: efeito do terreno muda com a representação
- GBFS: custo cresce 1,34–1,63× com a persistência
- Causa na 2.5D: não investigada

#s[17][Recomendações]
- Depende da prioridade
- Tempo → GBFS + 2.5D (custo +18–28%)
- Ótimo e menos memória → Dijkstra + voxel
- Equilíbrio → WA\* + 2.5D (pico maior)
- Vértices/dual não lideram nada aqui (sem cavidades) · dual: 3,3–14,9 s de construção → A5

#bloco[Conclusão][\~3 min]

#s[18][Conclusão]
- Resposta: sim, os dois influenciam, *conforme o algoritmo*
- Nenhuma combinação vence tudo · A\* sem ganho de tempo
- Objetivos cumpridos

#s[19][Limitações e futuros]
- Resíduos não normais → p com cautela (A2)
- WA\* só $w$ = 1,5 · só Perlin, uma máquina
- Consultas canto a canto · construção só descritiva
- Futuro: terrenos reais, obstáculos dinâmicos, outros $w$

#colbreak()

#bloco[Perguntas → apêndice][]

#table(
  columns: (1fr, auto),
  stroke: none,
  inset: (x: 0pt, y: 3pt),
  [Por que o A\* não é mais rápido?], [A1],
  [Resíduos não normais: os resultados valem?], [A2],
  [Por que _split-plot_? Por que log?], [A3],
  [Como o tempo foi medido?], [A4],
  [Tamanho dos grafos · custo de construção], [A5],
  [Como o pixel vira vértice?], [A6],
  [Como a malha é extraída?], [A7],
  [Como as consultas são escolhidas?], [A8],
  [Como o grafo foi implementado?], [A9],
  [O que é o IFCG / TaskMaster?], [A10],
  [O TaskMaster funciona?], [A11],
  [Por que um motor gráfico próprio?], [A12],
  [Expansões por nível], [A13],
  [Pico da lista aberta por nível], [A14],
)

#bloco[Para entender a estatística][estudo, não ler]

#let q(t) = block(above: 0.8em, below: 0.3em,
  text(weight: "bold", fill: verde, t))

#q[Por que tudo em log?]
Tempos e contagens variam de forma *multiplicativa*: um terreno mais
difícil não soma 10 ms, ele multiplica o tempo. Também a variação cresce
com a média (Dijkstra varia em dezenas de ms, GBFS em décimos). O log
estabiliza essa variação e aproxima os resíduos da normal, que a ANOVA
pressupõe. Efeito colateral útil: no log, *diferença vira razão*. Por isso
os resultados aparecem como "2,81×", "A\* ÷ Dijkstra", e não como "+80 ms".

#q[Eixo log nos gráficos (12 e 16)]
O eixo vai de \~1 ms (GBFS) a \~2 000 ms (dual): em escala linear, GBFS e
as grades virariam uma linha colada no zero. No eixo log, cada marca
*multiplica* (1, 10, 100, 1 000), não soma.
- Mesma distância vertical = mesma razão: 3 → 30 sobe o mesmo que 30 → 300.
- Inclinação = quanto o tempo *multiplica*, não quanto soma.
- Linhas paralelas = mesmo crescimento relativo; linhas que abrem ou se
  cruzam = interação (o efeito depende da combinação).
- Exemplo slide 16, WA\*: a linha da 2.5D sobe muito mais (3 → 120 ms,
  39,9×) que a da voxel (45 → 110 ms, 2,4×), embora termine perto dela.

#q[Média geométrica]
É a média feita no log e convertida de volta: $root(n, x_1 dots x_n)$.
Combina com razões e não é dominada por um valor extremo. Ex.: 1 e 100 →
aritmética 50,5; geométrica 10. Todos os valores da apresentação são
médias geométricas dos terrenos.

#q[Barras (intervalo de confiança de 95%)]
Faixa onde a média verdadeira provavelmente está. Barra curta = pouca
variação entre os 50 terrenos daquele ponto. Nos gráficos elas quase não
aparecem: os resultados são estáveis.

#q[p-valor]
Responde: "essa diferença pode ser só acaso?". p < 0,05 → é
distinguível do acaso (significativa). *Não diz se o efeito é grande.*
Ex.: voxel, A\* expande \~3% menos, p = 0,10–0,23 → não dá para afirmar
que há diferença.

#q[$eta^2_p$ (eta-quadrado parcial)]
Diz *o tamanho* do efeito: fração da variação explicada por aquele fator,
desconsiderando os outros. Vai de 0 a 1. Persistência no tempo:
$eta^2_p$ = 0,951 → quase toda a variação entre níveis vem dela.
Interação nível × representação = 0,915 → o efeito do nível muda muito de
uma representação para outra.

#q[Interação]
"O efeito de A depende de B." Ex.: a persistência atrasa muito a WA\* na
2.5D e pouco na voxel. Nos gráficos log: linhas não paralelas.

#q[ANOVA _split-plot_]
Testa se os fatores mudam a média. Dois tipos de fator:
- *entre terrenos*: nível (cada nível tem seus 50 terrenos);
- *dentro do terreno*: algoritmo e representação (as 16 combinações rodam
  no mesmo terreno).

Comparar dentro do mesmo terreno tira da conta a diferença de um terreno
para outro, por isso as comparações entre algoritmos e representações são
tão precisas.

#q[Greenhouse-Geisser]
As medidas no mesmo terreno não são independentes; o teste supõe
"esfericidade" (variâncias iguais entre os pares de níveis). Se isso não
vale, o F aponta efeito com frequência demais. A correção reduz os graus
de liberdade, deixando o teste mais conservador. Foi aplicada sempre.

#q[Tukey]
A ANOVA diz "algum par difere"; o Tukey diz *quais*. Ele compara todos os
pares sem inflar a chance de falso positivo por fazer muitas comparações.
O p do slide 13 vem dele.

#q[Shapiro-Wilk]
Testa se os resíduos são normais; W perto de 1 = próximo da normal. Com
3 200 observações, rejeita até desvios pequenos (W = 0,86–0,99). Log e
desenho balanceado reduzem o impacto na ANOVA, mas os p são lidos com
cautela (A2).

#q[Razões dos slides 13 e 15]
- Slide 13: A\* ÷ Dijkstra no *mesmo terreno*; < 1 = A\* menor.
  Tempo 1,22 = A\* 22% mais lento.
- Slide 15: maior nível ÷ menor nível. 4,09 = quadruplica; 0,41 = cai
  para 41%.
- Custo relativo: custo ÷ custo do Dijkstra (ótimo). 1,228 = 22,8% mais
  caro.
