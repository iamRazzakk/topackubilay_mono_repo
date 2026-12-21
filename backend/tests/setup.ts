// Unit tests need a valid config shape but no running services.
process.loadEnvFile('.env.example');
process.env.LOG_LEVEL = 'error';
