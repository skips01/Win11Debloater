# Guia de uso (Português)

> Guia traduzido com IA. Se algo não estiver claro, a referência é o [README em inglês](../../README.md). Correções são bem-vindas.

Scripts de limpeza (debloat) e otimização para Windows 11, com 3 perfis:

| Perfil | Para |
|---|---|
| **Gaming** | PC desktop gamer com SSD (ex.: i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Qualquer notebook. Não mexe no plano de energia, bateria nem temperaturas |
| **Low-spec** | PCs antigos ou fracos (4-8 GB RAM, HD) |

Lista completa de alterações: [TWEAKS.md](../TWEAKS.md)

---

## Antes de executar (uma vez)

1. Pressione Win, digite "Criar um ponto de restauração" e abra.
2. Na aba "Proteção do Sistema", a unidade C: deve mostrar "Ativado".
3. Se mostrar "Desativado": selecione C: > Configurar... > "Ativar proteção do sistema" > Aplicar > OK.

O script tenta ativar sozinho, mas vale a pena conferir.

---

## Como executar

1. No GitHub: botão verde **Code** > **Download ZIP** e depois **extraia** o arquivo (não execute de dentro do ZIP).
2. Clique duas vezes em **`START-HERE.bat`** e aceite o pedido de administrador. Se aparecer "O Windows protegeu o computador": **Mais informações > Executar assim mesmo**.
3. Escolha primeiro **Preview** (4, 5 ou 6) para ver o que vai mudar. A pré-visualização não altera nada.
4. Escolha seu perfil (1, 2 ou 3) e aguarde de 1 a 3 minutos.
5. **Reinicie o PC** para que todas as alterações tenham efeito.

Você também pode executar diretamente os scripts das pastas `gaming-highend`, `laptop-balanced` e `low-spec`.

---

## O que acontece em cada execução

1. Um **ponto de restauração** é criado e **verificado**. Se falhar, o script pergunta antes de continuar.
2. Antes da primeira alteração, o valor original é salvo em `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Tudo também é gravado em um log em `C:\ProgramData\WinDebloatToolkit\logs\`.

É seguro executar mais de uma vez: os valores originais do backup nunca são sobrescritos.

---

## Como desfazer

- **Revert** (menu 7, 8 ou 9, ou `Revert-<perfil>.bat`): restaura exatamente seus valores anteriores a partir do backup.
- **Restauração do Sistema**: Win + R, digite `rstrui`, Enter e escolha o ponto `WinDebloatToolkit before ...`.
- **Apps removidos** não podem ser reinstalados pelo Revert. O Revert mostra a lista; reinstale os que quiser pela Microsoft Store (ou use a Restauração do Sistema).

---

## Opções avançadas

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: apenas mostra o que mudaria
- `-Skip network.nagle`: pula o ajuste de rede
- `-Skip input`: mantém a aceleração do mouse como está

---

## Observações importantes

- Os **efeitos visuais** não aumentam o FPS nos jogos; só deixam a área de trabalho mais ágil. As fontes continuam suavizadas (ClearType).
- O **SysMain/Superfetch** só é desativado no Low-spec. Em um SSD, desativá-lo não traz benefício.
- **O Low-spec remove os componentes do Xbox**: a Game Bar e o login Xbox em alguns jogos do Game Pass (Forza etc.) param de funcionar. Se você usa, escolha Laptop ou execute com `-Skip apps.bloatware`.
- **O ajuste de rede (Nagle)** só é aplicado a adaptadores físicos (Ethernet/Wi-Fi), nunca a Docker/WSL/VPN.
- A **hibernação** só é desativada em desktops (em notebooks é ignorada automaticamente).
- Depois, o Edge e as Configurações podem mostrar "Algumas configurações são gerenciadas pela sua organização". É normal e some após o Revert.
- Nunca é alterado: Windows Update, Defender, firewall, drivers, Microsoft Store.
