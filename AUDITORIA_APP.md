# Auditoria técnica e de produto do Kippu

> Feita quando o app se chamava Kotoba. O nome foi atualizado para Kippu; o restante retrata aquele momento.

## Situação dos 7 problemas mais urgentes (16/12/2026)

Conferido lendo o código atual; o restante do relatório não foi revisto.

| # | Problema | Situação |
|---|---|---|
| 1 | Toque duplo avaliava dois cartões | Corrigido: a resposta só vale para o cartão que estava na tela |
| 2 | Modo de teste visível para todos | Corrigido: só existe na versão de desenvolvimento |
| 3 | Backup inválido travava a tela inicial | Corrigido: o backup é validado antes de gravar |
| 4 | Tela inicial prometia cartões que não vinham | Corrigido: início e sessão usam o mesmo planejador |
| 5 | N4 a N1 abriam uma sessão vazia sem explicar | Corrigido: a tela explica o que falta |
| 6 | Errar um kanji novo não deixava marca | Parcial: há os retornos de 1, 3 e 7 dias, mas o modelo de memória ainda recomeça na resposta seguinte |
| 7 | Id de exemplo e chave de debug no Android | Corrigido: `com.visiote.kippu` com chave própria (o APK do GitHub Actions ainda usa a de debug) |

**Data:** 13/12/2026 · **Versão auditada:** `master` em `4afedd2` (depois do merge do PR 2)

## Como esta auditoria foi feita

- Li o código de todo o app (`apps/mobile/lib`), dos dois pacotes (`packages/kippu_srs`, `packages/kippu_kana`), a configuração Android e web, o pipeline de conteúdo (`tools/`), os dados (`apps/mobile/assets`) e a documentação (`docs/`).
- Cada suspeita importante foi **confirmada com um teste temporário** rodado contra o código real (`flutter test`). O teste foi apagado depois: nenhum arquivo do app foi alterado. Nas tabelas, **Confirmado** quer dizer que o teste mostrou o problema. **Lido** quer dizer que o problema foi deduzido do código, sem teste.
- **O que não foi verificado:** o app num celular de verdade (o APK nunca foi instalado num aparelho), o som das vozes, iOS, e o desempenho num Android fraco. A comparação com outros apps (seção 3) vem do que eu sei desses produtos; não conferi os sites deles hoje, e eles podem ter mudado.

### Resumo em uma frase

O Kippu tem uma base técnica acima da média para um projeto deste tamanho: o código é limpo, o motor de repetição espaçada é testado, o app funciona sem internet, o design é coeso e os testes de layout são raros de ver. O que falta é **(a)** fechar alguns bugs de integridade dos dados de estudo, **(b)** fazer o algoritmo levar em conta os erros do aluno e **(c)** sair do modelo "vejo o kanji e me dou nota" para **prática ativa**: digitar, ouvir, revisar palavras e frases. Hoje o app é um ótimo leitor de cartões de kanji N5. Ainda não é um curso completo.

### Os 7 problemas mais urgentes

| # | Problema | Gravidade | Evidência |
|---|---|---|---|
| 1 | Um toque duplo em "Bom" avalia **dois** cartões: o segundo é avaliado sem o aluno ter visto | Alta | Confirmado |
| 2 | O "modo de teste" está visível para todos, e o botão "zerar resultados" dele apaga o progresso dos quizzes sem pedir confirmação | Alta | Lido |
| 3 | Restaurar um backup com algum valor de tipo errado trava a tela inicial | Alta | Confirmado |
| 4 | A tela inicial promete "+10 novos" quando o próximo módulo está trancado, e a sessão abre vazia | Média | Confirmado |
| 5 | N4–N1 parecem abertos, mas abrem uma sessão vazia sem explicar por quê | Média | Confirmado |
| 6 | Errar um kanji novo não deixa marca: errar 6 vezes e depois acertar dá o mesmo intervalo de 4 dias que acertar de primeira | Média | Confirmado |
| 7 | `applicationId = com.example.mobile` e assinatura com a chave de debug. Trocar isso depois obriga a desinstalar o app, e o aluno perde todo o progresso, porque não existe sincronização | Alta (antes de distribuir) | Lido |

---

## 1. Falhas, bugs e riscos técnicos

Gravidade: **Alta** = corrompe dados de estudo, perde progresso ou trava o app. **Média** = engana ou trava o aluno num fluxo comum. **Baixa** = caso raro, ou só acabamento.

### 1.1 Integridade da sessão de estudo

#### B1. Toque duplo avalia um cartão que o aluno não viu (Alta, Confirmado)

