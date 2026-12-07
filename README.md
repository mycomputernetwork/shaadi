# Shaadi

Rails 8 + SQLite on dabba. The app currently has a placeholder home page; no guest data or editing UI yet. The placeholder page is public behind Pangolin; `/up` is unauthenticated for health checks. **Do not add guest records or editing routes until sign-in is configured** (fleet auth or Pangolin access controls).

```bash
mise install
bundle config set --local path vendor/bundle
bundle install
bin/rails db:prepare
bin/rails test
bin/rails server -p 3002
```

Production: `cd ~/work/services/shaadi && bundle exec cap production deploy`. Push to `main` before deploying; kickstart the LaunchAgent after each deploy. SQLite lives in `~/services/shaadi/shared/db_data/production.sqlite3`, outside release directories; back it up using SQLite's `.backup` while the app is running (or stop Puma and copy the database). `config/master.key` lives only in the deploy's `shared/config/` directory on dabba; save an off-box copy before adding credentials.

The LaunchAgent is copied in the fleet repo at `../launchd/com.shaadi.app.plist`. Restart after deployment:

```bash
ssh dabba 'launchctl kickstart -k gui/$(id -u)/com.shaadi.app'
```
