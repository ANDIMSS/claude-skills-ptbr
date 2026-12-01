# Segurança, testes e gates

## Segurança
Autorizar no servidor todos os endpoints, RPCs, downloads e operações; isolamento tenant/loja/usuário, RLS onde existe, grants mínimos e escopo de funções privilegiadas. Verificar IDOR, XSS (escape em HTML/PDF), CSRF conforme stack, SQL parametrizado, rate limits, assinatura e replay de webhooks, segredos só servidor, logs sanitizados, cache privado/no-store para recibo, noindex quando adequado. Não usar token de acompanhamento para listar outros pedidos sem autenticação apropriada. Não incluir dados reais em mocks. Validar concorrência, transações, integridade e idempotência. Nunca executar testes contra produção.

## Matriz mínima de testes
1. Sem cupom; cupom loja; plataforma; compartilhado; múltiplos quando permitido; frete grátis; gorjetas/adicionais; plataforma zero/negativa; terceiros; retirada; múltiplos estabelecimentos.
2. Arredondamento/rateio, limites e overflow, valores inválidos, divergência 1 centavo, desconto excessivo, dado ausente e regra expirada. Validar contrato JSON e estados.
3. Pagamento pendente/confirmado/falhou, parcial/dividido/troco conforme suporte, webhook duplicado/inválido, estorno parcial/total/excessivo/concorrente, cancelamento sem pagamento.
4. Imutabilidade e revisão de snapshot, histórico anterior, mudança de regra sem retroatividade, índices e FK cruzada, instalação limpa e upgrade de banco, rollback seguro.
5. Acesso de outro tenant, vendedor, entregador, anônimo, admin, token inválido; XSS, exportação maliciosa, acesso direto a tabela e logs sem segredo.
6. Checkout/pedido/estoque/PDV/assinaturas/gateway existentes; mobile 360px, teclado, contraste, impressão/PDF e tema. Validar UI real com navegador disponível; se não, marcar não executada.

## Execução
Detectar comandos reais no manifesto/CI/README; usar testes nativos (node:test, Vitest, Jest, pytest, PHPUnit, pgTAP, Playwright etc. conforme projeto). Não instalar dependência sem necessidade. Rodar baseline quando possível, unitários, integração, migrations locais descartáveis, lint, typecheck, build, E2E e segurança. Para Supabase, verificar que CLI e Docker estão disponíveis; somente ambiente local autorizado, nunca db push remoto. Para outros bancos, use instância descartável e verifique destino. Testar geração do instalador contra migrations se existir. Sem credenciais/serviços, mock explicitamente isolado não prova integração real.

## Gate e relatório
Para cada teste registrar comando, ambiente, resultado real, contagem e evidência resumida. Não inventar logs. Se falhou, corrigir no escopo e repetir; não desabilitar verificações. Se bloqueado, listar motivo, instrução reproduzível e fase dependente. Antes de concluir, conferir git diff, arquivos de usuários, ausência de segredos, documentação, backups/rollback. Não fazer push/merge/deploy. Não certificar adequação jurídica ou prontidão de produção sem revisão e testes.
