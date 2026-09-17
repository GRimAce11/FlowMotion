# FlowMotion Demo

A SwiftUI app that exercises the real library — used to record the README GIF.

Everything animates on a timer rather than on tap, so the spring presets can be compared
travelling the same distance at the same instant, and so a screen recording captures the
motion without simulated gestures.

## Run it

Generated with [XcodeGen](https://github.com/yonaskolb/XcodeGen) from `project.yml`, and
references FlowMotion by local path so it builds without an SPM fetch:

```bash
cd Demo
xcodegen generate      # only needed if project.yml changed
open FlowMotionDemo.xcodeproj
```

> Building this app is also the only way to compile the Metal shaders. `swift build` does not
> exercise them, which is how a shader compilation error reached a tagged release once before.
