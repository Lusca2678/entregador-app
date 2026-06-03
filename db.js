# 🛵 Entregador - Controle de Ganhos
## Como colocar no ar com banco de dados gratuito

---

## O que você vai usar (tudo grátis)

| Serviço | Para quê |
|---------|----------|
| **Netlify** | Hospedar o site |
| **Supabase** | Banco de dados na nuvem |
| **GitHub** | Guardar os arquivos |

---

## PASSO 1 — Criar o banco no Supabase

1. Acesse **https://supabase.com** → clique em **Start your project**
2. Login com Google ou GitHub
3. Clique em **New project**
   - Nome: `entregador`
   - Senha: crie uma qualquer (não vai precisar dela)
   - Region: **South America (São Paulo)**
4. Aguarde ~2 minutos
5. No menu lateral: **SQL Editor → New query**
6. **Copie todo o conteúdo do arquivo `schema.sql`**, cole e clique **Run**
   - Deve aparecer: *"Success. No rows returned"*

### Pegar as chaves
Vá em **Project Settings → API** e anote:
- **Project URL** → algo como `https://xyzxyz.supabase.co`
- Chave **service_role** (em "Project API keys") → começa com `eyJ...` (a mais longa)

---

## PASSO 2 — Subir os arquivos no GitHub

1. Acesse **https://github.com** e faça login
2. Clique em **+** → **New repository**
   - Nome: `entregador-app`
   - Clique em **Create repository**
3. Na página do repositório clique em **uploading an existing file**
4. Arraste **todos os arquivos desta pasta** para a área de upload:
   ```
   netlify.toml
   package.json
   schema.sql
   netlify/
   public/
   ```
5. Clique em **Commit changes**

---

## PASSO 3 — Deploy no Netlify

1. Acesse **https://netlify.com** → login com GitHub
2. Clique em **Add new site → Import an existing project → GitHub**
3. Selecione o repositório `entregador-app`
4. Configurações de build:
   - **Publish directory**: `public`
   - Deixe o resto em branco
5. Clique em **Deploy site**

### Adicionar as variáveis de ambiente
1. No painel do site: **Site configuration → Environment variables**
2. Clique em **Add a variable** e adicione **3 variáveis**:

| Variável | Valor |
|----------|-------|
| `SUPABASE_URL` | A URL do projeto (ex: `https://xyzxyz.supabase.co`) |
| `SUPABASE_SERVICE_KEY` | A chave **service_role** (a mais longa) |
| `JWT_SECRET` | Qualquer texto longo (ex: `minha-chave-secreta-2025`) |

3. Após salvar as 3 variáveis: **Deploys → Trigger deploy → Deploy site**

---

## PASSO 4 — Pronto! 🎉

Acesse a URL do Netlify. O app vai:
- Carregar os dados do banco ao abrir
- Salvar automaticamente no banco ao registrar qualquer valor
- Mostrar **✓ Sincronizado** quando os dados foram salvos na nuvem
- Mostrar **⚠ Offline** se estiver sem internet (dados ficam salvos no dispositivo)

---

## Como os dados ficam sincronizados

```
Celular  ──┐
           ├──► Banco Supabase ◄──► qualquer dispositivo
Computador─┘
```

Ao abrir o app em qualquer dispositivo ele carrega os dados mais recentes do banco automaticamente.

---

## Problemas comuns

**Dados não aparecem** → Verifique se as 3 variáveis de ambiente estão corretas e fez redeploy.

**"service_role" não encontrada** → No Supabase: Project Settings → API → role "service_role" (não usar a "anon").

**Tabela não existe** → Rode o `schema.sql` novamente no Supabase SQL Editor.
