<div align="center">

![Portada del proyecto Universal Control Reconnect generada con IA](../assets/github-cover.png)

# Universal Control Reconnect

**Recupera con un clic las conexiones de Universal Control que no responden en macOS.**

[![Pruebas](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![Última versión](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![Descargar ZIP para macOS](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](../../README.md)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![Licencia: MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](../../LICENSE)

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

</div>

Una aplicación nativa para la barra de menús de macOS que restablece solo el interruptor principal de Universal Control y verifica que aparezca una sesión real de uso compartido del puntero. No confunde la disponibilidad de Bluetooth o P2P con una conexión correcta.

![Ilustración conceptual del menú de Universal Control Reconnect generada con IA](../assets/app-preview.png)

<p align="center"><sub>Ilustración conceptual generada con IA; no es una captura real. Todos los nombres de dispositivos y datos de la interfaz son ficticios.</sub></p>

## Características

- Reconexión con un clic desde la barra de menús.
- Automatización nativa de Accesibilidad sin simular ratón ni teclado.
- Solo cambia «Permitir que el puntero y el teclado se muevan entre cualquier Mac o iPad cercano»; las otras dos opciones permanecen intactas.
- Exige `TargetConnect` y una entrada `Connected Devices IDS` no vacía.
- Sin nombres ni ID de dispositivos fijos, dependencias de terceros, solicitudes de red, analítica ni API privadas de Bluetooth.
- Se registra como elemento de inicio de sesión.

## Requisitos

- macOS 13 o posterior.
- Dispositivos compatibles con Universal Control que cumplan los requisitos de Apple.
- Permiso de Accesibilidad para la aplicación.
- Herramientas de línea de comandos de Apple y Swift 5.9 o posterior para compilar.

## Inicio rápido

**[Descargar la última versión para macOS](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

Para compilar desde el código fuente:

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

El script ejecuta las pruebas unitarias, compila la versión Release, crea `dist/通用控制重连.app`, incluye la licencia, aplica y verifica una firma ad-hoc y abre la aplicación.

Para compilar sin iniciarla:

```sh
OPEN_APP=0 ./build-app.sh
```

En la primera reconexión, permite la aplicación en **Ajustes del Sistema → Privacidad y seguridad → Accesibilidad**.

## Funcionamiento

1. Desactiva el interruptor principal de Universal Control, espera 1,5 segundos y lo vuelve a activar.
2. Revisa los registros locales recientes de Universal Control durante un máximo de 60 segundos.
3. Solo muestra éxito cuando encuentra `TargetConnect` y una lista de dispositivos conectados no vacía.

Si no se detecta una nueva sesión, mueve el puntero por el borde de la pantalla hacia el otro dispositivo. Completar el restablecimiento por sí solo no se considera una conexión verificada.

## Privacidad y seguridad

Todo se ejecuta localmente en tu Mac. La aplicación usa `/usr/bin/log show` para leer registros locales recientes y las API de Accesibilidad para manejar los controles correspondientes. No transmite registros, ajustes ni información del dispositivo.

El script genera una aplicación con **firma ad-hoc**, no una distribución firmada con Developer ID ni notarizada. Las versiones binarias públicas deben utilizar un proceso adecuado de firma y notarización de Apple Developer.

Este proyecto no está afiliado a Apple ni cuenta con su respaldo. Universal Control, Mac, iPad y macOS son marcas de Apple Inc.

## Preguntas frecuentes

### ¿Por qué necesita permiso de Accesibilidad?

Para localizar y manejar el interruptor principal de Universal Control en Ajustes del Sistema. No inyecta movimientos de ratón ni pulsaciones de teclas.

### ¿Modifica Bluetooth, VPN o ajustes de red?

No. La implementación actual solo restablece el interruptor principal y lee los registros locales de Universal Control.

## Desarrollo

```sh
swift test
swift build -c release
```

La prueba de integración con restablecimiento real se omite de forma predeterminada porque modifica un ajuste real del sistema. Consulta la [guía de contribución](../../CONTRIBUTING.md) antes de activarla.

La documentación en inglés es la referencia principal. Se agradecen mejoras y nuevas traducciones en `docs/i18n/`.

## Contribuciones y soporte

- Lee la [guía de contribución](../../CONTRIBUTING.md).
- Informa de errores mediante el [formulario de informe de errores](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml).
- Propón funciones mediante el [formulario de solicitud de funciones](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml).
- Consulta la [política de seguridad](../../SECURITY.md), el [código de conducta](../../CODE_OF_CONDUCT.md), el [registro de cambios](../../CHANGELOG.md), el [proceso de publicación](../RELEASING.md) y las [reglas del repositorio y de commits](../REPOSITORY.md).
- Incluye pasos reproducibles y resultados de pruebas, eliminando nombres e identificadores personales de dispositivos y registros privados.

## Licencia

Desde **v1.0.1**, el proyecto se distribuye bajo [MIT + NO CLAUDE License (MITNC-1.0)](../../LICENSE). Es una licencia de código disponible (*source-available*), no una licencia de código abierto aprobada por OSI. Las versiones hasta **v1.0.0**, inclusive, conservan la licencia MIT.

Texto original: [versión fijada de MITNC-1.0 en the-shop/mitnc](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE).
