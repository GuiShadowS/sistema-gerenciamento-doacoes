# DoaGestão — Sistema de Gerenciamento de Doações

Versão 2.0 do projeto acadêmico, agora utilizando o **framework Bootstrap 5.3**.

## Funcionalidades
- Dashboard com indicadores;
- Cadastro de doações;
- Cadastro de doadores;
- Consulta de estoque;
- Histórico de movimentações;
- Pesquisa de doações;
- Interface responsiva;
- Modais e navegação responsiva com Bootstrap;
- Persistência local com `localStorage`.

## Tecnologias
- HTML5 semântico
- CSS3
- JavaScript
- Bootstrap 5.3.3
- Git/GitHub

O Bootstrap é carregado por CDN. A documentação oficial apresenta o framework como um toolkit front-end e fornece o uso por CDN, além de componentes responsivos como navbar, modal e formulários. 

## Como executar
1. Baixe ou clone o repositório.
2. Abra `index.html` em um navegador moderno.
3. É recomendável usar o Live Server do VS Code.

## Estrutura
```text
DoaGestao/
├── index.html
├── css/
│   └── style.css
├── js/
│   └── app.js
├── README.md
└── .gitignore
```

## Observação
Esta é uma solução inicial/protótipo. Os dados ficam no navegador usando `localStorage`. Uma evolução futura deve utilizar banco de dados, API REST, autenticação e controle de permissões.

## Objetivo acadêmico
Aplicar conceitos de desenvolvimento web, framework, responsividade, acessibilidade, organização de código e controle de versão ao problema real de gerenciamento de doações não alimentícias.
