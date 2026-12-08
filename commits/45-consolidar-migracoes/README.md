# 45 · Consolidar as migrações faseadas no arranque

[Índice da evolução](../README.md) · [Etapa anterior](../44-documentar-modelo-final/README.md) · [Patch Git](alteracoes.patch)

A versão atual pode atualizar uma base faseada a partir da etapa 28. Se a etapa 41 estiver pendente, aplica as regras de integridade e valida o histórico antes de registar as migrações oficiais. Uma divergência reverte a operação inteira.

Com as dependências do backend instaladas, verifica a instalação de raiz, dois arranques em simultâneo e a atualização de uma base antiga. O teste usa PostgreSQL temporário.

```powershell
npm.cmd --prefix backend run test:database
```

O [guia do modelo de dados](../../docs/modelo-de-dados.md#atualizar-uma-instalação-existente) descreve a atualização de uma instalação existente.
