# Casa Nova

Site de imobiliária desenvolvido como Prova de Aptidão Profissional (PAP).
Os visitantes podem consultar os imóveis disponíveis para compra ou arrendamento, e os clientes registados podem publicar os seus próprios imóveis através de um painel. Um administrador revê e aprova cada anúncio antes de ser publicado.

- **Autor:** _(nome)_
- **Escola / Curso:** _(escola e curso)_
- **Ano letivo:** _(ano)_

## Estado do projeto

Protótipo do front-end (versão 3). As páginas estão feitas e funcionam no navegador, mas os imóveis apresentados são **dados de exemplo** (`js/app.js` e `js/admin.js`). A ligação à base de dados MySQL ainda não está feita.

## Tecnologias

- HTML5, CSS3 e JavaScript
- Bootstrap 5 (e Bootstrap Icons)
- MySQL (base de dados `gestao_imoveis`)
- Figma (protótipo e design)

## Funcionalidades

**Visitante**
- Ver imóveis em destaque e pesquisar por localidade e tipologia
- Lista de imóveis com filtros (tipologia, localidade, quartos, casas de banho)
- Página de detalhe de cada imóvel

**Cliente (área do cliente)**
- Registo e início de sessão
- Painel "Os meus imóveis" com o estado de cada anúncio
- Formulário para adicionar um imóvel

**Administrador**
- Lista de anúncios pendentes, com aprovar e rejeitar
- Gestão de utilizadores

## Estrutura do repositório

```
.
├── index.html               Página inicial
├── imoveis.html             Lista de imóveis com filtros
├── imovel.html              Detalhe de um imóvel
├── registo.html             Registo de utilizador
├── entrar.html              Início de sessão
├── painel.html              Painel do cliente
├── adicionar.html           Adicionar imóvel
├── admin.html               Administração: anúncios
├── admin-utilizadores.html  Administração: utilizadores
├── css/                     Estilos (estilo.css, admin.css)
├── js/                      Scripts (app.js, admin.js)
├── img/                     Imagens
└── gestao_imoveis.sql       Exportação da base de dados
```

## Base de dados

Base de dados MySQL `gestao_imoveis`, com as tabelas:

| Tabela | Descrição |
|---|---|
| `utilizador` | Clientes e administradores |
| `imovel` | Anúncios (título, preço, morada, área, quartos, casas de banho, estado, aprovação) |
| `imagem` | Fotografias de cada imóvel |
| `localidade` | Localidades |
| `tipologia` | Tipologias (T1, T2, T3, Moradia...) |
| `transacao` | Tipo de anúncio (comprar ou arrendar) |

Um utilizador publica vários imóveis; cada imóvel tem uma localidade, uma tipologia, uma transação e várias imagens.

### Importar a base de dados

1. Abrir o MySQL Workbench e ligar ao servidor.
2. Ir a **Server → Data Import**.
3. Escolher **Import from Self-Contained File** e selecionar `gestao_imoveis.sql`.
4. Se a base `gestao_imoveis` ainda não existir, criá-la antes (`CREATE DATABASE gestao_imoveis;`) e escolhê-la em "Default Target Schema".
5. Clicar em **Start Import**.

## Como ver o site

O site é estático. Basta clonar o repositório e abrir o `index.html` no navegador.

```
git clone https://github.com/goncalojasilva08-alt/PAP.git
```

## Próximos passos

- Ligar o site à base de dados (listagens, registo, início de sessão, anúncios)
- Proteger as páginas de administração
- Favoritos (coração nos cartões dos imóveis)
