# NetBox - Notes perso

## Restaurer la base de données

```bash
gunzip -c 2026-06-01-08-00-01-db_dump.sql.gz | docker compose exec -T postgres sh -c 'psql -U $POSTGRES_USER $POSTGRES_DB'
```

## Lancer le projet

```bash
make migration    # migrate + création du superuser (admin/admin)
make run          # démarrer le serveur de dev
```

## Commandes utiles

```bash
make help         # voir toutes les commandes disponibles
make superuser    # créer le superuser manuellement
pip freeze        # lister les packages installés
```
