# Deploiement

`compose.yaml` decrit le service `portfolio` : fichiers statiques servis par `serve` sur le port 3000 du reseau interne. Aucun port n'est publie : un reverse proxy joint le service par son alias `portfolio.traefik.internal`.

## Variables

| Variable | Obligatoire | Role |
| --- | --- | --- |
| `PORTFOLIO_IMAGE` | oui | Reference complete de l'image : tag `sha-<commit>` et digest `@sha256:<digest>`. Le compose refuse de demarrer sans elle. |
| `PROXY_NETWORK` | non | Nom du reseau Docker externe du reverse proxy. Defaut : `traefik`. |

Les valeurs concretes (image deployee, domaines) vivent dans le depot d'environnement, pas ici.

## Reseau externe

Le reseau `${PROXY_NETWORK}` doit exister avant le deploiement (il est cree par le role du reverse proxy). Le service y est joignable par l'alias `portfolio.traefik.internal` (TLD reserve, jamais resolu hors de Docker), sur le port 3000. La route du reverse proxy doit viser `http://portfolio.traefik.internal:3000`.

## Profil d'execution

Utilisateur non root, systeme de fichiers en lecture seule, `no-new-privileges`, aucune capability, 1 CPU et 512 Mo, journaux bornes.
