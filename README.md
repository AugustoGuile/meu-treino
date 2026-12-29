# Meu treino

App pessoal de academia: fichas (A, B, C), treino com cronômetro, cardio e painel.
Roda direto no navegador, instala no celular e guarda os dados no Supabase (plano gratuito).

## Arquivos
- `index.html`: o app inteiro
- `config.js`: URL e chave pública (anon) do seu projeto Supabase
- `supabase-setup.sql`: cria a tabela e as regras de segurança
- `manifest.webmanifest`, `sw.js`, `icon-*.png`: instalação no celular e uso sem sinal

## Configurar o Supabase
1. Crie um projeto em supabase.com.
2. SQL Editor > New query > cole `supabase-setup.sql` > Run.
3. Authentication > Sign In / Providers > Email: desligue "Confirm email".
4. Project Settings > API: copie a Project URL e a chave `anon` para o `config.js`.
5. Crie sua conta pelo próprio app (botão "Criar conta").
6. Depois de criar, volte em Authentication > Sign In / Providers e desligue "Allow new users to sign up", para ninguém mais criar conta.

## Hospedar no GitHub Pages
Settings > Pages > Source: "Deploy from a branch" > branch `main`, pasta `/ (root)`.
O endereço fica `https://SEU-USUARIO.github.io/NOME-DO-REPOSITORIO/`.
Em Authentication > URL Configuration do Supabase, coloque esse endereço em "Site URL".

## Instalar no celular
- Android (Chrome): menu ⋮ > Instalar app.
- iPhone (Safari): Compartilhar > Adicionar à Tela de Início.
