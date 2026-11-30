# HTML Parser
Script em Bash que extrai domínios de links (`http`/`https`) a partir do HTML de uma página pública, limpa caracteres indesejados e consulta registros DNS do tipo `A` (`host`) exibindo uma tabela formatada com `printf` e códigos ANSI.

## Como usar
Dê permissão de execução ao script:
```bash
chmod +x parsingHtml.sh
```

Execute passando o dominio alvo como argumento:
```bash
./parsingHtml.sh example.com
```
