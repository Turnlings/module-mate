InvisibleCaptcha.setup do |config|
  config.timestamp_enabled = !Rails.env.test?
  config.timestamp_threshold = 2
  config.log_remote_ip = false
end
