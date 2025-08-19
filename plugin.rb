# frozen_string_literal: true
# name: discourse-hello-multimenu-20250819-v6-multimenu
# about: /hello Rack endpoint + menu link in multiple places (header buttons, header icons, nav bar)
# version: 0.6.0
# authors: GleeBuild + ChatGPT
# required_version: 3.0.0

enabled_site_setting :hello_menu_enabled

register_asset "stylesheets/common/hello.scss"

after_initialize do
  # Rack endpoint for /hello
  hello_app = proc do |env|
    body = "<div class='wrap'><div class='container'><section class='hello-page'><h1>hello</h1><p>Rendered by Rack endpoint.</p></section></div></div>"
    [200, { "Content-Type" => "text/html; charset=utf-8" }, [body]]
  end

  Discourse::Application.routes.append do
    get "/hello" => hello_app
  end
end
