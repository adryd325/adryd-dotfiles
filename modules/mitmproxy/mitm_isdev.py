"""
mitmproxy -s mitm_isdev.py
I am not responsible if you get banned for platform abuse 
https://gist.github.com/adryd325/67a09167f6d891a8a3125286160ca5c3
TODO: fix hosts not appearing properly
"""
import mitmproxy
import json

def request(flow: http.HTTPFlow):
    if flow.request.path == "/?encoding=json&v=9&compress=zstd-stream":
        flow.request.path = "/?encoding=json&v=9"
            
def websocket_message(flow: http.HTTPFlow): 
    if flow.request.path == "/?encoding=json&v=9":
        message = flow.websocket.messages[-1]
        if message.from_client:
            return

        if message.is_text:
            payload = json.loads(message.content)
            if payload["t"] == "READY":
                # Sets user to Staff
                user = payload["d"]["user"]
                user["flags"] = user["flags"] + 1

                experiments = payload["d"]["apex_experiments"]["assignments"]["1"][user["id"]]["assignments"]
                for exp in experiments:
                    if exp[0] == 437195989:
                        exp[1] = 1

            message.text = json.dumps(payload)