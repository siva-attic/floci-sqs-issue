# Floci SQS Queue Init Issue

While initializing SQS queue using ready initialization hook, it is failing with the following error:

```shell
An error occurred (InvalidClientTokenId) when calling the CreateQueue operation: The security token included in the request is invalid.

2026-08-13 04:21:39,041 ERROR [io.git.hec.flo.lif.EmulatorLifecycle] Startup hook execution failed — shutting down: java.lang.IllegalStateException: Hook script failed: 01-seed.sh exited with code 255
	at io.github.hectorvent.floci.lifecycle.inithook.HookScriptExecutor.run(HookScriptExecutor.java:40)
	at io.github.hectorvent.floci.lifecycle.inithook.HookScriptExecutor.run(HookScriptExecutor.java:33)
	at io.github.hectorvent.floci.lifecycle.inithook.HookScriptExecutor.run(HookScriptExecutor.java:24)
	at io.github.hectorvent.floci.lifecycle.inithook.HookScriptExecutor_ClientProxy.run(Unknown Source)
	at io.github.hectorvent.floci.lifecycle.inithook.InitializationHooksRunner.run(InitializationHooksRunner.java:47)
	at io.github.hectorvent.floci.lifecycle.inithook.InitializationHooksRunner_ClientProxy.run(Unknown Source)
	at io.github.hectorvent.floci.lifecycle.EmulatorLifecycle.onHttpStart(EmulatorLifecycle.java:166)
	at io.github.hectorvent.floci.lifecycle.EmulatorLifecycle_Observer_onHttpStart_BADQZDUNaOPGhAtIdg2KAwN8FGA.notify(Unknown Source)
	at io.quarkus.arc.impl.EventImpl$Notifier.notifyObservers(EventImpl.java:366)
```

If we comment-out SQS queue creation command in `01-seed.sh` then it is working fine (S3 bucket is created successfully).

## How to reproduce?

```shell
docker compose up
```