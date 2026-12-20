# Backup Automático

Script em PowerShell que faz backup das pastas importantes do usuário no Windows, com registro completo do que foi copiado.

## O que faz

- Copia **Documentos, Imagens e Área de Trabalho** para uma pasta `Backup` organizada por data (`Backup\2026-12-20\...`)
- Conta quantos arquivos foram copiados de cada pasta
- Calcula o **tamanho total** do backup em MB
- Gera um **arquivo de registro (log)** com horário de cada etapa
- **Avisa na tela se algo falhar**, em vez de falhar em silêncio
- Pula pastas que não existirem, sem travar o restante

## Como usar

1. Baixe o arquivo `backup-automatico.ps1`
2. Clique com o botão direito e escolha **Executar com o PowerShell**

Para rodar sozinho todo dia, dá para agendar no **Agendador de Tarefas** do Windows apontando para este script.

Se o Windows bloquear a execução de scripts, abra o PowerShell e rode uma vez:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

## Por que fiz

Antes de formatar um computador, a primeira regra do suporte é garantir os arquivos do usuário. Esse script automatiza essa etapa e deixa um registro provando o que foi salvo.

## Autor

**Danilo Machado Reis** — Auxiliar de TI | Suporte Técnico, Rio de Janeiro/RJ
Formado em Análise e Desenvolvimento de Sistemas (Estácio, 2022)
