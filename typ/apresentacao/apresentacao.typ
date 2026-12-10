// Apresentação do TCC — conversão do Google Slides (16:9, 720 × 405 pt).
// Posições e tamanhos convertidos de EMU para pt (1 pt = 12700 EMU).
// O conteúdo segue a monografia (../tcc/tcc.typ).

#let verde-texto = rgb("#0B0F0D")
#let verde = rgb("#1D6933")
#let cinza = rgb("#3A3F3C")
#let branco = rgb("#F2F5F3")
#let verde-claro = rgb("#E6EEE8")
#let zebra = rgb("#CFE0D4")
#let fonte = ("IBM Plex Sans", "Arial")

#set page(width: 720pt, height: 405pt, margin: 0pt)
#set text(font: fonte, lang: "pt", region: "br", fill: verde-texto)
#set par(leading: 0.4em, spacing: 0.4em)
#show raw: set text(size: 15pt)

// Contadores: slides principais (exibidos como "atual/total") e apêndices
// (exibidos como "A1", "A2", ..., fora do total).
#let contador = counter("slide")
#let contador-apx = counter("apendice")
#let canto(corpo) = place(
  top + left, dx: 667.1pt, dy: 367.2pt,
  box(width: 43.2pt, height: 31pt, align(right + horizon,
    text(size: 14pt, corpo))),
)
#let numero = context canto[#contador.display()/#contador.final().first()]
#let numero-apx = context canto[A#contador-apx.display()]

// Slide de conteúdo: faixa com o fundo de grafos (recorte vertical
// 63,84 % – 81,00 % da imagem), título, corpo e nota de rodapé opcional.
// contado: false — slide fora da numeração (sem número e fora do total).
// apendice: true — slide de apêndice, com numeração própria.
#let slide(titulo, nota: none, continua: false, contado: true,
  apendice: false, corpo) = {
  pagebreak(weak: true)
  if apendice { contador-apx.step() }
  else if contado and not continua { contador.step() }
  place(top + left, box(width: 720pt, height: 69.5pt, clip: true,
    place(top + left, dy: -0.63842 * 405pt,
      image("images/grafos.svg", width: 720pt, height: 405pt))))
  place(top + left, dx: 93.9pt, dy: 5.3pt, box(
    width: 532.1pt, height: 58.9pt,
    // Reduz a fonte quando o título não cabe em uma linha.
    align(center + horizon, context {
      let t(s) = text(size: s, weight: "bold", fill: branco, titulo)
      if measure(t(30pt)).width > 532.1pt { t(24pt) } else { t(30pt) }
    }),
  ))
  // Corpo centralizado verticalmente na área branca entre o cabeçalho e a
  // nota de rodapé (ou o fim do slide, quando não há nota).
  let fim = if nota != none { 369.3pt } else { 405pt }
  place(top + left, dx: 36pt, dy: 69.5pt,
    box(width: 648pt, height: fim - 69.5pt, inset: (y: 14pt), align(horizon, {
      set text(size: 20pt)
      set par(spacing: 14pt)
      set list(spacing: 14pt)
      set enum(spacing: 12pt)
      corpo
    })))
  if nota != none {
    place(top + left, dx: 36pt, dy: 369.3pt, box(
      width: 648pt, height: 26.7pt,
      align(center + horizon, text(size: 14pt, fill: cinza, nota)),
    ))
  }
  if apendice { numero-apx } else if contado { numero }
}

// Legenda de figura.
#let legenda(corpo) = align(center, text(size: 16pt, fill: cinza, corpo))

// Tabela com cabeçalho na cor da faixa.
#let tabela(tamanho: 16pt, ..args) = {
  set text(size: tamanho)
  set par(justify: false)
  table(
    stroke: none,
    inset: (x: 10pt, y: 6pt),
    fill: (_, y) => if y == 0 { verde } else if calc.even(y) { zebra },
    ..args,
  )
}
#let cab(corpo) = text(weight: "bold", fill: branco, corpo)
// Subtítulo de coluna ou bloco.
#let sub(corpo) = text(weight: "bold", fill: verde, corpo)
// Valor do nível em linha menor, abaixo do número.
#let nv(corpo) = text(size: 14pt, fill: cinza, corpo)

// Caixa de esquema (protocolo, modelo).
#let caixa(largura: 190pt, corpo) = box(
  width: largura, stroke: 2pt + verde, radius: 8pt, inset: 12pt,
  align(center + horizon, corpo))
#let seta = text(size: 28pt, fill: verde, sym.arrow.r)

// Imagem com legenda curta abaixo.
#let fig(caminho, cap, ..args) = align(center, stack(
  spacing: 6pt, image(caminho, ..args), text(size: 16pt, fill: cinza, cap)))
