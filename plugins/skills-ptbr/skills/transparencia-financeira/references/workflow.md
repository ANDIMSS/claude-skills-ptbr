# Fluxo universal de implementação

## F01 — Inventário e diagnóstico
- Mapear projeto e limites: aplicação única/monorepo, stack/versionamento, banco e migrações, autenticação, RBAC, tenants, design tokens, catálogo, carrinho, checkout, pedidos, PDV, serviços, logística, pagamentos, assinatura, promoções, relatórios, fiscal, impressão, webhooks e testes. Identificar arquivos reais e chamadas, incluindo definições SQL substituídas por migrations posteriores.
- Rastrear um pedido da cotação à liquidação: quem vende, quem cobra, quem recebe, quem entrega, quem custeia descontos; distinguir taxa cobrada, receita atribuída e pagamento efetivo. Identificar venda direta, marketplace, assinatura fixa, comissão, híbrido, serviço sem entrega, entrega própria/terceirizada e múltiplos vendedores. Não presumir que frete equivale à remuneração.
- Classificar escopo normativo usando legal.md. Mapear lacunas e dependências. Fazer baseline dos testes existentes quando seguro. Se projeto vazio, modelar MVP compatível com requisitos fornecidos; não inventar marca ou tarifas. Se não existe venda, não forçar módulo.
- Aceite: mapa de fluxos e arquivos, riscos e decisões com evidências; sem alterações operacionais.

## F02 — Contexto e plano
Reusar ou criar documentos de requisitos, arquitetura, design, regras, backlog e memória. Especificar dados, permissões, telas, critérios, limites, compatibilidade e rollback. Criar matriz requisito → arquivo → teste → estado. Definir escopo mínimo sem introduzir novos modelos de cobrança. Aceite: plano rastreável e decisões pendentes explícitas.

## F03 — Dados e migrations
Modelar conforme finance.md, reutilizando tabelas e tipos. Migrations aditivas, índices de FK, constraints, isolamento e acesso mínimo; versionamento de regras e snapshots; eventos imutáveis com revisão de retenção/anonimização. Sem backfill inventado. Não modificar pedidos históricos; ausência de snapshot = indisponível. Suportar evolução de pendente para completo mediante nova revisão imutável, com identidade composta e sequência única, sem sobrescrever. Atualizar instalador/seed de teste se existentes. Testar upgrade a partir do schema antigo e instalação limpa, rollback e RLS em ambiente descartável. Aceite: banco validado, histórico intacto; se não executar, fase não validada.

## F04 — Motor e conciliação
Implementar funções puras e integração com fonte de verdade existente. Validar precisão, limites, entradas independentes, estados desconhecidos, desconto, alocação por participante, múltiplos vendedores, terceiros, estornos e eventos. Usar testes unitários e fixtures compartilhadas entre linguagens. Não criar duas implementações divergentes. Aceite: cenários de finance.md e validation.md passam.

## F05 — Promoções e pagamentos
Adaptar cadastro de cupons e políticas existentes: origem loja/plataforma/compartilhado, vigência, limites, cumulatividade e frete grátis. Manter gateways, contratos e mensalidades. Verificar valores confirmados, identidade do evento e moeda, assinaturas de webhook e idempotência. Não ativar split ou subsídio real novo. Tratar confirmação manual auditável, pagamentos parciais/divididos e troco quando existentes. Aceite: testes de integração/sandbox sem movimentação real.

## F06 — Checkout e pedidos
Integrar cotação transparente com total final, apresentar mudanças e exigir nova confirmação se cotação mudou. Persistir snapshot atômico com pedido e estoque, usando versão vigente. Não bloquear consulta de pedidos legados; não emitir recibo validado com dados incompletos. Testar carrinho, pagamento, estoque, retirada/entrega e acessibilidade. Aceite: fluxo existente continua funcionando e valores batem com backend.

## F07 — Recibo digital
Implementar projeção JSON versionada, HTML/CSS ou componente nativo, impressão A4, salvar PDF e formato térmico se suportado. Usar dados autorizados do snapshot e pagamentos, sem segredos/PII desnecessários. Distinguir documento de cotação, recibo pago, estorno e cancelamento. Não chamar recibo de NF-e/NFC-e/NFS-e. Aceite: testes de impressão, acesso, XSS, histórico e mobile.

## F08 — Administração e demais perfis
Integrar menus, permissões e relatórios existentes. Dono/admin configura regras futuras, revisa divergências e consulta extratos; operador mantém restrições; prestador vê apenas seu próprio valor; superadmin com escopo auditado. Não criar novos papéis privilegiados por conveniência. Relatórios com filtros, exportação autorizada e estados de pagamento/repasse separados. Aceite: isolamento e indicadores reconciliados.

## F09 — Segurança, testes e regressão
Executar testes previstos em validation.md e CI do projeto em ambiente autorizado. Corrigir falhas do escopo. Não alterar testes para mascarar bugs. Revisar migrations, permissões, dependências, acessibilidade, performance, concorrência e recuperação. Aceite: evidência real de execução; bloqueios explícitos.

## F10 — Entrega
Atualizar manual de uso, configuração por perfil, contrato, instruções de instalação e upgrade, plano de rollback, checklist de produção e revisão legal. Confirmar diff e branch; não publicar. Relatório de requisitos atendidos, não aplicáveis, pendentes e testes reais. Pronto para revisão, não declarar produção pronta se gates falharem.
