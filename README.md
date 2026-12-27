# Teorema Central do Limite (Uniforme)

Projeto em **R** que simula a distribuição da média amostral de observações uniformes para diferentes tamanhos de amostra, ilustrando o Teorema Central do Limite.

## Problema resolvido

Mostrar como a distribuição das médias amostrais se concentra em torno de `0.5` à medida que o tamanho da amostra aumenta.

## O que o script entrega

- 100 médias amostrais para cada tamanho `n ∈ {1, 2, 10, 25, 100}`;
- resumo comparando média e desvio empíricos ao valor teórico (`0.5`);
- um histograma por tamanho de amostra.

## Stack

- R (>= 4.0) — apenas **R base**. Usa `set.seed(123)` para reprodutibilidade.

## Estrutura

```text
teorema-central-do-limite-uniforme/
├── README.md
├── packages.R
├── outputs/
└── src/
    └── tcl_uniforme_simulacao.R
```

## Como executar

A partir da **raiz do projeto**:

```bash
Rscript src/tcl_uniforme_simulacao.R
```

Não é necessário instalar pacotes (R base).

## Resultado esperado

Arquivos gerados em `outputs/`:

- `sample_means_summary.csv` — resumo por tamanho de amostra;
- `hist_n_1.png`, `hist_n_2.png`, `hist_n_10.png`, `hist_n_25.png`, `hist_n_100.png` — histogramas.

## Licença

Código sob a [licença MIT](LICENSE). Dados, enunciados e outros materiais de terceiros seguem os termos de origem.