// Ruído com borda, para as áreas claras não se misturarem ao fundo.
#let fig-ruido(caminho, cap, width: 250pt) = align(center, stack(
  spacing: 6pt, box(stroke: 1pt + verde-texto, image(caminho, width: width)),
  text(size: 16pt, fill: cinza, cap)))

// ---------------------------------------------------------------- Capa ---
// A capa não conta nem exibe número.
#let capa() = {
  pagebreak(weak: true)

  // Faixa com o fundo de grafos (recorte vertical 16,58 % – 51,27 % da imagem).
  let faixa-h = 143.3pt
  place(top + left, dx: 25.2pt, dy: 28.2pt, box(
    width: 669.6pt, height: faixa-h, radius: 23.9pt, clip: true,
    place(top + left, dy: -0.1658 * faixa-h / 0.3469,
      image("images/grafos.svg", width: 669.6pt,
        height: faixa-h / 0.3469, fit: "stretch")),
  ))

  // Título e subtítulo.
  place(top + left, dx: 50pt, dy: 28.2pt, box(
    width: 620pt, height: 143.3pt,
    align(center + horizon)[
      #text(size: 20pt, weight: "bold", fill: branco)[
        Representações e características de terrenos tridimensionais \
        e seu impacto no desempenho de algoritmos \ de busca de caminhos
      ]
      #v(10pt)
      #text(size: 16pt, fill: branco)[Uma análise comparativa e estatística]
    ],
  ))

  // Autoria e instituição.
  place(top + left, dx: 125.4pt, dy: 195.7pt, box(
    width: 469.2pt, inset: 7.2pt,
    align(center)[
      #text(size: 20pt)[André Vitor Bastos de Macêdo] \
      #text(size: 20pt)[Orientador: Prof. Dr. Paulo César Rodacki Gomes]
      #v(20pt)
      #text(size: 16pt, style: "italic")[Instituto Federal Catarinense] \
      #text(size: 16pt, style: "italic")[Campus Blumenau]
      #v(16pt)
      #text(size: 18pt)[2026]
    ],
  ))

  // Logo do IFC.
  place(top + left, dx: 516.8pt, dy: 326.7pt,
    image("images/logo-ifc.png", width: 177.2pt, height: 58.9pt))
}

#capa()

// ------------------------------------------------------------- Sumário ---
#slide(contado: false)[Sumário][
  #place(top + left, dx: 97.8pt, dy: 40.4pt, box(width: 452.5pt, {
    set text(size: 24pt)
    set par(spacing: 18pt)
    for (n, item) in (
      ("01", [Introdução e objetivos]),
      ("02", [Fundamentação teórica]),
      ("03", [Implementação e metodologia]),
      ("04", [Resultados e discussões]),
      ("05", [Conclusão]),
    ) {
      // Número em branco sobre fundo verde, como no modelo antigo.
      par[#box(fill: verde, radius: 4pt, inset: (x: 8pt, y: 5pt),
        outset: (y: 1pt), text(weight: "bold", fill: branco, n))#h(24pt)#item]
    }
  }))
]

// ============================================================ Introdução ===

#slide[Busca de caminhos em espaços 3D][
  #set list(spacing: 8pt)
  - Encontrar um caminho entre partida e objetivo #cite(<russell_norvig>)
  - Essencial em jogos e simulações #cite(<pathfinding_game_dev>)
  - 2D: custo uniforme; 3D: custo depende da altura

  // Figuras sem a margem branca e com os rótulos "1" e "?" reforçados. Os
  // arquivos originais não mudam: o ajuste é aplicado na exibição.
  #let rotulo = regex("fill:#d40000;stroke:none\"")
  #let svg-2d = read("images/2d.svg").replace(rotulo,
    "fill:#d40000;stroke:#d40000;stroke-width:0.7;font-weight:bold\"")
  // Sem contorno no "?", para o ponto não grudar na curva.
  #let svg-3d = read("images/3d.svg").replace(rotulo,
    "fill:#d40000;stroke:none;font-weight:bold;font-size:12.5px\"")
  // Afasta cada "?" da sua aresta.
  #for (de, para) in (
    ("684.46393", "680.5"), ("438.65668", "436.5"),
    ("712.67889", "708.7"), ("410.71136", "408.5"),
    ("755.1983", "752.5"), ("383.02057", "379.5"),
    ("817.2132", "817.5"), ("376.38934", "372.5"),
  ) { svg-3d = svg-3d.replace("\"" + de + "\"", "\"" + para + "\"") }
  #let grafo(svg, lado, altura) = box(
    width: lado, height: altura, clip: true,
    place(center + horizon, image(bytes(svg), format: "svg", width: lado)))
  #grid(
    columns: (auto, 1fr),
    align: center + horizon,
    grafo(svg-2d, 232pt, 204pt),
    grafo(svg-3d, 345pt, 214pt),
  )
]

