<div align="center">

![Couverture du projet Universal Control Reconnect générée par IA](../assets/github-cover.png)

# Universal Control Reconnect

**Rétablissez en un clic les connexions Universal Control qui ne répondent plus sur macOS.**

[![Tests](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![Dernière version](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![Télécharger le ZIP macOS](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](../../README.md)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![Licence : MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](../../LICENSE)

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

</div>

Une application native pour la barre des menus de macOS qui réinitialise uniquement l’interrupteur principal d’Universal Control et vérifie l’apparition d’une véritable session de partage du pointeur. Elle ne confond pas l’état de préparation Bluetooth ou P2P avec une connexion réussie.

![Illustration conceptuelle du menu Universal Control Reconnect générée par IA](../assets/app-preview.png)

<p align="center"><sub>Illustration conceptuelle générée par IA, et non une capture réelle. Tous les noms d’appareils et les données affichées sont fictifs.</sub></p>

## Fonctionnalités

- Reconnexion en un clic depuis la barre des menus.
- Automatisation native de l’Accessibilité, sans simulation de souris ou de clavier.
- Modifie uniquement l’option autorisant le pointeur et le clavier à se déplacer entre un Mac ou un iPad à proximité ; les deux autres options restent inchangées.
- Exige `TargetConnect` et une entrée `Connected Devices IDS` non vide.
- Aucun nom ou identifiant d’appareil codé en dur, aucune dépendance tierce, requête réseau, analyse ou API Bluetooth privée.
- Enregistrement automatique comme élément d’ouverture de session.

## Prérequis

- macOS 13 ou version ultérieure.
- Des appareils compatibles avec Universal Control et conformes aux exigences d’Apple.
- L’autorisation d’Accessibilité pour l’application.
- Les outils de développement en ligne de commande d’Apple et Swift 5.9 ou ultérieur pour compiler.

## Démarrage rapide

**[Télécharger la dernière version macOS](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

Pour compiler depuis les sources :

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

Le script exécute les tests unitaires, compile la version Release, crée `dist/通用控制重连.app`, inclut la licence, applique et vérifie une signature ad hoc, puis ouvre l’application.

Pour compiler sans la lancer :

```sh
OPEN_APP=0 ./build-app.sh
```

Lors de la première reconnexion, autorisez l’application dans **Réglages Système → Confidentialité et sécurité → Accessibilité**.

## Fonctionnement

1. Désactive l’interrupteur principal d’Universal Control, attend 1,5 seconde, puis le réactive.
2. Examine les journaux locaux récents d’Universal Control pendant 60 secondes au maximum.
3. N’affiche la réussite qu’après avoir trouvé `TargetConnect` et une liste non vide d’appareils connectés.

Si aucune nouvelle session n’est détectée, déplacez le pointeur vers l’autre appareil en franchissant le bord de l’écran. La seule réinitialisation n’est jamais présentée comme une connexion vérifiée.

## Confidentialité et sécurité

Tout s’exécute localement sur votre Mac. L’application utilise `/usr/bin/log show` pour consulter les journaux locaux récents et les API d’Accessibilité pour contrôler les réglages concernés. Elle ne transmet ni journaux, ni réglages, ni informations sur les appareils.

Le script produit une application avec **signature ad hoc**, et non une distribution signée Developer ID ou notariée. Toute distribution binaire publique doit utiliser un processus approprié de signature et de notarisation Apple Developer.

Ce projet n’est ni affilié à Apple ni approuvé par Apple. Universal Control, Mac, iPad et macOS sont des marques d’Apple Inc.

## FAQ

### Pourquoi l’autorisation d’Accessibilité est-elle nécessaire ?

Elle permet de localiser et de contrôler l’interrupteur principal d’Universal Control dans les Réglages Système, sans injecter de mouvements de souris ni de frappes clavier.

### L’application modifie-t-elle Bluetooth, le VPN ou les réglages réseau ?

Non. L’implémentation actuelle réinitialise uniquement l’interrupteur principal et lit les journaux locaux d’Universal Control.

## Développement

```sh
swift test
swift build -c release
```

Le test d’intégration avec réinitialisation réelle est ignoré par défaut, car il modifie un réglage système réel. Consultez le [guide de contribution](../../CONTRIBUTING.md) avant de l’activer.

La documentation anglaise fait référence. Les améliorations et nouvelles traductions sont les bienvenues dans `docs/i18n/`.

## Contribution et assistance

- Consultez le [guide de contribution](../../CONTRIBUTING.md).
- Signalez les anomalies via le [formulaire de rapport de bogue](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml).
- Proposez des fonctionnalités via le [formulaire de demande de fonctionnalité](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml).
- Consultez la [politique de sécurité](../../SECURITY.md), le [code de conduite](../../CODE_OF_CONDUCT.md), le [journal des modifications](../../CHANGELOG.md), le [processus de publication](../RELEASING.md) et les [règles du dépôt et des commits](../REPOSITORY.md).
- Fournissez des étapes reproductibles et les résultats des tests, en supprimant les noms et identifiants personnels d’appareils ainsi que les journaux privés.

## Licence

À partir de **v1.0.1**, le projet est distribué sous [MIT + NO CLAUDE License (MITNC-1.0)](../../LICENSE). Il s’agit d’une licence *source-available*, et non d’une licence open source approuvée par l’OSI. Les versions jusqu’à **v1.0.0** incluse restent sous licence MIT.

Texte original : [texte MITNC-1.0 épinglé dans the-shop/mitnc](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE).
