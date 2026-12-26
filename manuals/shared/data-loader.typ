// Clean-room configuration & localization loader for octa-qrh (MIT License)

#let get-lang() = {
  let raw = sys.inputs.at("lang", default: "en")
  if raw == "cs" { "cs" } else { "en" }
}

#let load-config(lang) = {
  let default-path = if lang == "cs" {
    "/config/homelab.example.cs.toml"
  } else {
    "/config/homelab.example.toml"
  }
  let cfg-path = sys.inputs.at("config", default: default-path)
  toml(cfg-path)
}

#let tr(lang, en-text, cs-text) = {
  if lang == "cs" { cs-text } else { en-text }
}