#slide[Pergunta de pesquisa e contribuições][
  #align(center, block(width: 90%, text(size: 20pt, style: "italic")[
    "Qual é a influência da *representação navegável* de um terreno 3D e das
    *características do terreno* no desempenho e na qualidade da busca de
    algoritmos clássicos de busca?"
  ]))
  #v(20pt)
  #sub[Contribuições]
  + Comparação de quatro representações navegáveis
  + Metodologia reprodutível, com análise estatística
  + Implementação de código aberto
]

#slide[Objetivos][
  #sub[Objetivo geral]

  Comparar estatisticamente algoritmos clássicos de _pathfinding_ em
  diferentes representações de terrenos 3D.

  #v(12pt)
  #sub[Objetivos específicos]
  + Biblioteca de grafos e quatro algoritmos
  + Gerador procedural por ruído de Perlin
  + Quatro representações navegáveis
  + Visualizador 3D concorrente
  + Coleta e análise estatística automatizadas
]

#slide[Trabalhos relacionados][
  #tabela(
    columns: (auto, 1fr, 1fr, 1fr),
    align: left + horizon,
    cab[Critério], cab[Este trabalho],
    cab[Dang #cite(<dang2025adapting>)],
    cab[Kapi et al. #cite(<Kapi2022>)],
    [Espaço], [Terrenos 3D (Perlin)], [Ambientes 3D em _voxels_],
    [Grades 2D planas],
    [Representações], [Grade 2.5D, voxelizada, vértices e dual],
    [Grade de _voxels_], [Grade 2D],
    [Algoritmos], [Dijkstra, A\*, WA\* e GBFS], [Dijkstra e A\*],
    [A\*, JPS e Theta\*],
    [Métricas], [Tempo, expansões, pico da lista aberta e custo],
    [Tempo e memória], [Tempo e expansões],
    [Compara \ representações], [Sim, com ANOVA], [Não], [Não],
  )
]

// ================================================ Fundamentação teórica ===

#slide[Algoritmos de busca de caminhos][
  #tabela(
    columns: (auto, auto, 1fr),
    align: (left + horizon, center + horizon, left + horizon),
    cab[Algoritmo], cab[Função de avaliação], cab[Caminho ótimo],
    [Dijkstra #cite(<dijkstra1959note>)], $f(n) = g(n)$, [Sim],
    [A\* #cite(<astar>)], $f(n) = g(n) + h(n)$, [Sim, com $h$ consistente],
    [Weighted A\* #cite(<pohl1970heuristic>)], $f(n) = g(n) + w dot h(n)$,
    [Não: custo $<= w dot C^*$ ($w$ = 1,5)],
    [GBFS #cite(<russell_norvig>)], $f(n) = h(n)$, [Não],
  )
  #v(14pt)
  #grid(
    columns: (auto, 1fr),
    column-gutter: 12pt,
    row-gutter: 10pt,
    $g(n)$, [custo acumulado até $n$],
    $h(n)$, [distância euclidiana 3D até o objetivo],
    $w$, [peso da heurística],
  )
]

#slide[Mapa de altura e ruído de Perlin][
  #grid(
    columns: (1fr, 250pt),
    column-gutter: 24pt,
    align: horizon,
    [
      - Nas grades, o pixel $(i, j)$ vira o vértice $(i, e(i, j), j)$
      - Ruído de Perlin: relevo contínuo e suave #cite(<perlin1985image>)
      - Soma de $N$ oitavas #cite(<patel_terrain_noise>)
      #v(6pt)
      $ f_i = f dot l^i, quad a_i = a_0 dot p^i $
      $ R(x, y) = sum_(i=0)^(N-1) a_i dot "ruído"(x dot f_i, y dot f_i) $
    ],
    fig-ruido("images/oitavas.png", [Mapa de altura (500 × 500 px)],
      width: 250pt),
  )
]

#slide(continua: true)[Oitavas do ruído][
  #grid(
    columns: (auto, auto, 1fr),
    column-gutter: 16pt,
    align: center + horizon,
    grid(
      columns: 3,
      column-gutter: 8pt,
      row-gutter: 12pt,
      ..range(1, 7).map(i => fig-ruido("images/oitavas/octave_" + str(i) + ".png",
        $i = #(i - 1)$, width: 115pt)),
    ),
    text(size: 36pt, fill: verde, weight: "bold")[=],
    fig-ruido("images/oitavas.png", [Soma das seis oitavas], width: 225pt),
  )
]

