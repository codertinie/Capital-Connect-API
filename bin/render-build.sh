#!/usr/bin/env bash
# exit on error
set -o errexit

bundle install
bundle exec rake db:migrate

# Demo records are opt-in and require a private password configured in Render.
if [ "${SEED_DEMO_DATA:-false}" = "true" ]; then
  bundle exec rake db:seed
fi
