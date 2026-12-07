# Working in shaadi

Rails 8 + SQLite on dabba. See `README.md` for setup and deployment.

This is an empty placeholder. Pangolin protects the homepage with a shared PIN, not individual identities. Decide on per-user access before adding guest data. `/up` remains unauthenticated for Pangolin and listing health checks.

Production data is `~/services/shaadi/shared/db_data/production.sqlite3`, never a release directory. The box-level listing, Pangolin resource and LaunchAgent copy live in the parent fleet repository; app code and deploy config live here.
