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
- Nenhum dos estudos analisados compara representações estatisticamente
- _Por que importa:_ quem faz jogo ou simulação escolhe representação e
  algoritmo juntos, e faltava evidência para isso
- Dang: voxels 3D · Kapi: grades 2D

- _Transição:_ antes dos grafos, os algoritmos e o terreno

#bloco[Fundamentação][\~4 min]

#s[5][Algoritmos]
- Diferença está só em $f(n)$
- A\*: ótimo com $h$ consistente · WA\*: $w$ = 1,5, custo ≤ 1,5·ótimo
- GBFS: só $h$, rápido, sem garantia
- Heurística euclidiana 3D: peso da aresta é distância euclidiana → nunca superestima

#s[6][Mapa de altura e Perlin]
- Matriz $[0; 1]$ × altura $H$ · pixel → vértice (*só nas grades*)
- Malhas: volume de voxels → Marching Cubes (seção 2.3.1 faz a ressalva)
- Perlin: ruído gradiente, contínuo, relevo natural

#s[6][Oitavas]
- Cada oitava: mais frequência, menos amplitude
- Soma = terreno · 6 oitavas em todos os testes

#s[7][Lacunaridade · persistência · onda]
- Lac.: quanto a frequência sobe → detalhe fino, irregular
- Pers.: quanto a amplitude cai → alta = áspero
- Onda: tamanho da 1ª oitava → menor = feições menores

#s[7][Voxels e Marching Cubes]
- Grades: o mapa de altura já basta
- Vértices e dual precisam de malha → colunas preenchidas com voxels
- MC: 8 cantos de cada célula → quais triângulos colocar
- _Se perguntarem Transvoxel:_ só as células regulares (= casos do MC); uma
  única resolução, sem células de transição

#s[8][Representações]
- 2.5D: altura contínua, 8 vizinhos, sem cavidades
- Voxel: altura inteira, 4 vizinhos
- Vértices: malha do Marching Cubes · dual: triângulo → vértice (navmesh), \~2× vértices
- Peso = distância 3D · nada removido por transitabilidade

- _Transição:_ com as quatro representações, como foram comparadas?

#bloco[Implementação e metodologia][\~4 min]

#s[9][Pipeline]
- Semente → mapa → duas grades direto
- Malhas: mapa → volume de voxels → Marching Cubes → vértices/dual
- Consulta → vértice mais próximo · 4 algoritmos no mesmo grafo
- Construção do grafo fora do tempo medido

#s[9][Implementação]
- Já existiam: Graph (Estruturas de Dados 2) e IFCG (Computação Gráfica)
- Do TCC: gerador, representações, buscas, lwGraph, TaskMaster, coleta
- Imagem: mesmo terreno, 4 caminhos; visualizador não participa da coleta

#s[10][Variáveis e níveis]
- 4 × 4 × 4 · um parâmetro por vez
- 50 terrenos/nível, os mesmos nas 4 representações
- 2 consultas: diagonais, canto a canto · $H$ = dimensão
- Custo relativo = custo ÷ Dijkstra (ótimo)

#s[11][Protocolo estatístico]
- Unidade = terreno · *ln* das métricas: efeitos multiplicativos
- Nível entre terrenos; algoritmo e representação dentro
- Tukey: quem difere de quem · $eta^2_p$: tamanho do efeito (0 a 1)

- _Transição:_ com esse protocolo, o que apareceu?

#bloco[Resultados][\~8 min]

#s[12][Tempo de busca]
- Como ler: painel = algoritmo, linha = representação, *eixo log*
- GBFS \~2 ms vs. Dijkstra centenas de ms
- Dual mais lento (\~2× vértices) · ordem da média igual nos 4 testes
- *Cada painel tem seu próprio eixo*: não comparar alturas entre painéis
- Ordem das representações é da *média*
- Dijkstra e A\*: 2.5D mais lenta que voxel (hipótese: 2× arestas)
- WA\*: 2.5D mais rápida; vértices também passa a voxel

#s[13][A\* × Dijkstra]
- Tudo é A\* ÷ Dijkstra no mesmo terreno
- 2.5D: 35–42% menos expansões, *mesmo tempo*
- Voxel: \~3% (não signif.), 22–26% *mais lento*
- Vértices: A\* 3–7% mais rápido · dual: 2–5% mais lento
- Coluna p: só das *expansões*
- Inicialização < 0,5%: não explica
- Hipótese: custo por vértice ($h$ + lista aberta 2×) → A1

#s[14][Custo relativo]
- 1 = ótimo (Dijkstra)
- Só comparável *dentro* da mesma representação
- WA\* 3–4% acima (bem abaixo do limite de 50%)
- GBFS 18–28% acima

#s[15][Efeito do terreno]
- Razão = maior nível ÷ menor nível
- Mais detalhe → mais tempo · persistência: 4×
- Onda maior → relevo suave → 0,41
- Escala: tempo ×2,81, custo sem diferença significativa (p = 0,059)

- _Transição:_ isso é a média, que esconde diferenças entre combinações

