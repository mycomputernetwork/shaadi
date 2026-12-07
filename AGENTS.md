# Working in shaadi

Rails 8 + SQLite on dabba. See `README.md` for setup and deployment.

This is an empty placeholder. The public route has no sign-in yet: **do not add guest data, forms, or other sensitive features until access control is implemented**. `/up` must remain unauthenticated for Pangolin health checks.

Production data is `~/services/shaadi/shared/db_data/production.sqlite3`, never a release directory. The box-level listing, Pangolin resource and LaunchAgent copy live in the parent fleet repository; app code and deploy config live here.
