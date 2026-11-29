Rails.application.routes.draw do
  root to: proc { [200, {"content-type" => "application/json"}, [{ service: "rails-api", databaseConfigured: ENV["DATABASE_URL"].to_s != "" }.to_json]] }
  get "/healthz", to: proc { [200, {"content-type" => "text/plain; charset=utf-8"}, ["ok"]] }
end
