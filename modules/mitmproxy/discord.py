"""
mitmproxy -s mitm_isdev.py
I am not responsible if you get banned for platform abuse 
https://gist.github.com/adryd325/67a09167f6d891a8a3125286160ca5c3
TODO: fix hosts not appearing properly
"""
import mitmproxy
import json

def make_staff(user):
  user["flags"] = user["flags"] + 1
          
def add_phoenix(data, userid):
  data["apex_experiments"]["assignments"]["1"][userid]["assignments"].extend([
    [437195989, 1, 0, 0], # 2026-11-phoenix-app-access 
    [3746822912, 1, 0, 0] # 2026-12-phoenix-app-access-desktop
  ])

class DiscordProxy:
  def request(self, flow: http.HTTPFlow):
    if flow.request.pretty_host.endswith("discord.gg") and flow.request.path == "/?encoding=json&v=9&compress=zstd-stream":
      flow.request.path = "/?encoding=json&v=9"
              
  def websocket_message(self, flow: http.HTTPFlow): 
    if flow.request.pretty_host.endswith("discord.gg") and flow.request.path == "/?encoding=json&v=9":
      message = flow.websocket.messages[-1]
      if message.from_client:
        return

      if message.is_text:
        payload = json.loads(message.content)
        data = payload["d"]

        match payload["t"]:
          case "READY":
            user = data["user"]
            
            make_staff(user)
            add_phoenix(data, user["id"])
          case "USER_UPDATE":
            make_staff(data)
        message.text = json.dumps(payload)

addons = [DiscordProxy()]