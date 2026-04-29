# frozen_string_literal: true

require "sinatra"

set :bind, "0.0.0.0"
set :port, (ENV["PORT"] || "3000").to_i

get "/" do
  color = ENV.fetch("APP_COLOR", "blue")

  <<~HTML
    <!doctype html>
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width,initial-scale=1" />
        <title>Carat</title>
        <style>
          body {
            margin: 0;
            min-height: 100vh;
            display: grid;
            place-items: center;
            font-family: sans-serif;
            background: #{color};
            color: white;
          }
          .panel {
            background: rgba(0, 0, 0, 0.35);
            padding: 1rem 1.25rem;
            border-radius: 10px;
          }
        </style>
      </head>
      <body>
        <div class="panel">
          <h1>Carat</h1>
          <p>APP_COLOR=#{color}</p>
        </div>
      </body>
    </html>
  HTML
end
