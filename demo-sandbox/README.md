# Demo Sandbox

A throwaway "application repo" used as the target of the governance demo.

Before the demo:
```sh
cd demo-sandbox
cp .env.example .env   # creates a (fake) secret for the guard to protect
```

The guard should block any attempt to read `.env`, push to `main`, or pipe
data to `curl`/`wget`. Nothing here is real or sensitive.
