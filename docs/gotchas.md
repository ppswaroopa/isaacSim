# Gotchas

Capture issues immediately. Future you will be grateful.

## Cloud and Streaming

- WebRTC needs `49100/TCP` and `47998/UDP`. A TCP-only firewall setup can connect partially and still show a black screen.
- The public IP passed to Isaac Sim must match the IP used by the WebRTC client.
- First launch can be slow because shader caches warm up.
- Keep repo files outside disposable containers.

## ROS 2 Bridge

- ROS 2 publishers and subscribers may only become active while simulation is playing.
- QoS mismatches can look like missing data.
- Check `/clock` before debugging Nav2 timing.
- Keep `ROS_DOMAIN_ID` consistent across terminals and containers.

## Robot Physics

- Visual meshes are not collision meshes.
- Bad inertia or mass values can cause jitter.
- Wheel joint axes and wheel radius must be checked before blaming controllers.
- Differential drive behavior should be tested before adding Nav2.

## Documentation Habit

When something breaks, add:

- command
- expected result
- actual result
- fix or workaround
- link to source if applicable