// Parâmetro de geração: valor baixo e alto lado a lado.
#let parametro(a, ca, b, cb) = grid(
  columns: (1fr, 1fr),
  column-gutter: 24pt,
  fig-ruido(a, ca, width: 276pt),
  fig-ruido(b, cb, width: 276pt),
)

#slide[Parâmetros de geração: lacunaridade][
  #parametro("images/lac_baixa.png", [$l$ = 1,5],
    "images/lac_alta.png", [$l$ = 2,25])
]

#slide(continua: true)[Parâmetros de geração: persistência][
  #parametro("images/pers_baixa.png", [$p$ = 0,3],
    "images/pers_alta.png", [$p$ = 0,7])
]

#slide(continua: true)[Parâmetros de geração: comprimento de onda][
  #parametro("images/freq_alta.png", [200 px],
    "images/freq_baixa.png", [500 px])
]

#slide(continua: true)[_Voxels_ e Marching Cubes][
  #grid(
    columns: (320pt, 1fr),
    column-gutter: 24pt,
    align: horizon,
    image("images/heightmap_to_mesh.png", width: 320pt),
    [
      - Cada coluna é preenchida até a altura arredondada
      - Cada célula: 8 cantos, cheios ou vazios
      - 256 casos: a tabela define os triângulos
        #cite(<lorensen_cline_marching_cubes>)
      - Malha usada pelos grafos de vértices e dual
    ],
  )
]

// Representação navegável: imagem, nome e tópicos.
#let rep(img, nome, corpo) = [
  #align(center, image(img, width: 300pt, height: 200pt, fit: "contain"))
  #v(8pt)
  #text(weight: "bold", fill: verde, nome)
  #v(6pt)
  #set list(spacing: 8pt)
  #corpo
]

#slide[Representações: mapa de altura][
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 24pt,
    align: top,
    rep("images/2_5d.png", [Grade 2.5D])[
      - Um vértice por pixel
      - Vizinhança de 8 direções
    ],
    rep("images/voxel.png", [Grade voxelizada])[
      - Altura arredondada, sem volume
      - Vizinhança de 4 direções
    ],
  )
]

#slide(continua: true)[Representações: malha poligonal][
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 24pt,
    align: top,
    rep("images/vertex.png", [Grafo de vértices])[
      - Vértices da malha
      - Arestas dos triângulos
    ],
    rep("images/dual.png", [Grafo dual])[
      - Um vértice por triângulo
      - Base das _navmeshes_ #cite(<snook_navmesh>)
    ],
  )
]

// ======================================== Implementação e metodologia ===

#slide[Pipeline experimental][
  // Avança sobre as margens para ampliar o diagrama.
  #pad(x: -28pt, image("images/pipeline_hor.svg", width: 100%))
]

#slide(continua: true)[Implementação][
  #grid(
    columns: (320pt, 1fr),
    column-gutter: 24pt,
    align: horizon,
    fig("images/cena.png", [Dijkstra (vermelho), A\* (azul), \
      GBFS (verde) e WA\* (roxo)], width: 300pt),
    [
      #sub[Bibliotecas anteriores do autor]
      - Graph e IFCG

      #sub[Desenvolvido no TCC]
      - Gerador de terrenos
      - Quatro representações
      - Buscas instrumentadas
      - Estrutura leve `lwGraph<T>`
      - _TaskMaster_ (concorrência)
      - Coleta e análise
    ],
  )
]

#slide[Variáveis e níveis][
  *Fatores:* representação (4) × algoritmo (4) × nível (4)

  *Métricas:* tempo, vértices expandidos, pico da lista aberta e custo
  relativo
  #v(8pt)
  #tabela(
    columns: (auto, 1fr, 1fr),
    align: left + horizon,
    cab[Teste], cab[Níveis], cab[Fixos],
    [Escala], [500; 600; 700; 800], [$l$ = 2; $p$ = 0,5; $H$ e onda acompanham],
    [Lacunaridade], [1,5; 1,75; 2; 2,25], [$p$ = 0,5; onda 250],
    [Persistência], [0,3; 0,433; 0,567; 0,7], [$l$ = 2; onda 250],
    [Comp. de onda], [200; 275; 350; 500], [$l$ = 2; $p$ = 0,5],
  )
  #v(8pt)
  50 terrenos por nível • Lacunaridade limitada pelo Limite de Nyquist
]

