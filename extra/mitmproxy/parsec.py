import mitmproxy
import json

class ParsecProxy:
  def response(self, flow: http.HTTPFlow):
    if flow.request.pretty_host == "kessel-api.parsec.app" and flow.request.path == "/me":
      payload = json.loads(flow.response.text)
      payload["data"]["warp"] = True
      payload["data"]["id"] = 0xcf0842 # staff user ids are hardcoded into the program lmfao
      payload["data"]["staff"] = True
      print(payload)
      flow.response.text = json.dumps(payload)

addons = [ParsecProxy()]