#s[16][Depende da combinação]
- *Eixo log!*
- WA\*: 39,9× na 2.5D vs. 2,4× na voxel
- $eta^2_p$ = 0,915: efeito do terreno muda com a representação
- GBFS: custo cresce 1,34–1,63× com a persistência
- Causa na 2.5D: não investigada

#s[17][Recomendações]
- Depende da prioridade
- WA\* com persistência 0,7: 128 ms na 2.5D, acima dos 98 ms do Dijkstra na voxel
- Tempo → GBFS + 2.5D (custo +18–28%)
- Ótimo e menos memória → Dijkstra + voxel
- Equilíbrio → WA\* + 2.5D (pico maior)
- Vértices/dual não lideram nada aqui (sem cavidades) · dual: 3,3–14,9 s de construção → A5

- _Transição:_ voltando à pergunta de pesquisa

#bloco[Conclusão][\~3 min]

#s[18][Conclusão]
- Nas condições testadas, sim: os dois influenciam, *conforme o algoritmo*
- Responde em parte: as causas ficam como hipótese
- Nenhuma combinação vence tudo · A\* sem ganho de tempo na média
- Persistência: maior efeito *nas faixas testadas*
- Objetivos cumpridos
- _Fechar:_ contribui com pesquisa (metodologia reproduzível) e integra
  grafos, computação gráfica, estruturas de dados, IA, concorrência e
  estatística

#s[19][Limitações e futuros]
- Resíduos não normais → p com cautela (A2)
- WA\* só $w$ = 1,5 · só Perlin, uma máquina
- Consultas canto a canto · construção só descritiva
- Estrutura e geometria misturadas: cada representação traz o seu tamanho e
  a sua geometria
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

#bloco[Frases para treinar][falar em voz alta]

#let f(pergunta, resposta) = block(above: 0.8em, below: 0.3em, breakable: false)[
  #text(weight: "bold", fill: verde, pergunta) \
  #emph[“#resposta”]
]

#f[Por que log?][Um terreno mais difícil não soma 10 ms, ele multiplica o
tempo. E quanto maior o tempo, maior a variação. O log transforma
multiplicação em soma, que é como a ANOVA trabalha, e deixa a variação mais
parecida entre os grupos. Por isso os resultados são razões, como 4 vezes.]

_Cuidado:_ a transformação log foi nos *dados*, antes da ANOVA; o eixo log é
só *visual*. Dizer "adequada", não "necessária".

#f[Log de quê?][Logaritmo natural de cada métrica, por terreno. A ANOVA
roda nele e eu converto de volta: daí médias geométricas e razões. O eixo
log dos gráficos é só visual.]

#f[Por que ANOVA?][Para saber se as diferenças entre as médias são maiores do
que se esperaria do acaso, testando os fatores e as combinações deles juntos.]

#f[Por que _split-plot_?][Cada nível tem seus 50 terrenos, mas as 16
combinações rodam no mesmo terreno. Como essas medidas não são independentes,
o modelo separa o erro entre terrenos do erro dentro do terreno.]

#f[Por que Greenhouse-Geisser?][As medidas no mesmo terreno não são
independentes; sem esfericidade, o teste acha efeito demais. A correção reduz
os graus de liberdade. Apliquei sempre: quando não precisa, não muda nada.]

#f[Por que Tukey?][A ANOVA diz que alguém difere. O Tukey diz quem,
controlando os falsos positivos de comparar muitos pares.]

#f[Por que $eta^2_p$?][O p diz se há evidência de efeito. O $eta^2_p$ diz o
tamanho dele, sem contar a variação dos outros fatores.]

#f[Por que média geométrica?][É a média no log, convertida de volta. Combina
com razões e é menos puxada por valores extremos.]

#f[Por que o terreno é a unidade?][As duas consultas do mesmo terreno não são
amostras independentes. Contar cada uma inflaria o n.]

#f[Gráfico do slide 12][Cada painel é um algoritmo e cada linha, uma
representação. O tempo está em escala log, e cada painel tem seu eixo, então
não comparem alturas entre painéis. Todas as linhas sobem: escala maior, mais
tempo. O dual fica no topo. Mas a ordem das demais muda: no Dijkstra e no A\*,
a voxel é a mais rápida. No WA\*, é a 2.5D.]

#f[Gráfico do slide 16][Em log, a inclinação mostra por quanto o tempo
multiplica. Linhas paralelas crescem na mesma proporção. Olhem só o WA\*: a
2.5D sobe 39,9 vezes e a voxel, 2,4. As linhas se cruzam. Isso é interação: o
efeito da persistência depende da representação.]

#f[E o uso de IA?][Como declarei, usei IA na revisão e em trechos do texto,
nas tabelas, nas funções de aquisição e no tratamento estatístico. O estudo, o
software base e os experimentos são meus, e revisei o que foi gerado.]

#f[Se aprofundarem além disso][Essa dedução eu precisaria consultar, mas o
motivo da escolha foi...]

_Completar com o motivo, na frase correspondente acima._

