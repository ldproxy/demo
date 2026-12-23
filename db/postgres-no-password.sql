-- Removes the password of the superuser of the database container, so that nobody can log in as
-- postgres over the network. Administration is still possible in the container:
-- docker compose exec db psql -U postgres -d cologne_lod2
ALTER ROLE postgres PASSWORD NULL;
