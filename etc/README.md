# System-wide config

Files here mirror their path under `/etc`. They are root-owned on the system, so copy them. Do not symlink them.

## Browser policies

Managed policies for Brave and Chrome. Both set a blank dark new tab page and turn off telemetry, autofill, the password manager, translate, and DNS over HTTPS.

- `brave/policies/managed/policies.json` also turns off Rewards, Wallet, VPN, Leo, News, Talk, and Tor.
- `opt/chrome/policies/managed/policies.json` also turns off GenAI features, sync, sign-in, and search suggestions.

### Installation

Run from the repository root:

```sh
sudo install -Dm644 etc/brave/policies/managed/policies.json /etc/brave/policies/managed/policies.json
sudo install -Dm644 etc/opt/chrome/policies/managed/policies.json /etc/opt/chrome/policies/managed/policies.json
```

Restart the browser. Open `brave://policy` or `chrome://policy` to confirm that the policies are active.

### Check for drift

No output means the repository and the system match:

```sh
diff etc/brave/policies/managed/policies.json /etc/brave/policies/managed/policies.json
diff etc/opt/chrome/policies/managed/policies.json /etc/opt/chrome/policies/managed/policies.json
```
