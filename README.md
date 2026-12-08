# Agenda por voz

Site pessoal com login. Os dados ficam no Supabase (nuvem) e o site fica no GitHub Pages: funciona no celular, iPad e computador, sem depender de nenhum computador ligado.

## 1. Supabase (banco de dados + login)
1. Crie uma conta grátis em https://supabase.com e clique em **New project** (região: São Paulo).
2. Menu **SQL Editor** > **New query**: cole o conteúdo de `setup.sql` e clique **Run**.
3. Menu **Project Settings** > **API**: copie a **Project URL** e a chave **anon public** para o `config.js`.
4. Menu **Authentication** > **URL Configuration**: em **Site URL** coloque o endereço do site (ex.: `https://SEU-USUARIO.github.io/agenda/`).

## 2. GitHub Pages (o site)
Suba esta pasta num repositório e ative **Settings > Pages > Deploy from branch > main / (root)**.

## 3. No celular / iPad
Abra o endereço no Safari, entre com seu e-mail e senha, e toque em **Compartilhar > Adicionar à Tela de Início**.
Na primeira vez que tocar no microfone, permita o acesso.
