# Representações e características de terrenos tridimensionais e seu impacto no desempenho de algoritmos de busca de caminhos: uma análise comparativa e estatística

Código, scripts de coleta e análise do Trabalho de Conclusão de Curso de
André Vitor Bastos de Macêdo (IFC Campus Blumenau, 2026).

📄 **Monografia:** [`docs/monografia.pdf`](docs/monografia.pdf)

![Cena do visualizador: terreno gerado por ruído de Perlin e os caminhos dos quatro algoritmos](typ/tcc/images/cena.png)

## Sobre o trabalho

O trabalho compara os algoritmos Dijkstra, A\*, Weighted A\* (w = 1,5) e
Greedy Best-First Search em quatro representações navegáveis do mesmo terreno:
grade 2.5D, grade voxelizada, grafo de vértices e grafo dual da malha. Os terrenos
são gerados por ruído de Perlin, e quatro testes variam a escala, a lacunaridade,
a persistência e o comprimento de onda, com 50 terrenos por nível. São medidos o
tempo de busca, os vértices expandidos, o pico da lista aberta e o custo relativo
do caminho, analisados por ANOVA em modelo split-plot e testes de Tukey.

## Estrutura do repositório

| Caminho | Conteúdo |
|---|---|
| `src/` | Executáveis `tcc` (coleta e testes) e `terrain_viewer` (visualizador) |
| `include/core/` | Gerador de ruído, representações navegáveis, algoritmos de busca e instrumentação |
| `cmake/` | Dependências fixadas (IFCG, Graph, nlohmann/json) |
| `coleta_completa.sh` | Campanha completa de coleta usada no trabalho |
| `acquire.sh` | Coleta de um único teste e representação |
| `terrain_viewer.sh`, `controls.py` | Visualizador 3D e painel de controles |
| `analise/` | Análise estatística (`analise.py`) e resultados agregados (`saida/`) |
| `typ/tcc/` | Fonte da monografia em Typst |
| `docs/` | Monografia em PDF |

## Compilação

Requisitos: CMake 3.20 ou superior, compilador com suporte a C++20 (testado com
GCC 16), OpenGL e glm. As bibliotecas IFCG, Graph e nlohmann/json são baixadas
pelo CMake nas versões usadas na coleta.

```bash
mkdir -p build && cd build
cmake .. -DCMAKE_BUILD_TYPE=Release
cmake --build .
```

## Reprodução

### Coleta

```bash
./coleta_completa.sh                    # nova campanha em results/campanha_<data>
./coleta_completa.sh <dir_da_campanha>  # retoma uma campanha interrompida
```

Parâmetros por variável de ambiente: `RUNS` (execuções, padrão 5), `REPS`
(terrenos por execução, padrão 10), `STEPS` (níveis, padrão 4), `BASE_SEED`
(semente base, padrão 20261030) e `CPU` (núcleo fixado, padrão 2). O script
desliga o turbo, impede a suspensão e espera a CPU esfriar entre os blocos, e
por isso foi escrito para Linux.

### Análise

```bash
pip install -r analise/requirements.txt
python analise/analise.py <dir_da_campanha>
```

Os resultados vão para `analise/saida/`, e o resumo para
`analise/resumo_resultados.md`.

### Visualizador

```bash
./terrain_viewer.sh
```

Compila o `terrain_viewer` e abre o painel de controles (`controls.py`), que
envia os parâmetros do terreno ao visualizador.

## Versão avaliada

- A versão citada na monografia é a tag `v1.0-tcc`.
- Os dados foram coletados com o commit `c802ee3`, registrado no `manifest.csv`
  de cada campanha. A tag inclui esse código e, depois dele, ajustes em
  `src/main.cpp` e `include/core/util.hpp`, além da fixação das dependências.
- Dependências fixadas em `cmake/Dependencies.cmake`:
  IFCG `6dc69ea` e Graph `98cdadf`, as mesmas usadas na coleta.

## Dados

- Os CSVs brutos da campanha `campanha_20261109_172346` estão anexados à
  release `v1.0-tcc`.
- Os resultados agregados usados nas tabelas estão em `analise/saida`.

## Projetos relacionados

Subprodutos desenvolvidos pelo autor e usados neste trabalho:

- [**IFCG**](https://github.com/andrevbastos/ifcg): motor gráfico em C++ sobre
  OpenGL, usado no visualizador, incluindo o gerenciador de tarefas concorrente
  TaskMaster.
- [**Graph**](https://github.com/andrevbastos/graph): biblioteca de grafos,
  estendida neste trabalho com a estrutura leve `lwGraph<T>`.
- [**TaskMaster**](https://github.com/andrevbastos/TaskMaster): pesquisa sobre
  o desempenho do gerenciador de tarefas TaskMaster, publicada como artigo
  (resumida no Apêndice E da monografia).
- [**topograf**](https://github.com/andrevbastos/topograf): pesquisa publicada
  como artigo, que usa componentes deste trabalho.

## Licença

MIT. Veja `LICENSE`.