#slide[Protocolo estatístico][
  #align(center)[
    Unidade experimental: o *terreno* · métricas em escala logarítmica
    #v(24pt)
    #grid(
      columns: (auto, auto, auto, auto, auto),
      column-gutter: 10pt,
      align: horizon,
      caixa[*ANOVA* \ _split-plot_ \ #text(size: 16pt)[Greenhouse-Geisser \
        $alpha$ = 0,05]],
      seta,
      caixa(largura: 150pt)[*Tukey* \ #text(size: 16pt)[comparações \
        _post hoc_]],
      seta,
      caixa(largura: 170pt)[*Efeito* \ #text(size: 16pt)[$eta^2_p$ e razão
        \ entre níveis]],
    )
    #v(24pt)
    Resíduos: teste de Shapiro-Wilk
  ]
]

// ============================================== Resultados e discussões ===

// Nota dos gráficos de resultados, no rodapé do slide.
#let nota-grafico = [Média geométrica dos terrenos; barras: intervalo de
  confiança de 95%.]

// Recorta uma faixa horizontal (y0–y1, em pixels) de uma figura de
// 2100 px de largura, exibida com a largura dada.
#let faixa(caminho, largura, y0, y1) = block(
  width: largura, height: (y1 - y0) / 2100 * largura, clip: true,
  place(top + left, dy: -y0 / 2100 * largura,
    image(caminho, width: largura, height: 1740 / 2100 * largura)))

// Metade de uma figura 2×2 de resultados: legenda + linha de cima
// (Dijkstra e A*) ou de baixo (Weighted A* e GBFS), ampliada.
#let metade(caminho, linha) = align(center, stack(
  faixa(caminho, 500pt, 0, 100),
  if linha == 1 { faixa(caminho, 500pt, 110, 895) }
  else { faixa(caminho, 500pt, 885, 1680) },
))

#slide(nota: nota-grafico)[Tempo de busca: Dijkstra e A\*][
  #metade("images/scale_tempo.png", 1)
  #v(6pt)
  #align(center, box(align(left)[
    - Teste de escala; voxelizada é a mais rápida nos dois
  ]))
]

#slide(continua: true, nota: nota-grafico)[Tempo de busca: Weighted A\* e GBFS][
  #metade("images/scale_tempo.png", 2)
  #v(6pt)
  #align(center, box(align(left)[
    - GBFS < WA\* < Dijkstra < A\*
    - Em média: 2.5D < voxelizada < vértices < dual
  ]))
]

#slide[A\* × Dijkstra][
  #tabela(
    columns: (auto, 1fr, auto, 1fr, 1fr),
    align: (left, right, right, right, right),
    inset: (x: 10pt, y: 9pt),
    cab[Representação], cab[Expansões \ (A\* ÷ Dijkstra)], cab[p das exp. \ (Tukey)],
    cab[Tempo \ (A\* ÷ Dijkstra)], cab[Inicialização \ (%)],
    [Grade 2.5D], [0,58–0,65], [< 0,001], [0,99–1,04], [0,28–0,29],
    [Grade voxelizada], [0,96–0,97], [0,10–0,23], [1,22–1,26], [0,36–0,46],
    [Grafo de vértices], [0,66–0,68], [< 0,001], [0,93–0,97], [0,30–0,35],
    [Grafo dual], [0,77–0,81], [< 0,001], [1,02–1,05], [0,35–0,39],
  )
  #v(6pt)
  #legenda[Faixas entre os quatro testes.]
]

#slide[Custo relativo][
  #tabela(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    inset: (x: 10pt, y: 10pt),
    cab[Algoritmo], cab[Escala], cab[Lacunaridade], cab[Persistência],
    cab[Comp. de onda],
    [Dijkstra e A\*], [1], [1], [1], [1],
    [Weighted A\*], [1,037], [1,034], [1,030], [1,036],
    [GBFS], [1,228], [1,204], [1,281], [1,179],
  )
  #v(6pt)
  #legenda[Custo do caminho ÷ custo do Dijkstra no mesmo par.
    Comparável só dentro da mesma representação.]
]

#slide[Efeito das características do terreno][
  #tabela(
    columns: (auto, 1fr, 1fr, 1fr, auto),
    align: (left, center, right, right, right),
    inset: (x: 10pt, y: 10pt),
    cab[Teste], cab[Níveis], cab[No menor \ nível (ms)],
    cab[No maior \ nível (ms)], cab[Maior ÷ \ menor],
    [Escala], [500 → 800], [46,1], [129,7], [2,81],
    [Lacunaridade], [1,5 → 2,25], [29,6], [65,9], [2,23],
    [Persistência], [0,3 → 0,7], [27,5], [112,5], [4,09],
    [Comp. de onda], [200 → 500], [58,6], [24,1], [0,41],
  )
  #v(6pt)
  #legenda[Tempo de busca; média geométrica de todos os algoritmos e representações.]
]

