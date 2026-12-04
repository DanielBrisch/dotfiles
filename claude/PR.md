# Regras de PR e commit

## JIRA
- **NUNCA criar card sem aprovação explícita**
  - mostrar no chat título, tipo, prioridade e a descrição completa, e só criar depois do "pode criar" para aquele card
  - concordar com a ideia não é aprovação; aprovar um card não vale para o próximo
- **card SEMPRE no template que já vem na descrição do Jira**
  - seções, nessa ordem: Contexto, O que?, Por que?, Como?, Como garantir que irá funcionar?, Como garantir que não quebrará nada?
  - pegar o template do `defaultValue` da descrição em `/rest/api/3/issue/createmeta/<projeto>/issuetypes/<id>`, não de memória
  - não trocar por títulos próprios ("O que muda", "Evidência", "O que fazer") nem pular seção
  - prioridade vai no campo `priority` do card, não no texto
- todo PR tem um card do JIRA vinculado
- repos `Nixfin/*` no GitHub (core da ONZ): card no projeto `CB20` do `voluti-time.atlassian.net`, board 410 (https://voluti-time.atlassian.net/jira/software/projects/CB20/boards/410)
- antes de codar, o card precisa dizer o que será feito e por quê; se não disser, avisar
- o que precisa ficar documentado para sempre vai no card, não no PR
- depois da entrega, sugerir monitoramento e métrica de negócio (uso, volume, taxa de erro) e registrar as evidências no card

## PR
- pequeno e focado; uma task pode virar vários PRs
- cada PR entrega algo que funciona; nada de código sem uso (teste não conta)
- uma coisa só por PR: não misturar refatoração com mudança de comportamento, duas funcionalidades, ou correção de bug com funcionalidade
- descrição com o link do card e o contexto que ajuda a revisar
- PR em andamento abre como draft

## Commit
- um commit por PR: na branch da feature, `git commit --amend` em vez de commit novo
- título no imperativo, com a primeira letra maiúscula e até 72 caracteres
- corpo com o link do card

## Revisão
- separar o que a funcionalidade deveria fazer de como foi implementada
- PR que precisa de muita mudança recebe feedback parcial primeiro
