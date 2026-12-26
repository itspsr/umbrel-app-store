export APP_BHARATBOX_DB_PASSWORD=$(derive_entropy "app-bharatbox-seed-db-password")
export APP_BHARATBOX_S3_PASSWORD=$(derive_entropy "app-bharatbox-seed-s3-password")
export APP_BHARATBOX_AUTH_KEY=$(derive_entropy "app-bharatbox-seed-auth-key")
export APP_BHARATBOX_REDIS_PASSWORD=$(derive_entropy "app-bharatbox-seed-redis-password")