#slide(nota: nota-grafico)[O efeito do terreno depende da combinação][
  #metade("images/pers_tempo.png", 1)
  #v(6pt)
  #align(center, box(align(left)[
    - Teste de persistência; eixo do tempo em escala log
  ]))
]

#slide(continua: true, nota: nota-grafico)[O efeito do terreno depende da combinação][
  #metade("images/pers_tempo.png", 2)
  #v(6pt)
  #align(center, box(align(left)[
    - WA\*: 39,9× na 2.5D; 2,4× na voxelizada
  ]))
]

#slide[Recomendações][
  #tabela(
    columns: (auto, auto, 1fr),
    align: left + horizon,
    inset: (x: 10pt, y: 10pt),
    cab[Prioridade], cab[Combinação], cab[Ressalva],
    [Menor tempo], [GBFS + grade 2.5D], [Caminhos 18–28% mais caros (média das representações)],
    [Caminho ótimo e \ menor pico], [Dijkstra + grade voxelizada],
    [Ótimo em relação ao grafo voxelizado, não ao terreno],
    [Equilíbrio], [WA\* + grade 2.5D], [Custo 3–4% acima (média das representações); maior pico; perde a
    vantagem com persistência alta],
  )
]

// ============================================================ Conclusão ===

#slide[Conclusão][
  - Representação e terreno alteram o desempenho, conforme o algoritmo
  - Persistência: maior efeito no tempo, nas faixas testadas (4,09×)
  - Nenhuma combinação é a melhor em todos os critérios
  - A\* expande menos que o Dijkstra, sem ganho de tempo na média
  - GBFS é a mais rápida (custo +18–28%); WA\* é o meio-termo (+3–4%)
  - Objetivos cumpridos
]

#slide[Limitações e trabalhos futuros][
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 24pt,
    align: top,
    [
      #sub[Limitações]
      #v(6pt)
      - Resíduos não normais
      - WA\* só com $w$ = 1,5
      - Só ruído de Perlin, um computador
      - Só consultas de canto a canto
      - Estrutura e geometria não isoladas
      - Construção dos grafos fora da análise estatística
    ],
    [
      #sub[Trabalhos futuros]
      #v(6pt)
      - Terrenos reais
      - Obstáculos dinâmicos
      - Outros pesos da WA\*
      - Custo de construção na análise
    ],
  )
]

// Só as obras citadas nos slides, a partir do .bib da monografia.
#slide[Referências][
  #set text(size: 10.5pt)
  #set par(spacing: 6pt, leading: 0.3em, justify: false)
  #columns(2, gutter: 20pt, bibliography(
    "./referencias.bib",
    style: "ieee",
    title: none,
    full: false,
  ))
]

#capa()

// ============================================================ Apêndices ===
// Slides de reserva para perguntas da banca, depois da capa final.

#slide(apendice: true)[A\* × Dijkstra: custo por vértice][
  - Pico da lista aberta: A\* 3.094–4.180; Dijkstra 1.463–2.048
  - $h(n)$ calculada a cada vértice gerado (raiz quadrada)
  - Mais `push`/`pop` no _heap_ ($O(log n)$ cada)
  - Inicialização < 0,5% do tempo: não explica
  - Hipótese não isolada experimentalmente
]

#slide(apendice: true)[Normalidade dos resíduos (Shapiro-Wilk)][
  #let tab-w(titulo, ..linhas) = stack(spacing: 6pt,
    align(center, sub(titulo)),
    tabela(
      tamanho: 14pt,
      columns: (auto, 1fr, 1fr, 1fr, 1fr),
      align: (left, center, center, center, center),
      inset: (x: 6pt, y: 5pt),
      cab[W], cab[Tempo], cab[Exp.], cab[Pico], cab[Custo],
      ..linhas,
    ))
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 18pt,
    tab-w([Dentro do terreno],
      [Escala], [0,876], [0,940], [0,952], [0,969],
      [Lac.], [0,880], [0,911], [0,935], [0,988],
      [Pers.], [0,864], [0,901], [0,930], [0,981],
      [Onda], [0,870], [0,898], [0,925], [0,952],
    ),
    tab-w([Entre terrenos],
      [Escala], [0,988], [0,969], [0,988], [0,967],
      [Lac.], [0,996], [0,994], [0,986], [0,977],
      [Pers.], [0,989], [0,989], [0,976], [0,945],
      [Onda], [0,995], [0,996], [0,994], [0,923],
    ),
  )
  #legenda[Dentro: todos com p < 0,001 (n = 3.200; custo: 1.600). Entre
    (n = 200): negrito para p < 0,05.]
  #v(8pt)
  #set text(size: 18pt)
  - Com n grande, o teste rejeita até desvios pequenos
  - Log e desenho balanceado reduzem o impacto na ANOVA
    #cite(<montgomery2013design>)
  - Valores de p lidos com cautela
]

