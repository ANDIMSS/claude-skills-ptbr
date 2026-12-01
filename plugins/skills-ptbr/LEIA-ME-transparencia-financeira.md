# Instalação da skill Transparência Financeira 360

## Claude Code local — todos os projetos
Extraia o ZIP e copie a pasta `transparencia-financeira` inteira para `%USERPROFILE%\.claude\skills\` no Windows ou `~/.claude/skills/` no Linux/macOS. O resultado precisa ser `.../skills/transparencia-financeira/SKILL.md` e a pasta `references` ao lado dele. Abra Claude Code na raiz do projeto e digite `/transparencia-financeira completo`.

## Claude Code na nuvem ou projeto compartilhado
Copie a pasta para `.claude/skills/transparencia-financeira/` dentro do repositório que a sessão cloud utilizará, mantendo os arquivos auxiliares. Disponibilize essa pasta à sessão conforme configuração do seu ambiente; uma skill pessoal local não é automaticamente carregada na nuvem. Alternativamente, use a skill habilitada na conta Claude quando a modalidade suportar sincronização. Não publique um repositório privado para instalar a skill.

## Comandos
- `/transparencia-financeira completo` — implementação sequencial do início ao fim, até os gates seguros.
- `/transparencia-financeira auditoria` — somente leitura.
- `/transparencia-financeira etapas` — confirmação entre fases.
- `/transparencia-financeira retomar` — continua pelo progresso registrado.
- `/transparencia-financeira validar` — revisa/testa implementação existente.

A skill é acionada manualmente para evitar alterações involuntárias. Não concede permissões, não instala serviços, não cria credenciais e não executa deploy. O Claude precisa de acesso aos arquivos, ferramentas e ambientes de teste do projeto. Se houver bloqueios, a skill exige relatório honesto e não marca testes como aprovados. A aplicação da Portaria depende do modelo comercial e de análise jurídica.

Documentação oficial de skills: https://code.claude.com/docs/en/skills
