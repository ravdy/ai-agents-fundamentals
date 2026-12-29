# Run n8n locally (optional)

The course uses the n8n free trial, because it needs no installation. Use this page if you want to run n8n on your own system, for example after your trial ends.

| | Free trial | Your own system |
|---|---|---|
| Install | Nothing | Docker |
| Time limit | 14 days | None |
| AI model | A small credit is included | You need your own AI key, and you pay for its use |

## Steps

1. Install [Docker Desktop](https://docs.docker.com/get-started/get-docker/) and start it.
2. Open a terminal and run these two commands:

   ```sh
   docker volume create n8n_data
   docker run -d --name n8n -p 127.0.0.1:5678:5678 -v n8n_data:/home/node/.n8n n8nio/n8n
   ```

   The first command makes a place for your data, so it stays when n8n restarts. The second one downloads n8n and starts it.
3. Wait about a minute, then open <http://localhost:5678>.
4. Create the owner account. It exists only on your system.
5. In lecture 2.2, there are no Gateway credits. Create an OpenAI credential with your own API key instead.

## Stop it and start it again

```sh
docker stop n8n
docker start n8n
```

This setup is for learning only. Don't open it to the internet. For other ways to install n8n, see the [n8n documentation](https://docs.n8n.io/deploy/host-n8n/install-options).