#slide(apendice: true)[Modelo _split-plot_][
  #align(center)[
    #caixa(largura: 300pt)[*Terreno* = unidade experimental]
    #v(16pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 24pt,
      caixa(largura: 290pt)[*Entre terrenos* \ #text(size: 17pt)[nível do
        parâmetro \ 4 níveis × 50 terrenos]],
      caixa(largura: 290pt)[*Dentro do terreno* \ #text(size: 17pt)[algoritmo
        × representação \ 16 medidas no mesmo terreno]],
    )
  ]
  #v(14pt)
  #set text(size: 18pt)
  - Cada medida: média dos logs das duas consultas
  - Log: diferenças viram razões entre médias geométricas
  - Efeitos dentro do terreno: correção de Greenhouse-Geisser
]

#slide(apendice: true)[Ambiente e medição][
  #set text(size: 18pt)
  #set list(spacing: 10pt)
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 24pt,
    align: top,
    [
      #sub[Ambiente]
      #v(6pt)
      - Intel Core i5-1235U, 15 GiB
      - Arch Linux em pendrive
      - GCC 16.2.1, _Release_, C++20
      - Governador `powersave`, turbo desligado
      - Busca fixada no núcleo 2 (`taskset`)
    ],
    [
      #sub[Medição]
      #v(6pt)
      - `std::chrono::steady_clock` só na busca
      - Uma execução de aquecimento
      - < 5 ms: repete até 5 ms; mediana
      - Blocos embaralhados; pausa de 60 s; CPU ≤ 45 °C
      - _Throttling_: bloco refeito (até 3×)
    ],
  )
]

#slide(apendice: true)[Tamanho e construção dos grafos][
  #tabela(
    columns: (auto, auto, 1fr, auto, 1fr),
    align: (left, right, right, right, right),
    cab[Representação], cab[|A|/|V|], cab[|V| (milhões)], cab[|V|/coluna],
    cab[Construção (s)],
    [Grade 2.5D], [4,00], [0,250–0,640], [1], [0,03–0,08],
    [Grade voxelizada], [2,00], [0,250–0,640], [1], [0,03–0,09],
    [Grafo de vértices], [3,00], [0,516–1,998], [2,1–6,5], [0,11–0,52],
    [Grafo dual], [1,50], [1,030–3,989], [4,1–12,9], [2,51–10,72],
    [Marching Cubes], [—], [—], [—], [0,79–4,18],
  )
  #v(10pt)
  #legenda[Faixas entre todos os testes e níveis. Busca no grafo dual: 106 a
    245 ms.]
]

#slide(apendice: true)[Do mapa de altura às grades][
  #fig("images/pixel_to_vertex.png", [Grades: cada pixel vira um vértice
    $(i, e(i, j), j)$], width: 620pt)
]

#slide(apendice: true)[Extração da malha][
  #grid(
    columns: (300pt, 1fr),
    column-gutter: 24pt,
    align: horizon,
    image("images/heightmap_to_mesh.png", width: 300pt),
    [
      #set text(size: 18pt)
      - Volume preenchido até a altura arredondada de cada coluna
      - Superfície por Marching Cubes
        #cite(<lorensen_cline_marching_cubes>)
      - Relevo íngreme ($H$ = 500): paredes verticais entre colunas
      - Mesma malha para os grafos de vértices e dual
    ],
  )
]

#slide(apendice: true)[Consultas e associação ao grafo][
  - Duas consultas por terreno: as diagonais, de canto a canto
  - Extremos associados ao vértice mais próximo (busca linear)
  - Mesmo par para os quatro algoritmos
  - Nenhuma aresta removida: sempre há caminho
  - Dijkstra expande > 99,4% do grafo (consulta de canto a canto)
]

#slide(apendice: true)[lwGraph\<T\>][
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 24pt,
    align: horizon,
    block(fill: verde-claro, radius: 8pt, inset: 14pt, width: 100%,
      ```cpp
      struct lwEdge {
          std::size_t target;
          double weight;
      };

      std::vector<T> vertices;
      std::vector<std::vector<lwEdge>>
          adjList;
      ```),
    [
      #set text(size: 18pt)
      - Vizinhos de cada vértice contíguos: localidade ao percorrê-los
      - Lista, não matriz: grafos esparsos (matriz: $"6,25" times 10^10$
        posições)
      - Não direcionado: `addEdge` nos dois sentidos
      - Busca recebe `const&`: leitura concorrente sem _lock_
    ],
  )
]

