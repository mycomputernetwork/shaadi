lock "~> 3.20"

set :application, "shaadi"
set :repo_url, "https://github.com/mycomputernetwork/shaadi.git"
set :branch, "main"
set :keep_releases, 2

append :linked_files, "config/master.key"
append :linked_dirs, "log", "tmp/pids", "tmp/cache", "tmp/sockets", "db_data"

set :mise_ruby_version, "3.4.10"
set :default_env, {
  "PATH" => "/Users/prabhanshu/.local/share/mise/installs/ruby/3.4.10/bin:$HOME/.local/bin:$PATH",
  "RAILS_ENV" => "production",
  "SHAADI_DB_PATH" => "/Users/prabhanshu/services/shaadi/shared/db_data",
  "RAILS_LOG_TO_STDOUT" => "true",
  "RAILS_SERVE_STATIC_FILES" => "true",
  "SSL_CERT_FILE" => "/etc/ssl/cert.pem"
}

set :bundle_path, -> { shared_path.join("vendor/bundle") }
set :bundle_flags, "--deployment --quiet"
set :bundle_without, %w[development test].join(" ")

SSHKit.config.command_map[:bundle] = "~/.local/bin/mise exec ruby@3.4.10 -- bundle"
SSHKit.config.command_map[:rake] = "~/.local/bin/mise exec ruby@3.4.10 -- bundle exec rake"
SSHKit.config.command_map[:rails] = "~/.local/bin/mise exec ruby@3.4.10 -- bundle exec rails"
