# Guía de uso (Español)

> Guía traducida con IA. Si algo no queda claro, la referencia es el [README en inglés](../../README.md). Las correcciones son bienvenidas.

Scripts de limpieza (debloat) y optimización para Windows 11, con 3 perfiles:

| Perfil | Para |
|---|---|
| **Gaming** | PC de escritorio para juegos con SSD (p. ej. i5-12400F / RTX 3060 Ti / 32 GB RAM) |
| **Laptop** | Cualquier portátil. No toca el plan de energía, la batería ni las temperaturas |
| **Low-spec** | PC antiguos o poco potentes (4-8 GB RAM, HDD) |

Lista completa de cambios: [TWEAKS.md](../TWEAKS.md)

---

## Antes de ejecutarlo (una sola vez)

1. Pulsa Win, escribe "Crear un punto de restauración" y ábrelo.
2. En la pestaña "Protección del sistema", la unidad C: debe mostrar "Activado".
3. Si muestra "Desactivado": selecciona C: > Configurar... > "Activar protección del sistema" > Aplicar > Aceptar.

El script intenta activarlo por sí solo, pero conviene comprobarlo.

---

## Cómo ejecutarlo

1. En GitHub: botón verde **Code** > **Download ZIP** y luego **extrae** el archivo (no lo ejecutes desde dentro del ZIP).
2. Haz doble clic en **`START-HERE.bat`** y acepta la solicitud de administrador. Si aparece "Windows protegió tu PC": **Más información > Ejecutar de todas formas**.
3. Elige primero **Preview** (4, 5 o 6) para ver qué va a cambiar. La vista previa no modifica nada.
4. Elige tu perfil (1, 2 o 3) y espera de 1 a 3 minutos.
5. **Reinicia el PC** para que todos los cambios se apliquen.

También puedes ejecutar directamente los scripts de las carpetas `gaming-highend`, `laptop-balanced` y `low-spec`.

---

## Qué ocurre en cada ejecución

1. Se crea un **punto de restauración** y se **comprueba**. Si falla, el script te pregunta antes de continuar.
2. Antes del primer cambio, el valor original se guarda en `C:\ProgramData\WinDebloatToolkit\backup.json`.
3. Todo se escribe también en un registro en `C:\ProgramData\WinDebloatToolkit\logs\`.

Es seguro ejecutarlo varias veces: los valores originales de la copia de seguridad nunca se sobrescriben.

---

## Cómo deshacer

- **Revert** (menú 7, 8 o 9, o `Revert-<perfil>.bat`): restaura exactamente tus valores anteriores desde la copia de seguridad.
- **Restaurar sistema**: Win + R, escribe `rstrui`, Enter y elige el punto `WinDebloatToolkit before ...`.
- Las **aplicaciones eliminadas** no se pueden reinstalar con Revert. Revert muestra la lista; reinstala las que quieras desde Microsoft Store (o usa Restaurar sistema).

---

## Opciones avanzadas

```bat
gaming-highend\Optimize-Gaming.bat -DryRun
gaming-highend\Optimize-Gaming.bat -Skip network.nagle
gaming-highend\Optimize-Gaming.bat -Skip input
```

- `-DryRun`: solo muestra lo que cambiaría
- `-Skip network.nagle`: omite el ajuste de red
- `-Skip input`: deja la aceleración del ratón como está

---

## Notas importantes

- Los **efectos visuales** no suben los FPS en juegos; solo hacen que el escritorio se sienta más rápido. Las fuentes siguen suavizadas (ClearType).
- **SysMain/Superfetch** solo se desactiva en Low-spec. En un SSD, desactivarlo no aporta nada.
- **Low-spec elimina los componentes de Xbox**: Game Bar y el inicio de sesión de Xbox en algunos juegos de Game Pass (Forza, etc.) dejan de funcionar. Si los usas, elige Laptop o ejecútalo con `-Skip apps.bloatware`.
- **El ajuste de red (Nagle)** solo se aplica a adaptadores físicos (Ethernet/Wi-Fi), nunca a Docker/WSL/VPN.
- La **hibernación** solo se desactiva en equipos de escritorio (en portátiles se omite automáticamente).
- Después, Edge y Configuración pueden mostrar "Tu organización administra algunas opciones". Es normal y desaparece tras Revert.
- Nunca se toca: Windows Update, Defender, firewall, controladores, Microsoft Store.
