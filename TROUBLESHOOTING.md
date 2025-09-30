# 🔧 Solução de Problemas - "Failed to fetch"

## 🚨 Erro Comum: "Failed to fetch" no createSandbox

### 📋 Diagnóstico do Problema

O erro "Failed to fetch" indica que a aplicação não consegue se conectar com as APIs necessárias. Isso pode acontecer por vários motivos:

### 🔍 Possíveis Causas:

1. **❌ APIs Keys Inválidas ou Expiradas**
2. **🌐 Problemas de Conectividade**
3. **🚫 Firewall/Antivírus Bloqueando**
4. **⚙️ Configuração Incorreta**
5. **💳 Limite de Cota das APIs Excedido**

### 🛠️ Soluções Passo a Passo:

#### 1. **Verificar APIs Keys**
```bash
# Abra o arquivo .env.local
# Verifique se todas as chaves estão corretas:

E2B_API_KEY=sua_chave_e2b        # ✅ Obrigatória
FIRECRAWL_API_KEY=sua_chave      # ✅ Obrigatória  
OPENAI_API_KEY=sua_chave         # ✅ Recomendada
GROQ_API_KEY=sua_chave           # ⚪ Opcional
GOOGLE_API_KEY=sua_chave         # ⚪ Opcional
```

#### 2. **Testar Conectividade**
- Acesse: `http://localhost:3001/api/health`
- Deve mostrar status das APIs e conexões

#### 3. **Verificar Logs no Console**
- Abra DevTools (F12)
- Vá na aba Console
- Procure por erros detalhados
- Procure por mensagens começando com `[createSandbox]`

#### 4. **Verificar APIs Específicas**

##### **E2B (Sandbox)**
- Visite: https://e2b.dev
- Confirme se sua chave ainda é válida
- Verifique se tem créditos disponíveis

##### **Firecrawl (Web Scraping)**
- Visite: https://firecrawl.dev
- Confirme status da conta
- Verifique limites de uso

##### **OpenAI**
- Visite: https://platform.openai.com
- Verifique billing e usage
- Confirme se a chave tem permissões

### 🚀 Soluções Rápidas:

#### **Solução 1: Restart Completo**
```bash
# 1. Pare o servidor (Ctrl+C)
# 2. Execute:
npm run dev
```

#### **Solução 2: Limpar Cache**
```bash
# 1. Pare o servidor
# 2. Execute:
rm -rf .next
npm run dev
```

#### **Solução 3: Verificar Firewall**
- Temporariamente desabilite antivírus/firewall
- Teste se a aplicação funciona
- Se funcionar, adicione exceção para Node.js

#### **Solução 4: Usar Proxy/VPN**
- Se estiver em rede corporativa
- Teste com conexão móvel
- Configure proxy se necessário

### 🔧 Debug Avançado:

#### **Verificar Network Tab**
1. Abra DevTools (F12)
2. Vá na aba Network
3. Tente criar um sandbox
4. Observe as requisições que falham
5. Clique na requisição com erro
6. Veja detalhes da resposta

#### **Verificar se APIs estão Online**
- E2B Status: https://status.e2b.dev
- OpenAI Status: https://status.openai.com
- Verifique se há manutenções programadas

### 📝 Logs Úteis para Debug:

```javascript
// No Console do navegador, você verá:
[createSandbox] Starting sandbox creation...
[createSandbox] Making request to /api/create-ai-sandbox...
[createSandbox] Base URL: http://localhost:3001
[createSandbox] Response status: 200/400/500
[createSandbox] Response data: {...}
```

### 🆘 Se Nada Funcionar:

1. **Copie todos os logs de erro**
2. **Verifique o arquivo de log do npm** (caminho mostrado no erro)
3. **Teste com chaves API diferentes**
4. **Verifique se todas as dependências estão instaladas**:
   ```bash
   npm install
   ```

### ✅ Teste de Funcionamento:

Se tudo estiver funcionando, você verá:
```
✅ Sandbox created successfully!
✅ Sandbox ID: [ID único]
✅ URL: https://[sandbox].e2b.app
```

### 🔄 Status dos Serviços:

Para verificar se todos os serviços estão funcionando:
1. Acesse `http://localhost:3001/api/health`
2. Deve mostrar status "✅ Configured" para todas as APIs necessárias

---

**💡 Dica**: Mantenha suas chaves API atualizadas e monitore os limites de uso regularmente.
