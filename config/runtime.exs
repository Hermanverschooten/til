import Config

# config/runtime.exs is executed for all environments, including
# during releases. It is executed after compilation and before the
# system starts, so it is typically used to load production configuration
# and secrets from environment variables or elsewhere. Do not define
# any compile-time configuration in here, as it won't be applied.
# The block below contains prod specific runtime configuration.

# ## Using releases
#
# If you use `mix release`, you need to explicitly enable the server
# by passing the PHX_SERVER=true when you start it:
#
#     PHX_SERVER=true bin/til start
#
# Alternatively, you can use `mix phx.gen.release` to generate a `bin/server`
# script that automatically sets the env var above.
if System.get_env("PHX_SERVER") do
  config :til, TilWeb.Endpoint, server: true
end

if config_env() == :prod do
  article_path =
    System.get_env("ARTICLE_PATH") ||
      raise """
      environment variable ARTICLE_PATH is missing.
      """

  config :til, article_path: article_path

  # The secret key base is used to sign/encrypt cookies and other secrets.
  # A default value is used in config/dev.exs and config/test.exs but you
  # want to use a different value for prod and you most likely don't want
  # to check this value into version control, so we use an environment
  # variable instead.
  secret_key_base =
    System.get_env("SECRET_KEY_BASE") ||
      raise """
      environment variable SECRET_KEY_BASE is missing.
      You can generate one by calling: mix phx.gen.secret
      """

  host = System.get_env("PHX_HOST") || "example.com"

  http =
    case System.get_env("SOCKET") do
      nil -> [ip: {127, 0, 0, 1}, port: String.to_integer(System.get_env("PORT") || "4000")]
      socket_path -> [ip: {:local, socket_path}, port: 0]
    end

  config :til, TilWeb.Endpoint,
    url: [host: host, port: 443, scheme: "https"],
    http: http,
    secret_key_base: secret_key_base
end