#slide(apendice: true)[IFCG e _TaskMaster_][
  #grid(
    columns: (340pt, 1fr),
    column-gutter: 20pt,
    align: horizon,
    image("images/taskmaster.svg", width: 340pt),
    [
      #set text(size: 18pt)
      - Motor próprio em C++ sobre OpenGL #cite(<ifcg_lib>)
      - _Pool_ de $N - 1$ `std::jthread`
      - Três filas de prioridade
      - OpenGL só na _thread_ principal
      - `runAsync`, `runOnMainThread`, `runAsyncThenMain`
    ],
  )
]

#slide(apendice: true)[Avaliação do _TaskMaster_][
  #tabela(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right, right),
    cab[Dimensão], cab[Tempo seq. (ms)], cab[FPS seq.], cab[Tempo par. (ms)],
    cab[FPS par.],
    [100 × 100], [25,6], [38,69], [49,8], [59,31],
    [500 × 500], [585,3], [1,71], [1.071,0], [59,25],
    [1.000 × 1.000], [2.295,0], [0,44], [3.897,5], [59,59],
  )
  #v(6pt)
  #legenda[Integrado ao motor, limite de 60 FPS. Geração do terreno, sem
    busca.]
  #v(10pt)
  #set text(size: 18pt)
  - Paralelo: a _thread_ principal não bloqueia
  - Cada terreno leva 1,7–1,9× mais no paralelo (causa não isolada)
  - Execução completa isolada: 250,3 s → 46,7 s (5,36×)
]

#slide(apendice: true)[Por que um motor gráfico próprio?][
  - Biblioteca do autor, já existente (disciplina de Computação Gráfica)
  - Mesmo C++ do grafo e da busca: sem conversão de dados
  - Controle da concorrência: geração nas trabalhadoras, GPU na principal
  - Não participa da coleta: métricas medidas sem o visualizador
]

#slide(apendice: true)[Vértices expandidos por nível][
  #tabela(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, auto, auto),
    align: (left, right, right, right, right, right, right),
    inset: (x: 8pt, y: 7pt),
    cab[Teste], cab[Nível 1], cab[Nível 2], cab[Nível 3], cab[Nível 4],
    cab[4/1], cab[$eta^2_p$],
    [Escala], [69.781 \ #nv[(500)]], [100.618 \ #nv[(600)]],
    [129.516 \ #nv[(700)]], [174.030 \ #nv[(800)]], [2,49], [0,828],
    [Lacunaridade], [47.145 \ #nv[(1,5)]], [56.213 \ #nv[(1,75)]],
    [70.756 \ #nv[(2)]], [99.115 \ #nv[(2,25)]], [2,10], [0,790],
    [Persistência], [43.945 \ #nv[(0,3)]], [57.721 \ #nv[(0,433)]],
    [92.691 \ #nv[(0,567)]], [167.002 \ #nv[(0,7)]], [3,80], [0,929],
    [Comp. de onda], [88.368 \ #nv[(200)]], [63.768 \ #nv[(275)]],
    [50.966 \ #nv[(350)]], [38.539 \ #nv[(500)]], [0,44], [0,840],
  )
  #v(6pt)
  #legenda[Todos com p < 0,001.]
]

#slide(apendice: true)[Pico da lista aberta por nível][
  #tabela(
    columns: (auto, 1fr, 1fr, 1fr, 1fr, auto, auto),
    align: (left, right, right, right, right, right, right),
    inset: (x: 8pt, y: 7pt),
    cab[Teste], cab[Nível 1], cab[Nível 2], cab[Nível 3], cab[Nível 4],
    cab[4/1], cab[$eta^2_p$],
    [Escala], [2.783 \ #nv[(500)]], [3.354 \ #nv[(600)]],
    [3.925 \ #nv[(700)]], [4.541 \ #nv[(800)]], [1,63], [0,976],
    [Lacunaridade], [2.361 \ #nv[(1,5)]], [2.509 \ #nv[(1,75)]],
    [2.780 \ #nv[(2)]], [3.193 \ #nv[(2,25)]], [1,35], [0,940],
    [Persistência], [2.305 \ #nv[(0,3)]], [2.538 \ #nv[(0,433)]],
    [3.161 \ #nv[(0,567)]], [4.155 \ #nv[(0,7)]], [1,80], [0,983],
    [Comp. de onda], [3.025 \ #nv[(200)]], [2.688 \ #nv[(275)]],
    [2.472 \ #nv[(350)]], [2.284 \ #nv[(500)]], [0,76], [0,935],
  )
  #v(6pt)
  #legenda[Todos com p < 0,001.]
]
