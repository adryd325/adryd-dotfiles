import mitmproxy
import json

class TransitProxy:
  def request(self, flow: http.HTTPFlow):
    # print(flow.request)
    if flow.request.pretty_host == "api.transitapp.com" and flow.request.path.startswith("/v3/users/"):
      payload = json.loads(flow.request.text)
      print(payload)
      payload["avatar"]["color"] = "70bcda"
      payload["avatar"]["username"] = "testing testing"
      flow.request.text = json.dumps(payload)

addons = [TransitProxy()]