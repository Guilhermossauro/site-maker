# Site Maker

Gerador de sites Rails 8 com aplicativo desktop, editor visual e servidor MCP. Cada site parte de uma base comum e de um modelo de negócio. Depois da criação, pode ser editado no navegador ou por ferramentas conectadas ao MCP.

## Primeiros passos

No Windows, instale Ruby 3.3+ com DevKit e Node.js. Na pasta do projeto:

```powershell
cd studio
npm ci
cd ..
./iniciar-studio.bat
```

O Studio conduz a criação em quatro etapas: **Modelo**, **Visual**, **Ferramentas** e **Criar**. Também aceita um briefing colado como texto; a leitura inicial é feita por regras locais, sem chamada a uma IA. Revise os dados sugeridos antes de publicar.

Pelo terminal, depois de instalar as gems com `bundle install` na pasta `base/`:

```powershell
ruby bin/sitemaker modelos
ruby bin/sitemaker estilos
ruby bin/sitemaker novo minha-academia --modelo academia --nome "Minha Academia"
cd ../sites/minha-academia
ruby bin/rails server
```

O site abre em `http://localhost:3000`; o editor fica em `/editor`, o painel em `/painel` e a área do cliente em `/conta`. A pasta `sites/` fica ao lado deste projeto por padrão e pode ser alterada no Studio. Use `ruby bin/sitemaker ajuda` para consultar os demais comandos.

## Estrutura

| Caminho | Função |
| --- | --- |
| `base/` | Aplicação Rails compartilhada, editor, painel, módulos e validação. |
| `modelos/` | 18 modelos em YAML com páginas e dados iniciais. |
| `studio/` | Aplicativo desktop em Electron. |
| `bin/` e `lib/` | CLI, gerador, MCP, exportação e publicação. |
| `estilos.yml` e `textos.yml` | Aparência e conteúdo inicial por segmento. |
| `test/` | Testes do kit e dos modelos. |
| `publicar/` | Integração opcional de pedidos com planilha para publicação estática. |

## Recursos

- Páginas montadas com blocos editáveis, temas, fontes locais e efeitos de movimento.
- Catálogo, pedidos, agenda, cadastro e conteúdos ativados por módulo.
- Painel do negócio e área do cliente conforme os módulos escolhidos.
- Metadados por página, sitemap e verificação de SEO.
- Histórico de versões de arquivos e backup completo separado, que inclui o banco.
- Exportação estática e opções de publicação. Login, painel e banco exigem uma hospedagem Rails; na exportação estática, ações dependentes do servidor seguem os fluxos alternativos configurados.

Veja [as telas do sistema](docs/TELAS.md). Para detalhes de configuração e comandos, consulte a [referência original](docs/REFERENCIA-ORIGINAL.md).

## Testes

```powershell
ruby test/kit_test.rb
cd base
ruby bin/rails test
```

Mudanças em `base/` valem para novos sites. Para atualizar um site existente, simule primeiro com `ruby bin/sitemaker atualizar <site> --simular`.

## Sobre este pacote

Este ZIP contém o código do gerador, pronto para extrair e enviar ao GitHub. Sites de clientes, bancos locais, uploads, backups, credenciais, dependências instaladas e executáveis do instalador não estão incluídos. O ZIP de um site publicado é gerado separadamente pelo comando `exportar`.
