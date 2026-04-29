# frozen_string_literal: true

require "json"
require "net/http"
require "objspace"
require "time"
require "uri"

app_url = ENV.fetch("APP_URL", "http://localhost:3000/")
uri = URI.parse(app_url)

before = ObjectSpace.memsize_of_all
start = Process.clock_gettime(Process::CLOCK_MONOTONIC)
response = Net::HTTP.get_response(uri)
finish = Process.clock_gettime(Process::CLOCK_MONOTONIC)
after = ObjectSpace.memsize_of_all

latency_ms = ((finish - start) * 1000.0).round(2)
memory_delta_bytes = after - before

results_path = File.expand_path("results.json", __dir__)
previous = if File.exist?(results_path)
             JSON.parse(File.read(results_path))
           else
             nil
           end

payload = {
  timestamp: Time.now.utc.iso8601,
  app_url: app_url,
  status_code: response.code.to_i,
  latency_ms: latency_ms,
  memory_before_bytes: before,
  memory_after_bytes: after,
  memory_delta_bytes: memory_delta_bytes,
  previous: previous
}

File.write(results_path, JSON.pretty_generate(payload) + "\n")
puts JSON.pretty_generate(payload)
