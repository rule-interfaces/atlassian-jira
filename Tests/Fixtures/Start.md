`swift run --traits Generator "Atlassian Jira Generator" generate --description Tests/Fixtures/swagger-v3.v3.json` writes the code again, and `coverage` in the place of `generate` lists what is missing.

The client sends `X-Atlassian-Token: no-check` with every call, without which Jira refuses an upload; over a transport of your own, add it yourself.
