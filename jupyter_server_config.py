
from jupyter_server.auth import passwd

c = get_config()

c.ServerApp.ip = "0.0.0.0"
c.ServerApp.port = 10000
c.ServerApp.open_browser = False
c.ServerApp.allow_remote_access = True
c.ServerApp.root_dir = "/root"

# Fixed login password: root
c.PasswordIdentityProvider.hashed_password = passwd("root")
c.PasswordIdentityProvider.password_required = True

# Disable token authentication; use password instead
c.IdentityProvider.token = ""
