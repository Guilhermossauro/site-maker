# Site Maker (kit)

Kit que gera sites Rails 8 a partir de `base/` + `modelos/<id>/`. Leia o `README.md` só se precisar de detalhes.

## Para criar ou editar um site
Use o MCP `sitemaker` (instruções vêm com ele). Sem MCP, use `ruby bin/sitemaker ajuda`. Dentro de um site, siga o `CLAUDE.md` do site.

## Para mexer no próprio kit
- `lib/sitemaker.rb` + `lib/sitemaker/*.rb`: só biblioteca padrão do Ruby (precisa rodar sem Bundler).
- Validação de verdade mora no Rails da base (`base/app/models/negocio.rb`, `bloco.rb`, `pagina.rb`, `base/lib/tasks/sitemaker.rake`). O kit não duplica regras: grava, roda `bin/rails sitemaker:validar FORMATO=json` e desfaz se falhar.
- Modelo = `modelo.yml` (nome, descricao, negocio), `paginas/*.yml`, `dados_iniciais.yml`, `arquivos/` opcional. YAML: textos com vírgula entre aspas.
- Depois de mudar a base ou um modelo: `cd base && ruby bin/rails test` e `TESTES_RAILS=1 ruby test/kit_test.rb`.
- Windows: sempre chame Ruby como `ruby bin/rails ...` / `RbConfig.ruby`, nunca dependa de shebang.
- Bundler: `base/.bundle/config` (só ASCII) e `Sitemaker.rodar_ruby` usam `BUNDLE_VERSION=system`: a troca automática de versão do Bundler quebra no Windows com Ruby em pasta com espaço.
- Versões: `base/lib/sitemaker_versoes.rb` (só stdlib) é usado pelo site e pelo kit. `Site#com_validacao` cria uma versão antes de gravar.
- SEO: regras e dados estruturados em `base/app/models/seo.rb`; checagem em `bin/rails sitemaker:seo FORMATO=json`.
- Criação em etapas: `estilos.yml` (estilos), `base/config/modulos.yml` (ferramentas e dependências, lido também pelo Rails),
  `Gerador.novo_site(estilo:, modulos:, negocio:)`. O Studio manda tudo num JSON (`novo --config arquivo.json`).
- Animações: `visual.animacoes` (lista em `Sitemaker::Animacoes` e `Negocio::ANIMACOES`, mantenha iguais); efeitos em
  `base/app/javascript/controllers/animacoes_controller.js` + `movimento.js`; Lenis em `base/vendor/javascript/lenis.js`.
- Efeitos por bloco e fundos animados: catálogo em `base/config/efeitos.yml` (validado por `Efeitos` no Rails); a regra de sugestão de fundo
  existe no Rails (`Efeitos.sugestoes`), no kit (`Animacoes.fundo_sugerido`, usado ao criar site) e no Studio (`fundoSugerido`): mantenha iguais.
  Fundos com `shader: true` são WebGL em `controllers/shaders.js` (um contexto só por página); o CSS dos fundos fica em `fundos.css`.
- Fontes: `base/config/fontes.yml` + arquivos em `base/public/fontes` (OFL). negocio.yml guarda a `familia`; `Fontes.css` declara só as usadas.
  Estilos (`estilos.yml`) têm `fontes.titulos/texto` e `fundo`. O Studio usa os mesmos fundos.css/fundos.js/shaders.js e fontes na prévia
  (importmap no `studio/index.html`; mudou o importmap, refaça o hash sha256 do CSP). Galeria de visual: `galeriaVisual` em `studio/renderer.js`,
  serve ao Novo site e ao "🎨 Mudar visual" (`ruby bin/sitemaker configurar <site> --config arquivo.json`).
  Páginas prontas do editor: `base/config/paginas_prontas.yml`. Seções prontas (biblioteca do editor): `base/config/secoes_prontas.yml`
  (classe `SecoesProntas`; o teste da base confere que todas são válidas). Modo escuro: `visual.modo_escuro` + `Cor` (app/models/cor.rb).
- Excluir site: `Sitemaker::Lixeira` (`excluir <site> --confirmar <site> [--de-vez]`, `lixeira`, `recuperar <id>`, `esvaziar-lixeira`).
  Vai para `<pasta dos sites>/_lixeira`. De propósito NÃO existe no MCP: só a pessoa exclui site (Studio ou linha de comando).
- Abertura ao carregar (`visual.abertura`, `abertura_controller.js`) e trilha da rolagem (`visual.trilha`, `trilha_controller.js`):
  catálogo nas listas `abertura` e `trilha` do mesmo `efeitos.yml`. O `<head>` (script_animacoes) decide se a abertura toca (html.abrindo).
- Sites antigos: `Atualizador` (`ruby bin/sitemaker atualizar <site>`, MCP `atualizar_site`) usa `.sitemaker/base.txt` para trocar só o que
  o site não mudou. Arquivo novo na base que precisa ir para sites antigos: nada a fazer, o atualizador adiciona.
- Modelo novo: inclua `negocio.seo` (tipo schema.org da lista `Negocio::TIPOS_SCHEMA`, palavras_chave) e `descricao` de 70 a 160 caracteres.
- Outras IAs: `AGENTS.md` (Codex, Antigravity, Cursor...) é cópia do `CLAUDE.md`, no kit e na base; `GEMINI.md` importa o `AGENTS.md`.
  Mudou um CLAUDE.md? Copie para o AGENTS.md ao lado (o teste confere). Ligar o MCP nelas: `Sitemaker::Conectores`
  (`ruby bin/sitemaker conexoes` / `conectar <id>`), usado pelo Studio e pelo `instalador/configurar.rb`.
- IA e economia de tokens (0.10.0): `Briefing` (lib/sitemaker/briefing.rb, sem IA; detecção de modelo pelas `palavras` de `textos.yml`),
  `Textos` (textos.yml: todo modelo precisa de um segmento lá, o teste confere), `Imagens` + `base/lib/sitemaker_imagens.rb` (SVG, stdlib),
  `Tokens`/`Cache` (lib/sitemaker/economia.rb, chamados em `MCP#chamar`; ferramentas de leitura em `MCP::LEITURA` ganham `se_mudou`).
  Validador de código: `Codigo` na base, dentro do `sitemaker:validar` (chave `erros_codigo` por arquivo). `Site#com_validacao` só bloqueia
  erro de código do arquivo que mudou. Mudou o `Codigo`? O teste da base exige zero erro na própria base (sem falso alarme).
- Publicar (0.11.0): `Publicacao` + `Hospedagem` (Netlify, Vercel, GitHub, Cloudflare via `npx wrangler@4`) em lib/sitemaker/publicar.rb,
  só Net::HTTP. Fluxo: `preparar` (cria site/projeto/repo, descobre a URL) -> `exportar` (rake `sitemaker:exportar` do site, com URL e BASE)
  -> ZIP no histórico (`.sitemaker/publicacao/historico`) -> `enviar`. Tokens em `~/.sitemaker/credenciais.json` (`Credenciais`), nunca no site
  nem no MCP. `SITEMAKER_API_NETLIFY|VERCEL|GITHUB` trocam a API (testes usam servidor falso). ZIP: `Sitemaker::Zip` (stdlib, Deflate).
  Backup completo com banco: `Backup` (VACUUM INTO, `<sites>/_backups`). Vercel Hobby e GitHub Pages não permitem uso comercial: avise.
