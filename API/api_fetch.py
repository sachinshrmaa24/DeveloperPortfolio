
import json
import urllib.request

# Fetch GitHub profile data
url = "https://api.github.com/users/sachinshrmaa24"

with urllib.request.urlopen(url) as response:
    data = json.loads(response.read().decode())

print("GitHub Profile Information")
print("---------------------------")
print("Name:", data["name"])
print("Username:", data["login"])
print("Public Repositories:", data["public_repos"])
print("Followers:", data["followers"])
print("Following:", data["following"])
