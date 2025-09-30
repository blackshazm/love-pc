# 🚀 Como Executar o Open Lovable

Este repositório agora inclui várias maneiras fáceis de executar a aplicação Open Lovable com um simples clique!

## 📁 Arquivos Executáveis Disponíveis

### 1. 🎯 **launcher.bat** (RECOMENDADO)
- Interface gráfica completa no terminal
- Menu interativo com várias opções
- Verificação automática de dependências
- **Como usar**: Duplo clique no arquivo `launcher.bat`

### 2. ⚡ **start-open-lovable.bat** 
- Início rápido e simples
- Instala dependências automaticamente se necessário
- **Como usar**: Duplo clique no arquivo `start-open-lovable.bat`

### 3. 🔧 **start-open-lovable.ps1**
- Script PowerShell mais avançado
- Abre o navegador automaticamente
- Verificações de sistema
- **Como usar**: Clique direito → "Executar com PowerShell"

### 4. 🔗 **create-shortcut.ps1**
- Cria um atalho na área de trabalho
- **Como usar**: Execute uma vez para criar o atalho

## 🚦 Instruções Rápidas

### Primeira Execução:
1. **Duplo clique** em `launcher.bat`
2. Escolha opção **[2]** para instalar dependências
3. Escolha opção **[1]** para iniciar a aplicação
4. A aplicação abrirá em `http://localhost:3000`

### Execuções Seguintes:
1. **Duplo clique** em `launcher.bat`
2. Escolha opção **[1]** para iniciar
3. Ou simplesmente duplo clique em `start-open-lovable.bat`

## 🔧 Pré-requisitos

- **Node.js** instalado no sistema ([Download aqui](https://nodejs.org))
- **npm** (vem com o Node.js)
- **Chaves de API** configuradas no arquivo `.env.local`

## 🌐 URLs da Aplicação

Após iniciar, acesse:
- **Local**: http://localhost:3000
- **Rede**: http://192.168.100.117:3000 (se disponível)

## 🔑 Configuração das APIs

As seguintes APIs estão configuradas no `.env.local`:
- ✅ **E2B** - Sandboxes para execução de código
- ✅ **Firecrawl** - Web scraping
- ✅ **OpenAI** - GPT models
- ✅ **Groq** - Modelos rápidos
- ✅ **Google AI** - Gemini models
- ✅ **Mistral** - Modelos alternativos

## 🛠️ Solução de Problemas

### Se der erro de "não é reconhecido":
1. Verifique se o Node.js está instalado
2. Reinicie o terminal/prompt de comando
3. Execute `node --version` para verificar

### Se der erro de dependências:
1. Use o `launcher.bat` → opção [2]
2. Ou execute manualmente: `npm install`

### Se a porta 3000 estiver ocupada:
- A aplicação automaticamente usará a porta 3001
- Verifique a mensagem no terminal para a porta correta

## 🎉 Pronto!

Agora você pode executar o Open Lovable com apenas um duplo clique! 🚀

---

**Desenvolvido por**: Firecrawl Team  
**Versão**: Next.js 15.5.2  
**Última atualização**: 9 de setembro de 2025
