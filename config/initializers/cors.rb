# Origins allowed to call the API from a browser: the site, local development
# and the desktop app. The Tauri app's page is tauri://localhost on Linux and
# macOS and http://tauri.localhost on Windows; the older Electron app's is
# app://fastblips. Setting CORS_ORIGINS (comma-separated) replaces this whole
# list, so a value set on Heroku must include the desktop origins too.
Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins(*ENV.fetch("CORS_ORIGINS", "http://localhost:8080,https://fastblips.com,https://www.fastblips.com,tauri://localhost,http://tauri.localhost,app://fastblips").split(",").map(&:strip))

    resource "*",
      headers: :any,
      methods: [ :get, :post, :put, :patch, :delete, :options, :head ]
  end
end