#f[Vem da representação ou do número de vértices?][Não dá para separar, e
declarei isso como ameaça. Cada representação já traz o seu tamanho.]

#f[O custo relativo compara representações?][Não, só algoritmos dentro da
mesma representação, porque a referência é o Dijkstra no mesmo grafo.]

#f[O que é seu e o que já existia?][Graph e IFCG são bibliotecas minhas
anteriores. O gerador, as representações, as buscas instrumentadas, o lwGraph e
o TaskMaster são do TCC.]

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

#q[Qual log?]
Logaritmo *natural*. Por terreno, média do ln das duas consultas; ANOVA e
intervalos nessa escala; volta com $e^x$ (média geométrica e razões). A base
não importa: ln e log#sub[10] diferem por uma constante.

#q[Eixo log nos gráficos (12 e 16)]
Cada painel tem seu próprio eixo: o do GBFS vai até \~10 ms, o do Dijkstra
passa de 1.000 ms. Alturas iguais em painéis diferentes *não* são tempos
iguais. Dentro do painel, em escala linear, as grades ficariam coladas no
zero perto do dual. No eixo log, cada marca
*multiplica* (1; 10; 100; 1.000), não soma. É só *visual*: os valores
continuam em ms (o ln é nos dados, antes da estatística).
- Mesma distância vertical = mesma razão: 3 → 30 sobe o mesmo que 30 → 300.
- Inclinação = quanto o tempo *multiplica*, não quanto soma.
- Linhas paralelas = mesmo crescimento relativo; linhas que abrem ou se
  cruzam = interação (o efeito depende da combinação).
- Exemplo slide 16, WA\*: a linha da 2.5D sobe muito mais (3,2 → 128 ms,
  39,9×) que a da voxel (49 → 119 ms, 2,4×), embora termine um pouco acima dela.

#q[Média geométrica]
É a média feita no log e convertida de volta: $root(n, x_1 dots x_n)$.
Combina com razões e não é dominada por um valor extremo. Ex.: 1 e 100 →
aritmética 50,5; geométrica 10. Todos os valores da apresentação são
médias geométricas dos terrenos.

#q[Barras (intervalo de confiança de 95%)]
Faixa onde a média verdadeira provavelmente está. Barra curta = média
estimada com precisão; depende da variação entre os terrenos e de quantos
são (50). Nos gráficos elas quase não aparecem, exceto na WA\*.

#q[p-valor]
Responde: "essa diferença pode ser só acaso?". p < 0,05 → é
distinguível do acaso (significativa). *Não diz se o efeito é grande.*
Ex.: voxel, A\* expande \~3% menos, p = 0,10–0,23 → não dá para afirmar
que há diferença.

#q[$eta^2_p$ (eta-quadrado parcial)]
*Problema:* com 200 terrenos, até diferenças mínimas dão p < 0,05. *Solução:* $eta^2_p$ = variação do efeito ÷
(variação do efeito + do seu erro), de 0 (ruído) a 1 (só efeito). Vem
da própria ANOVA: usa as somas de quadrados (SS) da tabela, sem teste à parte
e sem efeito da correção de Greenhouse-Geisser. "Parcial":
ignora os outros fatores.
*No TCC:* nível × representação 0,915 → o efeito do terreno muda muito
com a representação.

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
*Problema:* as 16 combinações rodam no *mesmo terreno*, e a ANOVA supõe
*esfericidade*. *Esfericidade:* para cada par de níveis (ex.: 2.5D e voxel),
calcula-se a diferença em cada terreno; essas diferenças variam de terreno
para terreno. Esfericidade = essa variação é *igual para todos os pares*
(2.5D − voxel varia tanto quanto 2.5D − dual etc.). Se não vale, o F acha
efeito demais. *Solução:* multiplica os graus de liberdade por um $epsilon$
(1 = esfericidade; menor = violação), o que aumenta o p. Ex.: escala,
tempo: $epsilon$ = 0,40, gl 9 → 3,6, p 8·10#super[−8] → 0,0003.
*No TCC:* aplicada sempre; se não precisa, $epsilon approx 1$ e nada muda.

#q[Tukey]
A ANOVA diz "algum par difere"; o Tukey diz *quais*. Ele compara todos os
pares sem inflar a chance de falso positivo por fazer muitas comparações.
O p do slide 13 vem dele.

#q[Shapiro-Wilk]
Testa se os resíduos são normais; W perto de 1 = próximo da normal. Com
3.200 observações, rejeita até desvios pequenos (W = 0,86–0,99). Log e
desenho balanceado reduzem o impacto na ANOVA, mas os p são lidos com
cautela (A2).

#q[Razões dos slides 13 e 15]
- Slide 13: A\* ÷ Dijkstra no *mesmo terreno*; < 1 = A\* menor.
  Tempo 1,22 = A\* 22% mais lento.
- Slide 15: maior nível ÷ menor nível. 4,09 = quadruplica; 0,41 = cai
  para 41%.
- Custo relativo: custo ÷ custo do Dijkstra (ótimo). 1,228 = 22,8% mais
  caro.
