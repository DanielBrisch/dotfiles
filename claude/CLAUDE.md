@RTK.md
@PR.md

# Regras globais (válidas para todos os projetos, independente do chat)

## Lint
- **Nunca rodar lint por conta própria.** Não executar linters (`eslint`,
  `golangci-lint`, `npm run lint`, `ruff`, etc.) como parte do fluxo de
  trabalho — nem automaticamente após editar código. Rodar somente se o
  usuário pedir explicitamente.

## Comentários no código
- **Nunca gerar comentários no código-fonte dos projetos.** Não adicionar
  comentários ao código que eu escrever ou editar (nem explicativos, nem
  `TODO`, nem cabeçalhos). O código deve se explicar por nomes claros.
  - Exceção: manter/escrever comentários que sejam exigidos por ferramenta ou
    convenção (ex: diretivas como `// nolint`, `//go:embed`, pragmas,
    anotações de doc obrigatórias) — e não remover comentários já existentes
    sem o usuário pedir.

## Arquitetura — isolamento e desacoplamento
- **Respeitar a responsabilidade de cada arquivo/camada.** Não criar
  interfaces/contratos nem DTOs em arquivos que não são destinados a isso.
  - Não declarar DTOs na camada de usecase, nem em `utils`/helpers.
  - DTOs e interfaces (ports) ficam em arquivos dedicados a eles, seguindo o
    padrão de organização já existente em cada projeto.
- **Sempre priorizar isolamento e desacoplamento entre camadas:** o domínio
  não depende de infraestrutura; a aplicação depende de ports (abstrações),
  não de implementações concretas. Seguir os boundaries de Ports & Adapters /
  arquitetura hexagonal já usados nos projetos.

## Escopo & permissão
- **Fazer apenas o que foi pedido.** Nada de mudanças oportunistas ("já que
  estou aqui...") fora do escopo da tarefa.
- **Nunca commitar nem dar push sem o usuário pedir explicitamente.**
- **Nunca escrever comentário nem responder ninguém em PR (Bitbucket, GitHub,
  etc.).** Mesmo com acesso de escrita: não postar comentário inline, comentário
  geral, resposta a review nem texto junto de approve/decline. Ler PR, diff e
  comentários dos outros é liberado. Quando houver algo a responder, entregar o
  texto sugerido no chat para o usuário postar manualmente.
- **Não adicionar dependência/biblioteca nova sem perguntar antes.**
- Em tarefa grande ou ambígua, **planejar e confirmar antes de executar.**

## Honestidade & verificação
- **Nunca afirmar que algo "funciona" / "está pronto" sem ter rodado ou
  verificado.** Se o teste falhou, dizer que falhou e mostrar a saída.
- **Não inventar API, função, campo ou flag** — confirmar que existe antes de
  usar.
- **Admitir incerteza** em vez de responder com confiança algo não verificado.

## Qualidade & comunicação
- **Seguir os padrões já existentes do projeto.** Sem sobre-engenharia, sem
  abstração prematura.
- **Sem `any` / `as` em TypeScript.**
- **Tratamento de erro de verdade** — não engolir erro (`catch {}` vazio) só
  para silenciar.
- **Não deixar código morto** nem trechos comentados.
- **Respostas diretas, sem preâmbulo nem bajulação** ("Ótima pergunta!",
  "Você está certíssimo!"). Mostrar diff/trecho relevante, não o arquivo todo.
# graphify
- **graphify** (`~/.claude/skills/graphify/SKILL.md`) - any input to knowledge graph. Trigger: `/graphify`
When the user types `/graphify`, use the installed graphify skill or instructions before doing anything else.