- **Onde:** [study_page.dart:142-145](apps/mobile/lib/features/study/pages/study_page.dart#L142) e [flashcard.dart:583-596](apps/mobile/lib/features/study/widgets/flashcard.dart#L583)
- **O que acontece:** quando o aluno toca em uma resposta, o `AnimatedSwitcher` mantém o cartão antigo na tela por 450 ms, enquanto ele desliza para fora. Esse cartão antigo **continua aceitando toques**. O callback dele chama `_c.rate(r)`, que sempre avalia o **primeiro cartão da fila**, que agora já é o próximo.
- **Teste:** revelei um cartão e toquei duas vezes em "GOOD", com 80 ms de intervalo. Resultado: 2 cartões gravados no Hive. O segundo kanji foi marcado como "Bom" sem ter sido visto e só volta daqui a 4 dias.
- **Impacto:** corrompe silenciosamente o agendamento. Em celular, toque duplo sem querer é comum. O aluno "perde" kanji novos sem saber.
- **Correção:** (1) no `layoutBuilder`, envolver os filhos que estão saindo em `IgnorePointer`. (2) Defesa em profundidade: `rate()` passa a receber o kanji que está sendo avaliado e ignora a chamada se ele não for o primeiro da fila. Isso também protege contra a acessibilidade e os gestos.

#### B2. Modo de teste e "zerar resultados" visíveis para todos (Alta, Lido)

- **Onde:** [modules_page.dart:29-102](apps/mobile/lib/features/study/pages/modules_page.dart#L29), usado na [linha 191](apps/mobile/lib/features/study/pages/modules_page.dart#L191)
- **O que acontece:** a caixa "modo de teste" aparece no topo da página de módulos para qualquer pessoa. Marcada, ela libera todos os quizzes e mostra "zerar resultados dos quizzes", que apaga `modules` **com um toque e sem confirmação**. Isso tranca de novo os módulos, e os kanji deles deixam de ser apresentados como novos.
- **Impacto:** um aluno curioso pode destruir o próprio progresso. Também permite pular a trava pedagógica sem querer.
- **Correção:** mostrar só com `kDebugMode`, ou atrás de um gesto escondido. Se for para ficar, pedir confirmação igual à de "Apagar progresso" nas configurações.

#### B3. Backup malformado trava a tela inicial; a restauração não é atômica (Alta, Confirmado)

- **Onde:** [card.dart:89-90](packages/kippu_srs/lib/src/card.dart#L89), [srs_repository.dart:55-57](apps/mobile/lib/features/study/repositories/srs_repository.dart#L55), [progress_backup.dart:31-62](apps/mobile/lib/features/settings/progress_backup.dart#L31), [kana_progress.dart:16-19](apps/mobile/lib/features/kana/kana_progress.dart#L16), [module_repository.dart:60-65](apps/mobile/lib/features/study/modules/module_repository.dart#L60)
- **O que acontece:** `ProgressBackup.check` só confere a casca do JSON (`kotoba`, `cards`, `meta`). Os valores entram sem validação e depois são lidos com `as int?`.
  - Teste: com `"new_count": "3"`, `StudyController.start` lança `TypeError`.
  - Teste: com um cartão `"reps": "x"`, `SrsRepository.stats` lança `TypeError`. `stats` roda dentro do `build` da tela inicial, então **a tela inicial quebra**. O aluno precisa achar "Apagar progresso" para sair disso.
  - `import()` chama `_cards.clear()` **antes** de gravar os novos dados. Se a gravação falhar no meio (pouco espaço, app morto), o progresso antigo já foi apagado.
- **Origem realista:** backups editados à mão, colados pela metade, ou gerados por uma versão futura que mude algum tipo.
- **Correção:** (1) leitura tolerante: `(v as num?)?.toInt()` em todo lugar, ou um helper `asInt(Object?)`. (2) `check()` valida cada cartão com `SrsCard.fromJson` dentro de `try`, e rejeita o backup inteiro se algum falhar. (3) Restauração em duas fases: gravar em boxes temporárias, conferir, e só então trocar. Ou, no mínimo, exportar automaticamente o estado atual antes de restaurar.

#### B4. A tela inicial promete cartões novos que a sessão não entrega (Média, Confirmado)

- **Onde:** [level_selection_page.dart:226-230](apps/mobile/lib/features/study/pages/level_selection_page.dart#L226)
- **O que acontece:** o painel "Hoje" calcula `newLeft = limite − novos de hoje` e ignora a trava dos módulos.
- **Teste:** com os 14 kanji do módulo 1 aprendidos e o quiz ainda não feito, a tela mostra "+10" e o botão "Começar". A sessão abre com **0 cartões**: "Nada para revisar", com a nota "Passe no quiz...".
- **Impacto:** é justamente o momento em que o aluno precisa ser levado ao quiz. Em vez disso, ele recebe uma promessa falsa e uma tela vazia.
- **Correção:** criar no `StudyController` (ou num serviço `SessionPlanner` compartilhado) um método `plan(now)` que devolve `{due, newAvailable, blockedBy}`. A tela inicial passa a usar esse método. Quando `blockedBy != null`, o painel troca "Começar" por **"Fazer o quiz de Números & dinheiro"** e abre direto o quiz.

#### B5. N4–N1 abrem uma sessão vazia, sem explicação (Média, Confirmado)

- **Onde:** [study_controller.dart:146-151](apps/mobile/lib/features/study/controllers/study_controller.dart#L146) e [193-199](apps/mobile/lib/features/study/controllers/study_controller.dart#L193). Os cartões de nível ficam em [level_selection_page.dart:573-592](apps/mobile/lib/features/study/pages/level_selection_page.dart#L573).
- **O que acontece:** os kanji N4+ só ficam disponíveis depois que **todos** os quizzes N5 forem aprovados. Os cartões de N4–N1 mostram uma seta (→), como se estivessem abertos. Ao tocar, aparece "Nada para revisar" com o ideograma 休. `_noteFor` só gera uma nota quando o módulo atual está inteiro visto. **Teste:** `total=0, lockedNote=null`.
- **Impacto:** quem já sabe N5 (um caso comum) acha que o app está quebrado. Também não existe nenhum caminho para **pular o N5**.
- **Correção:** um cadeado nos níveis trancados, com o texto "Conclua o N5 para abrir". Uma nota explicando a trava na sessão. E um **teste de nivelamento**, ou a opção "Já sei este nível" (veja a seção 4).

#### B6. O app ignora o tamanho de fonte do sistema (Média, Lido)

- **Onde:** [main.dart:89-92](apps/mobile/lib/main.dart#L89)
- **O que acontece:** `copyWith(textScaler: TextScaler.linear(setting))` **substitui** a escala do sistema operacional. Quem usa fonte grande no Android por baixa visão recebe 1,0×.
- **Correção:** multiplicar as duas: `TextScaler.linear(MediaQuery.textScalerOf(context).scale(1) * setting)`, com um teto (por exemplo, 2,0) para o layout aguentar. Os testes de layout já cobrem 1,3×; incluir também 1,6×.

#### B7. Identidade do app Android provisória (Alta antes de distribuir, Lido)

- **Onde:** [build.gradle.kts:10, 21, 34](apps/mobile/android/app/build.gradle.kts#L21)
- **O que acontece:** o app usa `com.example.mobile` e a chave de **debug**. A Play Store recusa `com.example`. Mais grave: quando o ID ou a chave mudarem, o Android trata o app como **outro app**, e quem já tem o APK precisa desinstalar. Como todo o progresso fica no aparelho, ele é **perdido**.
- **Correção:** decidir já o ID definitivo (por exemplo, `app.kotoba.study`), gerar uma keystore de release (guardada fora do git, com cópia de segurança) e só então distribuir mais APKs. Ícone próprio na mesma etapa.

### 1.2 Algoritmo de repetição espaçada

Base: FSRS‑4.5 com os pesos padrão, em [scheduler.dart](packages/kippu_srs/lib/src/scheduler.dart). As fórmulas estão corretas e testadas contra referência. Os problemas abaixo estão nas **regras ao redor** das fórmulas. Alguns já aparecem como "desvios conhecidos" em `docs/engineering/SRS.md`, mas o impacto deles é maior do que o documento sugere.

#### A1. Errar um cartão novo não deixa marca (Média, Confirmado)

- **Onde:** [scheduler.dart:92-115](packages/kippu_srs/lib/src/scheduler.dart#L92)
- **O que acontece:** na fase `learning`, toda resposta **recalcula do zero** a estabilidade e a dificuldade iniciais.
- **Teste:**
  - Acertar de primeira: volta em 4 dias, dificuldade 5,16.
  - Errar e acertar 1 minuto depois: **também 4 dias e dificuldade 5,16**.
  - Errar 6 vezes seguidas e depois acertar: **4 dias**.
- **Impacto:** os kanji mais difíceis recebem o intervalo dos fáceis e são esquecidos quando voltam. O aluno sente que "o app não lembra do que eu erro".
- **Correção:** preservar a dificuldade da primeira avaliação (`_initDifficulty(again)` = 7,6) e atualizá-la com `_nextDifficulty` a cada resposta. Usar estabilidade de curto prazo (o modelo de revisão no mesmo dia que as versões mais novas do FSRS adicionaram), ou, no mínimo, um degrau intermediário: errou no aprendizado → primeiro intervalo de 1 dia.

#### A2. No reaprendizado, Difícil, Bom e Fácil dão o mesmo intervalo (Média, Confirmado)

- **Onde:** [scheduler.dart:151-165](packages/kippu_srs/lib/src/scheduler.dart#L151)
- **Teste:** um cartão em `relearning` mostra a prévia `{again: 10 min, hard: 1d, good: 1d, easy: 1d}`. Os três botões mostram "1d" e fazem a mesma coisa. A dificuldade também não muda nessa fase.
- **Impacto:** a interface pede uma decisão que não tem efeito. Isso mina a confiança do aluno nos botões.
- **Correção:** aplicar a penalidade de Difícil e o bônus de Fácil (`w15`/`w16`) sobre a estabilidade reduzida, forçar intervalos crescentes como já é feito na fase `review` (`_orderedIntervals`), e atualizar a dificuldade.

#### A3. Sem variação aleatória nos intervalos (Baixa → Média com o tempo, Lido)

- Os cartões aprendidos no mesmo dia, com a mesma resposta, voltam todos juntos e em ondas (4 d, 14 d, 40 d...). Com 10 novos por dia isso cria picos de revisão. O Anki e as implementações oficiais do FSRS aplicam uma pequena variação aleatória ao intervalo (por exemplo, ±5%) para espalhar a carga.
- **Correção:** em `_days()`, para intervalos de 3 dias ou mais, sortear dentro de ±5% (com `Random` injetável para os testes).

#### A4. Sem registro das revisões, não dá para medir nem otimizar (Alta estratégica, Lido)

- O app guarda só o **estado atual** de cada cartão. Não guarda o histórico (`data, kanji, nota, dias decorridos, intervalo, tempo de resposta`).
- **Consequências:**
  - Não dá para calcular a **retenção real**, ou seja, se os 90% pedidos estão acontecendo.
  - Não dá para mostrar gráficos honestos de progresso.
  - Não dá para **otimizar os pesos do FSRS** para o aluno, que é o maior ganho do FSRS sobre o SM‑2.
  - Não dá para detectar cartões problemáticos com critério.
- "Conhecidos" (estabilidade de 21 dias ou mais) hoje é uma estimativa, não uma medida.
- **Correção:** uma box `review_log`, só de acréscimo, gravada em `StudyController.rate` (e apagada no desfazer). Ela entra também no backup. Custo: cerca de 60 bytes por revisão; 100 mil revisões ≈ 6 MB.

#### A5. O dia vira à meia-noite (Baixa, Lido)

- **Onde:** [srs_repository.dart:38-39](apps/mobile/lib/features/study/repositories/srs_repository.dart#L38) e `_dayKey`/`_isoDay`
- Quem estuda às 23h30 e de novo à 0h30 ganha uma nova cota de cartões novos, e a sequência de dias conta dois dias. O Anki vira o dia às 4h por padrão.
- **Correção:** um `dayStartHour` configurável (padrão 4) aplicado em `endOfDay`, `newToday`, `markStudied`, `lastDays` e `streak`.

#### A6. Cartão errado volta "depois de 3 cartões", seja qual for o passo configurado (Baixa, Lido)

- **Onde:** [study_controller.dart:219-225](apps/mobile/lib/features/study/controllers/study_controller.dart#L219)
- O ajuste "passo de reaprendizagem: 1/5/10/30 min" só vale **entre** sessões. Dentro da sessão, o cartão sempre volta 3 posições depois, o que às vezes dá 15 segundos. Errar e "acertar" 15 segundos depois mede memória de curtíssimo prazo, e isso alimenta o problema A1.
- **Correção:** reinserir o cartão pela hora em que ele vence (`due`). Se a fila acabar antes disso, mostrar "1 cartão volta em 4 min" com opção de esperar ou encerrar.

#### A7. Parâmetros fixos do FSRS‑4.5 (Baixa agora, Lido)

- A família FSRS evoluiu depois da versão 4.5: mais parâmetros, modelo de curto prazo e pesos padrão treinados com mais dados. Os pesos atuais servem enquanto não houver histórico (A4). Atualizar a versão faz sentido **depois** do registro de revisões e com testes de referência novos.

### 1.3 Estado e persistência

| ID | Problema | Onde | Gravidade |
|---|---|---|---|
| D1 | `rate()` dispara `put`, `setNewToday` e `markStudied` sem esperar os `Future`. Erros de gravação somem sem aviso. `setNewToday` grava duas chaves em sequência (`new_day`, depois `new_count`), então o contador pode ficar inconsistente se o app morrer entre as duas gravações. | [study_controller.dart:208-216](apps/mobile/lib/features/study/controllers/study_controller.dart#L208), [srs_repository.dart:59-62](apps/mobile/lib/features/study/repositories/srs_repository.dart#L59) | Baixa |
| D2 | Os dias de estudo são cortados em 400, e "total de dias" para de crescer depois de 400 dias. **Confirmado:** 451 dias de estudo resultam em `totalDays=400`. | [srs_repository.dart:114-126](apps/mobile/lib/features/study/repositories/srs_repository.dart#L114) | Baixa |
| D3 | Desfazer a única resposta do dia não desmarca o dia de estudo (a sequência sobe mesmo assim). | [study_controller.dart:237-253](apps/mobile/lib/features/study/controllers/study_controller.dart#L237) | Baixa |
| D4 | O backup só passa pela área de transferência: um texto JSON grande, fácil de perder ao copiar outra coisa, sem arquivo e sem rotina automática. Outros apps podem ler a área de transferência (o conteúdo é pouco sensível, mas é exposição). | [settings_page.dart:272-299](apps/mobile/lib/features/settings/settings_page.dart#L272) | Média |
| D5 | `hive 2.x` não recebe atualizações há muito tempo (que eu saiba, desde 2022). Existe um fork mantido pela comunidade (`hive_ce`) que é quase compatível. Não é urgente, mas é dívida técnica para acompanhar. | [pubspec.yaml](apps/mobile/pubspec.yaml) | Baixa |
| D6 | **Versão web:** o progresso fica no IndexedDB, que o navegador pode apagar. O Safari, por exemplo, apaga dados de sites não instalados que ficam dias sem uso. Quem estuda pelo GitHub Pages pode perder tudo. | `.github/workflows/pages.yml` | Média (para quem usa a web) |
| D7 | Os dados salvos não têm número de versão (só o backup tem `kotoba: 1`). Quando o formato do cartão mudar (por exemplo, cartões de palavra, A4), não há onde pendurar uma migração. | `main.dart`, `srs_repository.dart` | Média (bloqueia evoluções) |
| D8 | O caderno é um único `Map` dentro de `srs_meta`, regravado inteiro a cada palavra salva. Serve para centenas de palavras. Quando as palavras virarem cartões de revisão, deve ganhar uma box própria. | [notebook_repository.dart:61-75](apps/mobile/lib/features/notebook/notebook_repository.dart#L61) | Baixa |

### 1.4 Desempenho

| ID | Problema | Onde | Gravidade |
|---|---|---|---|
| P1 | A tela inicial carrega e decodifica **os 5 níveis** (5,9 MB de JSON; só o N1 tem 3,2 MB, com os traços de cada kanji) **na thread de interface**, no `initState`, só para mostrar contagens e o kanji do dia (que vem do N5). No computador isso é rápido. Num Android de entrada, a estimativa (não medida) é de centenas de milissegundos de travada na abertura do app. | [level_selection_page.dart:41-49](apps/mobile/lib/features/study/pages/level_selection_page.dart#L41), [kanji_repository.dart:27-28](apps/mobile/lib/features/study/repositories/kanji_repository.dart#L27) | Média |
| P2 | `stats()` e `nextDue()` leem e convertem **todos** os cartões a cada mudança nas boxes. A tela inicial tem 3 ouvintes e mais um por nível, e eles recalculam enquanto o aluno estuda, porque a tela continua montada por baixo da sessão. Hoje são até 2.211 cartões, o que é tolerável. Com cartões de palavras, vira 10 mil ou mais. | [srs_repository.dart:68-99](apps/mobile/lib/features/study/repositories/srs_repository.dart#L68) | Baixa (vai crescer) |
| P3 | `assets/icons/` (448 KB) vai dentro do APK, mas nenhum código usa esses arquivos. | [pubspec.yaml](apps/mobile/pubspec.yaml) | Baixa |

**Correção de P1 e P2:** (1) `compute(jsonDecode, ...)` para os arquivos grandes. (2) Separar os traços (`stroke_paths`) em arquivos carregados só na tela de detalhes (eles são a maior parte dos bytes). (3) Gerar no pipeline um `levels_index.json` com a lista de kanji de cada nível, para a tela inicial não precisar dos dados completos. (4) Guardar as estatísticas em cache e atualizá-las de forma incremental em `put()`.

### 1.5 Pontos onde a experiência confunde ou trava o aluno

| ID | Problema | Onde |
|---|---|---|
| U1 | **O cartão só tem autoavaliação.** Nada obriga o aluno a produzir a resposta antes de virar o cartão. Na prática, as pessoas se dão "Bom" ao reconhecer, e não ao lembrar. Isso infla a retenção estimada e afasta os intervalos demais. É o maior limite pedagógico do app (detalhes na seção 3). | [flashcard.dart](apps/mobile/lib/features/study/widgets/flashcard.dart) |
| U2 | **Áudio:** o botão de ouvir lê `mainReading`, que em 15 dos 79 kanji N5 tem o formato "にち / ひ". O motor de voz pode ler a barra ou fazer uma pausa estranha (não pude ouvir). Além disso, se o aparelho não tiver voz japonesa, o toque **não faz nada** e não aparece aviso nenhum. | [flashcard.dart:338](apps/mobile/lib/features/study/widgets/flashcard.dart#L338), [study_page.dart:158-160](apps/mobile/lib/features/study/pages/study_page.dart#L158), [speech_native.dart:94-103](apps/mobile/lib/features/study/speech_native.dart#L94) |
| U3 | Não há atalhos de teclado na web nem no computador (espaço para virar, 1–4 para responder, Z para desfazer). Na versão web, tudo precisa ser clicado. | `study_page.dart` |
| U4 | Deslizar para cima **pula** o cartão e deslizar para baixo **desfaz**. Um deslize sem querer ao rolar a tela muda a fila. Só a dica em letras pequenas anuncia esses gestos. | [flashcard.dart:131-140](apps/mobile/lib/features/study/widgets/flashcard.dart#L131) |
| U5 | **Idioma misturado:** a interface está em 6 línguas, mas os nomes dos módulos, as traduções das histórias, as opções de significado dos quizzes e os significados das palavras de exemplo estão em inglês. Um aluno brasileiro vê "Numbers & money" e "It is very good weather today." | `assets/modules/n5.json`, `assets/kanji/*.json` |
| U6 | O cronômetro do contra-relógio continua correndo com o app em segundo plano (uma ligação estraga o recorde). | [kana_game_page.dart:91-100](apps/mobile/lib/features/kana/kana_game_page.dart#L91) |
| U7 | Kana "dominado" = 3 acertos seguidos, **para sempre**. Não há revisão espaçada de kana, e um kana esquecido continua marcado como sabido. | [kana_progress.dart:28-33](apps/mobile/lib/features/kana/kana_progress.dart#L28) |
| U8 | Os erros do quiz dos módulos não voltam para a revisão: errar a leitura de 七時 no quiz não muda o cartão de 七. | [module_quiz_page.dart:80-91](apps/mobile/lib/features/study/pages/module_quiz_page.dart#L80) |
| U9 | O verso do cartão mostra só **uma** palavra de exemplo e **nenhuma frase**. As frases e o contexto ficam escondidos atrás do botão "⋯". | [flashcard.dart:401-427](apps/mobile/lib/features/study/widgets/flashcard.dart#L401) |
| U10 | Não existe nenhum lembrete: nem notificação, nem widget. Num app de repetição espaçada, o maior motivo de abandono é esquecer de abrir o app. | — |

### 1.6 Segurança e privacidade

O risco aqui é **baixo**, e isso é um mérito: não há rede, conta, chaves, analytics nem permissão de internet no manifesto de release. Os pontos que restam:

- **B7** (chave de debug): qualquer APK que alguém distribua com o mesmo ID **não** atualiza o seu, porque as chaves são diferentes. Mas também não há como provar a autoria. A keystore de release resolve isso.
- **D4** (área de transferência) e **D6** (dados da web podem ser apagados).
- O backup do Android (`allowBackup`, ligado por padrão) **inclui** os arquivos do Hive. Isso é bom para o aluno (o progresso volta ao trocar de aparelho) e deveria ser **testado e documentado**, já que é hoje o único "sync" que existe.

### 1.7 Lacunas de teste

- O `StudyController`, que monta a sessão, trava módulos, desfaz e reinsere cartões, **não tem nenhum teste**. Foi nele e na sua integração com a interface que apareceram B1, B4, B5 e A6.
- Não há teste de restauração com dados inválidos (B3) nem de virada do dia.
- Os pontos fortes existentes ficam na seção 2.

---

## 2. O que já está bem construído (manter intacto)

1. **Arquitetura em pacotes puros.** `kippu_srs` e `kippu_kana` não dependem do Flutter, são testados com `dart test` e podem ser reaproveitados (num servidor de sync, numa CLI de conteúdo ou em outro idioma). Mantenha essa fronteira: nenhuma regra de agendamento deve ir para a interface.
2. **FSRS de verdade, com teste de referência.** O [fsrs_reference_test.dart](packages/kippu_srs/test/fsrs_reference_test.dart) confere as fórmulas contra uma implementação independente, e os desvios estão documentados em `docs/engineering/SRS.md`. Pouquíssimos apps "com SRS" têm isso. Os ajustes da seção 1.2 devem **ampliar** esses testes, sem substituí-los.
3. **Funciona sem internet, sem conta e sem rastreamento.** É coerente com a visão em `docs/products/VISION.md` e é um diferencial real contra Duolingo e WaniKani. Qualquer sync futuro deve ser **opcional**.
4. **Desfazer, pular e prévia dos intervalos.** O aluno vê "10m / 1d / 4d / 14d" antes de responder, e o desfazer restaura o estado exato, incluindo a cota de novos. É a experiência do Anki sem a complexidade do Anki.
5. **Módulos com histórias e trava pedagógica.** Introduzir kanji por tema e exigir compreensão **em contexto** (5 de 6 no quiz) antes de liberar o próximo módulo é uma boa decisão de produto. O quiz é bem pensado:
   - as opções erradas vêm do mesmo conjunto de palavras e têm tamanho parecido com a certa ([quiz.dart:47-55](apps/mobile/lib/features/study/modules/quiz.dart#L47));
   - leituras duplicadas, que também estariam certas, são excluídas;
   - palavras que entregariam a resposta ficam bloqueadas para toque (`_givesAway`).
6. **Palavras tocáveis, caderno e glossário curado e validado no build.** O `tools/build_modules.py` recusa histórias com palavras fora do glossário. Esse cuidado com a qualidade do conteúdo é raro e precioso.
7. **Pipeline de conteúdo reproduzível.** KANJIDIC2, KanjiVG, Tatoeba e JMdict entram por scripts, as fontes foram reduzidas aos caracteres usados, e as licenças e créditos estão no app. Isso garante a escala para N4–N1 sem trabalho manual linha a linha.
8. **Teste de layout em matriz:** 9 tamanhos de tela × 6 línguas × 2 escalas de texto, falhando em qualquer overflow. É a rede de segurança mais valiosa do projeto. Mantenha e amplie (escala 1,6×, tema escuro).
9. **Acessibilidade levada a sério:** `Semantics` no cartão e nos botões, ações personalizadas para pular e desfazer, redução de movimento, vibração desligável e alto contraste nos temas papel e escuro.
10. **Identidade visual coesa** (Ticket, Stamp, PlateBox, perfuração). O app tem cara própria e não parece um template. A regra "a interface desaparece durante o estudo" está bem aplicada no cartão.
11. **Backup e apagar com uma regra única** (`_isProgress`): toda chave nova de progresso (caderno, kana) entra automaticamente no backup. Mantenha esse padrão para o `review_log` futuro.
12. **Sequência gentil**, que perdoa um dia de falta. É coerente com "consistência acima de intensidade" e evita a ansiedade do modelo Duolingo.
13. **Voz:** prefere o Google, com troca automática para uma voz do aparelho quando a voz online falha.
14. **Configurações com bons padrões:** o app funciona bem sem nunca abrir os ajustes.

---

## 3. Comparação com apps líderes

Referências: **Anki** (FSRS, tipos de cartão), **WaniKani** (kanji com respostas digitadas e mnemônicos), **Bunpro** (gramática em frases), **Duolingo** (hábito, fala e escuta), **Renshuu** (variedade de exercícios de japonês) e **Migaku/LingQ** (aprender lendo conteúdo real). Fonte: o que sei desses produtos, sem conferência hoje.

### 3.1 Tabela de capacidades

| Capacidade | Kippu hoje | Como os líderes fazem | O que falta exatamente |
|---|---|---|---|
| **Algoritmo de SRS** | FSRS‑4.5, pesos padrão, 4 botões, prévia de intervalos, desfazer | Anki: FSRS com otimização pelo histórico do aluno, variação nos intervalos, distribuição de carga, hora de virada do dia, passos de aprendizagem configuráveis | Registro de revisões (A4), erro no aprendizado com efeito (A1), reaprendizado coerente (A2), variação (A3), virada às 4h (A5), otimizador (futuro) |
| **Recordação ativa** | Só autoavaliação: vê o kanji e vira o cartão | WaniKani: o aluno **digita** o significado e a leitura (romaji vira kana enquanto digita), e a correção é automática | Modo de resposta digitada para leitura e para significado. O `kippu_kana` já converte entre kana e romaji, e o dojo já tem campo de digitação |
| **Direções do cartão** | Só kanji → significado e leituras | Anki/WaniKani: cartões separados para significado, leitura e produção (significado → kanji) | Cartões por "faceta" (reading/meaning) com estado próprio. Produção é um passo posterior |
| **Vocabulário em SRS** | Palavras aparecem como exemplo, e o caderno guarda palavras, mas **nada disso é revisado** | WaniKani: cada kanji é seguido do vocabulário que o usa. Anki/Migaku: cartões de palavra e de frase | Transformar palavras do caderno e palavras dos módulos em cartões revisáveis |
| **Revisão em contexto** | Histórias N5 só no quiz de módulo. Frases de exemplo só na tela de detalhes | Bunpro: frases com lacuna. Migaku: frases tiradas de conteúdo real | Cartões de frase com lacuna (usando as `examples` que já existem); histórias para N4+; mostrar uma frase no verso do cartão |
| **Escuta** | Botão de áudio (voz sintetizada) e leitura automática opcional | Duolingo: exercícios só de áudio, ditado, áudio lento. Apps de japonês: áudio de palavras gravado por nativos | Cartão "ouça e escolha/digite", ditado de palavras, velocidade ajustável. Hoje o áudio só **acompanha** o cartão, nunca é a pergunta |
| **Fala** | Nenhuma | Duolingo e outros: reconhecimento de fala para repetir frases; shadowing | Exercício de repetir em voz alta, com reconhecimento de fala no aparelho (ja-JP) ou ao menos "grave e compare" (sem nota automática, compatível com o modo offline) |
| **Escrita** | Animação da ordem dos traços na tela de detalhes | Apps de kanji: desenhar o kanji com correção de traço por traço | Prática de escrita conferindo direção e ordem dos traços. **Os caminhos do KanjiVG já estão nos dados** |
| **Correção inteligente** | O quiz mostra certo ou errado. Erros do quiz não afetam o SRS | WaniKani: aceita sinônimos, tolera erros de digitação no significado, avisa "você digitou a leitura on, queremos a kun". Duolingo: explica o erro | Errou no quiz → cartão vence de novo. Respostas digitadas tolerando erro de digitação. Mensagens específicas ("essa é a leitura on"). Detecção de confusão entre kanji parecidos |
| **Cartões problemáticos** | `lapses` é contado e não é usado | Anki: marca o cartão como problemático depois de 8 erros. WaniKani (por extensões): lista de cartões problemáticos | Depois de N erros, mostrar a tela de detalhes, propor um mnemônico próprio e listar esses cartões nas estatísticas |
| **Mnemônicos** | O campo `mnemonic` existe e está vazio nos 2.211 kanji | WaniKani: um mnemônico por kanji e por leitura (o carro-chefe deles). Anki: notas do usuário | Mnemônico escrito pelo aluno (campo livre por kanji). Os mnemônicos curados ficam para depois |
| **Gramática** | Nenhuma | Bunpro: gramática em repetição espaçada, com frases | Uma trilha de gramática N5 (cerca de 80 pontos) no formato de módulos. Pedido explícito da visão do produto |
| **Hábito e retenção** | Sequência gentil, faixa da semana, kanji do dia | Duolingo: notificações, proteção da sequência, widgets, metas diárias | Lembrete diário local no horário escolhido. Meta diária. Widget. **Nada de ligas ou corações**: a visão rejeita isso, com razão |
| **Progresso real** | Vistos, "conhecidos" (estimativa), total de revisões, barra por nível | Anki: retenção real, previsão de revisões, mapa de calor, distribuição de estabilidade. WaniKani: níveis e "quantos kanji você lê" | Página de estatísticas: retenção real (precisa do A4), previsão de 30 dias, mapa de calor, kanji por fase, prontidão para o JLPT (% do nível dominado) |
| **Nivelamento** | Todo mundo começa no N5 e precisa passar por todos os quizzes | Anki: o aluno escolhe o baralho. WaniKani: não tem (é uma crítica comum). Duolingo: teste de nivelamento | Teste curto por nível, ou "marcar como sei", que cria os cartões já em revisão com estabilidade alta |
| **Backup e sincronização** | Cópia pela área de transferência | Anki: AnkiWeb. Os outros: conta na nuvem | Exportar e importar arquivo (pelo menu de compartilhar do sistema), backup automático semanal. Sync opcional fica para depois |
| **Plataformas** | Android (APK), web | Todos: lojas de iOS e Android | Play Store (precisa de B7), iOS (precisa de Mac e conta de desenvolvedor) |

### 3.2 Leitura crítica

- **No algoritmo, o Kippu está mais perto do Anki do que de qualquer app comercial.** Faltam ajustes, não uma troca de algoritmo.
- **Na pedagogia, está longe do WaniKani** em dois pontos: não exige que o aluno **produza** a resposta e **não revisa vocabulário**. Esses dois itens, mais do que qualquer outro recurso, determinam se o aluno consegue **ler japonês** de fato.
- **Fala e escuta são a maior lacuna diante do Duolingo.** Para um app que se propõe a ser sério, a prioridade é a **escuta** (barata: a voz sintetizada já existe). A fala com nota automática é cara e pouco confiável sem internet. Comece com shadowing sem nota.
- **Em conteúdo,** 79 kanji têm módulos e histórias, e os outros 2.132 são só cartões soltos, trancados atrás do N5. Na prática, o app hoje é um **curso de N5**. Para o aluno sentir progresso depois do N5, o N4 precisa de módulos.

---

## 4. Melhorias de alto impacto, por impacto × esforço

Esforço: **P** = cabe em 1 sessão de trabalho comigo. **M** = 2 a 3 sessões. **G** = 4 sessões ou mais, ou depende de conteúdo.

### Quadrante 1: alto impacto, pouco esforço (fazer primeiro)

| # | Melhoria | Arquivos | Pronto quando |
|---|---|---|---|
| Q1 | **Corrigir o toque duplo (B1):** `IgnorePointer` nos cartões que estão saindo e `rate(kanji, rating)` com verificação | `study_page.dart`, `study_controller.dart`, `flashcard.dart` | Teste de widget: dois toques em 80 ms = 1 cartão avaliado |
| Q2 | **Esconder o modo de teste (B2)** com `kDebugMode`, ou exigir confirmação | `modules_page.dart` | O build de release não mostra a caixa |
| Q3 | **Leitura tolerante e backup validado (B3):** helper `asInt`/`asDouble`, `check()` validando cada cartão, cópia automática do estado antes de restaurar | `card.dart`, `srs_repository.dart`, `module_repository.dart`, `kana_progress.dart`, `notebook_repository.dart`, `progress_backup.dart` | Teste: backup com tipos errados é recusado e a tela inicial nunca quebra |
| Q4 | **Painel "Hoje" honesto (B4):** `SessionPlanner.plan()` compartilhado. Quando a trava é um quiz, o painel vira "Fazer o quiz de X" | `study_controller.dart` (extrair), `level_selection_page.dart` | Teste: módulo 1 visto e quiz pendente → painel aponta para o quiz |
| Q5 | **Níveis trancados explicados (B5):** cadeado e texto nos cartões N4–N1, nota na sessão | `level_selection_page.dart`, `study_controller.dart`, ARBs | O aluno nunca vê "Nada para revisar" sem saber o motivo |
| Q6 | **Respeitar a fonte do sistema (B6)** | `main.dart`, `layout_test.dart` (adicionar 1,6×) | Testes de layout passam a 1,6× |
| Q7 | **Reaprendizado com 3 intervalos distintos (A2)** e **erro no aprendizado com efeito (A1)** | `scheduler.dart`, `scheduler_test.dart`, `docs/engineering/SRS.md` | Testes: "errou 6×, depois Bom" < "Bom direto"; prévias crescentes no reaprendizado |
| Q8 | **Variação nos intervalos (A3)** e **virada do dia às 4h (A5)** | `scheduler.dart`, `srs_repository.dart`, `app_settings.dart` | Testes com `Random` e relógio injetados |
| Q9 | **Atalhos de teclado (U3):** espaço/Enter para virar, 1–4 para responder, Z para desfazer, S para pular | `study_page.dart` (`CallbackShortcuts`) | Funciona na web |
| Q10 | **Áudio correto (U2):** falar a primeira palavra de exemplo, ou cada leitura separada, em vez de "にち / ひ", e avisar quando não houver voz japonesa | `flashcard.dart`, `speak_button.dart`, `speech_native.dart` | Teste unitário da função que limpa o texto; aviso visível |
| Q11 | **Remover `assets/icons/` do bundle (P3)** e **corrigir o total de dias (D2)** | `pubspec.yaml`, `srs_repository.dart` | APK cerca de 0,4 MB menor |
| Q12 | **Testes do `StudyController`** (sessão, trava, desfazer, mistura, limite de revisões) | novo `test/study_controller_test.dart` | Cobre os casos que este relatório encontrou |

### Quadrante 2: alto impacto, esforço médio (o coração da próxima fase)

| # | Melhoria | Arquivos | Notas |
|---|---|---|---|
| M1 | **Registro de revisões (A4)** e **versão do esquema dos dados (D7)** | `study_controller.dart`, nova `review_log_repository.dart`, `progress_backup.dart`, `main.dart` (migrações) | Fundação de M3, M6 e do otimizador. **Fazer antes** de mudar o formato dos cartões |
| M2 | **Resposta digitada** (leitura em romaji→kana; significado com tolerância a erro de digitação e sinônimos dos `meanings`), com nota sugerida automaticamente (errou → "De novo"; acertou rápido → "Bom") | `flashcard.dart` (novo `AnswerField`), `kippu_kana` (tornar pública a conversão romaji→kana que já existe internamente em `_toHiragana`, em `romaji.dart`), `study_controller.dart`, `app_settings.dart` (modo: virar ou digitar) | O maior ganho pedagógico. Manter "virar" como opção |
| M3 | **Cartões problemáticos:** a partir de 6–8 erros, marcar o cartão, mostrar os detalhes e um mnemônico próprio, e listar em "Meus difíceis" | `srs_repository.dart`, `kanji_detail_page.dart`, nova `user_notes` | Usa o `lapses`, que hoje é ignorado |
| M4 | **Vocabulário em SRS:** palavras do caderno e dos módulos viram cartões (chave `w:日本|にほん`), com frente "palavra → leitura + significado" | `notebook_repository.dart`, `srs_repository.dart` (tipos de item), `study_controller.dart` (`_Item` → `StudyItem`), novo `word_card.dart` | Precisa de M1 e D7. Limite de novos separado para palavras |
| M5 | **Erros do quiz alimentam o SRS (U8):** errou uma palavra do quiz → os kanji dela vencem hoje e entram na próxima sessão | `module_quiz_page.dart`, `srs_repository.dart` | Pequeno, mas fecha o ciclo "contexto → memória" |
| M6 | **Página de estatísticas real:** retenção real (dos últimos 30 dias), previsão de revisões, mapa de calor, kanji por fase, prontidão por nível | nova `stats_page.dart`, `review_log_repository.dart` | Depende de M1 |
| M7 | **Lembrete diário local** (sem internet), num horário escolhido, com "12 revisões esperando" | `flutter_local_notifications`, `app_settings.dart`, `settings_page.dart`, `AndroidManifest.xml` (permissão de notificação no Android 13+) | O maior efeito em retenção de usuários por unidade de esforço |
| M8 | **Backup em arquivo** (compartilhar e abrir arquivo) e **backup automático semanal** numa pasta do app | `progress_backup.dart`, `settings_page.dart`, `share_plus` / `file_picker` | Resolve D4 e reduz o risco D6 |
| M9 | **Desempenho de abertura (P1, P2):** decodificar em isolate, separar os traços, índice dos níveis, estatísticas em cache | `kanji_repository.dart`, `tools/content/build_kanji.py`, `level_selection_page.dart`, `srs_repository.dart` | Medir antes e depois num aparelho real (`flutter run --profile`) |
| M10 | **Identidade Android definitiva (B7):** applicationId, keystore, ícone, versão | `build.gradle.kts`, `key.properties` (fora do git), `mipmap-*` | **Fazer antes de mandar o APK para mais gente** |
| M11 | **Nivelamento** ("já sei o N5": teste curto, ou criar os cartões já em revisão) | `study_controller.dart`, `modules_page.dart`, `module_repository.dart` | Resolve a frustração de quem não é iniciante |

### Quadrante 3: alto impacto, esforço grande (planejar)

| # | Melhoria | Arquivos/área | Notas |
|---|---|---|---|
| G1 | **Módulos e histórias do N4** (e depois N3...) | `tools/build_modules.py`, `tools/content/curated/`, `assets/modules/n4.json`, `study_controller.dart` (generalizar a trava, hoje fixa no N5) | Trabalho de conteúdo. O pipeline e as validações já existem |
| G2 | **Escuta ativa:** cartão "ouça e escolha", ditado de palavras, frase em áudio com lacuna | novo tipo de cartão, `speech*.dart` | Funciona com a voz sintetizada que já existe |
| G3 | **Frases com lacuna** a partir das `examples` (Tatoeba), revisadas no SRS | `tools/content/sentences.py`, novo tipo de item | Precisa de M4 |
| G4 | **Escrita com correção de traços:** comparar ordem, direção e posição aproximada com o KanjiVG | `stroke_order_view.dart` e um novo canvas | Os dados já estão nos JSON |
| G5 | **Trilha de gramática N5** | novo módulo, ARBs, conteúdo | Pedido explícito da visão do produto |
| G6 | **Fala:** começar por shadowing (ouvir, gravar, comparar sem nota). Reconhecimento de fala só se funcionar sem internet | `record`/`speech_to_text` | Avaliar a qualidade em ja-JP antes de prometer |
| G7 | **Tradução do conteúdo** (nomes de módulos, títulos e traduções das histórias, opções de significado, significados das palavras) para os 5 idiomas | `assets/modules`, `tools/content/curated/*.json`, `build_meanings.py` | Revisão por falantes nativos de zh/hi/ar |
| G8 | **Otimizador FSRS no aparelho** (ou atualizar para um FSRS mais novo) | `packages/kippu_srs` | Só faz sentido com uns 1.000 registros de revisão (M1). Verificar se o pacote Dart do grupo open-spaced-repetition já inclui otimização antes de escrever do zero |
| G9 | **iOS e Play Store** | `ios/`, lojas | Precisa de M10, política de privacidade e capturas de tela |

### Quadrante 4: menor impacto agora (deixar para depois)

Migrar para `hive_ce` (D5), contador de novos atômico (D1), desfazer que desmarca o dia (D3), pausar o cronômetro em segundo plano (U6), revisão espaçada de kana (U7), box própria para o caderno (D8), cartões de produção (significado → kanji), sync na nuvem.

---

## 5. Roadmap prático, sessão a sessão

Cada sessão termina com: `flutter analyze` limpo, todos os testes passando (os atuais e os novos), commit e PR. O número entre parênteses aponta para os itens acima.

### Sessão 1: blindar os dados (estabilidade)

1. Q1, toque duplo: teste que falha primeiro, depois a correção.
2. Q2, modo de teste só em debug.
3. Q3, leitura tolerante, backup validado e cópia antes de restaurar.
4. Q11, total de dias e remoção de `assets/icons`.
5. Q12, criar `test/study_controller_test.dart` cobrindo a montagem da sessão, a trava, o desfazer e a ordem.
6. **Pronto quando:** os 3 bugs confirmados (B1, B3, D2) têm teste de regressão.

### Sessão 2: tela inicial e travas honestas

1. Q4, extrair um `SessionPlanner` do `StudyController`. Painel "Hoje" mostra o que de fato vai acontecer; trava de quiz vira chamada para o quiz.
2. Q5, cadeado e explicação em N4–N1.
3. Q6, respeitar a fonte do sistema; layout testado a 1,6×.
4. Q9 e Q10, atalhos de teclado e áudio limpo.
5. **Pronto quando:** não existe mais nenhum caminho da tela inicial que leve a uma tela vazia sem explicação.

### Sessão 3: algoritmo correto e registro de revisões

1. M1, criar a box `review_log`, versão do esquema dos dados e uma migração de exemplo. Incluir no backup.
2. Q7, erros no aprendizado com efeito e reaprendizado com 3 intervalos.
3. Q8, variação nos intervalos e virada do dia às 4h (ajuste nas configurações).
4. Atualizar `docs/engineering/SRS.md` e os testes de referência.
5. **Pronto quando:** os testes mostram intervalos menores para cartões errados no aprendizado, e cada resposta gera uma linha no registro.

### Sessão 4: distribuição segura

1. M10, applicationId definitivo, keystore de release, ícone e versão.
2. M8, backup e restauração por arquivo, mais o backup automático.
3. Testar o backup do Android (desinstalar e reinstalar) e documentar.
4. M9, desempenho de abertura, medido num aparelho real.
5. **Instalar o APK no seu celular** e fazer o roteiro manual: voz do Google com e sem internet, tamanho dos toques, rolagem, digitação no dojo.
6. **Pronto quando:** existe um APK assinado que você pode mandar para outras pessoas sem risco de elas perderem o progresso depois.

### Sessão 5: recordação ativa

1. M2, modo "digitar a resposta" para leitura e significado, com nota sugerida.
2. M3, cartões problemáticos e mnemônico escrito pelo aluno.
3. M5, erros do quiz voltam para a revisão.
4. **Pronto quando:** dá para fazer uma sessão inteira sem tocar nos 4 botões de nota, e os erros reais viram revisões.

### Sessão 6: hábito e progresso visível

1. M7, lembrete diário local.
2. M6, página de estatísticas (retenção real, previsão, mapa de calor, prontidão por nível).
3. M11, nivelamento ("já sei o N5").
4. **Pronto quando:** o aluno recebe um lembrete e consegue ver se está retendo o que estuda, não só quanto estudou.

### Sessões 7 e 8: vocabulário e contexto

1. M4, palavras viram cartões revisáveis (caderno e palavras dos módulos).
2. G3, frases com lacuna a partir dos exemplos.
3. Mostrar uma frase de exemplo no verso do cartão de kanji (U9).
4. **Pronto quando:** o aluno revisa palavras e frases, e não só kanji soltos.

### Sessões 9 em diante: expansão

- G2, escuta ativa → G1, módulos N4 → G7, traduções do conteúdo → G4, escrita → G5, gramática → G6, fala → G8, otimizador → G9, lojas.

### Métricas para acompanhar a partir da Sessão 3

| Métrica | Fonte | Alvo |
|---|---|---|
| Retenção real dos cartões em revisão | `review_log` | Perto da retenção desejada (90%) |
| Revisões por dia e minutos por dia | `review_log` | Estável. Picos indicam falta de variação nos intervalos |
| % de sessões iniciadas que terminam | `review_log` | Acima de 80% |
| Cartões problemáticos ativos | `srs_cards` | Caindo com o tempo |
| Dias estudados nos últimos 30 | `study_days` | Hábito em formação |

---

### Apêndice: resultados do teste temporário (apagado)

```
P1 reaprendizado: prévias = {again: 10 min, hard: 24h, good: 24h, easy: 24h}
P2 Bom direto: +4d, dificuldade 5,16 | Errou e acertou 1 min depois: +4d, dificuldade 5,16
P2b 6× "De novo" e depois Bom: +4d
P3 sessão N4 com o N5 incompleto: total=0, wasEmpty=true, lockedNote=null
P3b "Hoje" com o módulo 1 visto e o quiz pendente: total=0, a tela inicial mostra +10
P4 restauração com new_count "3": start() lança TypeError
P4b restauração com reps "x": stats() lança TypeError (a tela inicial quebra)
P5 451 dias de estudo: totalDays=400
P6 toque duplo em GOOD: 2 cartões avaliados
```
