module.exports = {
  apps: [{
    name: 'lager-bot',
    script: 'src/index.js',
    watch: false,
    max_memory_restart: '100M',
    env: {
      NODE_ENV: 'production'
    },
    exp_backoff_restart_delay: 100
  }]
}