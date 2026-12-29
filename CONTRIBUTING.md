# Contributing

## Local installation in Kimi Code

Enter the following slash commands one at a time in the Kimi Code input. Replace `/path/to/agent-plugins` with the path to your local repository checkout.

Install the plugin from your local checkout and reload Kimi Code (run these two commands again after making local changes):

```text
/plugins install /path/to/agent-plugins/plugins/zsxoff
/reload
```

Check plugin status and diagnostics:

```text
/plugins info zsxoff
/plugins list
```

Activate a skill manually:

```text
/skill:zsxoff:<skill-name>
```
