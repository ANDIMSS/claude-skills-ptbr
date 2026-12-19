# Skills PT-BR para Claude Code

Skills em português para quem cria apps com IA e quer checar o projeto antes de lançar.

| Skill | O que faz | Como chamar |
|---|---|---|
| `revisar-seguranca` | Varre o projeto atrás de chaves vazando, rotas sem autenticação, tabelas Supabase sem RLS, SQL injection, CORS aberto, `.env` versionado e dependências vulneráveis. Entrega relatório com gravidade e correção. | `/revisar-seguranca` ou "revisa a segurança" |
| `auditoria-111` | Audita o projeto contra 111 conceitos de engenharia (segredos, permissões, backup, idempotência, migrations, timeouts, custo, alertas...). Modos `top15`, `completa`, `grupo <nome>`, `explicar <n>`. | `/auditoria-111 top15` |
| `arquivos-de-contexto` | Cria, audita e mantém os 6 arquivos de contexto (prd, architecture, rules, design, task, memory) em `docs/contexto/` e liga o agente a eles pelo `CLAUDE.md`. | `/arquivos-de-contexto` |
| `llm-council` | Leva uma decisão difícil para um conselho de 5 conselheiros independentes, que se revisam às cegas; um presidente dá o veredito final. Skill de terceiros (MIT, Gabriel Gouvêa — [gouveaero/llm-council](https://github.com/gouveaero/llm-council)). | `/llm-council` ou "leva pro conselho" |
| Pacote de design e animação (20 skills) | `animate`, `animate-expo`, `animation-performance`, `animation-vocabulary`, `apple-design`, `ask-emil`, `ask-sonner`, `break-ui`, `choreograph`, `emil-design-eng`, `find-animation-opportunities`, `gestures`, `improve-animations`, `learn-taste`, `mobile-native`, `pick-ui-library`, `prototype`, `remove-animations`, `review-animations`, `write-swift`. Animação, polimento de UI, mobile e Swift (em inglês). Skills de terceiros (MIT, Emil Kowalski — [emilkowalski/skills](https://github.com/emilkowalski/skills)). | `/animate`, `/break-ui`, `/review-animations`... |
| Stack de design e motion (14 skills) | Motion: `motion-foundations`, `motion-patterns`, `motion-advanced`. Acabamento: `make-interfaces-feel-better`, `design-spells`. Design system: `design-system`, `design-system-patterns`, `ui-pattern`. Qualidade: `ui-review`, `accessibility-compliance`. SEO, conteúdo e mídia: `seo`, `article-writing`, `fal-ai-media` (precisa do MCP da fal.ai, pago), `deep-research` (precisa dos MCPs firecrawl e exa). Em inglês. Skills de terceiros, todas MIT: Affaan Mustafa ([affaan-m/ECC](https://github.com/affaan-m/ECC)), Seth Hobson ([wshobson/agents](https://github.com/wshobson/agents)) e [sickn33/agentic-awesome-skills](https://github.com/sickn33/agentic-awesome-skills) (`ui-pattern` e `ui-review` vêm de [bitjaru/styleseed](https://github.com/bitjaru/styleseed)). | `/motion-patterns`, `/ui-review`, `/seo`... |
| `transparencia-financeira` | Audita e implementa transparência tarifária, conciliação, recibos digitais e painéis financeiros em projeto existente, com referência à Portaria Senacon/MJSP 61/2026 quando aplicável. Só roda manualmente. | `/transparencia-financeira [completo\|auditoria\|etapas\|retomar\|validar]` |

## Instalar (recomendado: plugin)

No Claude Code:

```
/plugin marketplace add ANDIMSS/claude-skills-ptbr
/plugin install skills-ptbr@skills-ptbr
```

## Instalar manualmente

```bash
git clone https://github.com/ANDIMSS/claude-skills-ptbr
cp -r claude-skills-ptbr/plugins/skills-ptbr/skills/* ~/.claude/skills/
```

Reinicie o Claude Code depois de copiar.

## Licença

MIT
