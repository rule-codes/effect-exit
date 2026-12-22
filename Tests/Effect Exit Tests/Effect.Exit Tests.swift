import Dependency
import Effect
import Effect_Exit
import Testing

@Test
func `exit effect has correct code`() {
    let effect = Effect.Exit(code: 42)
    #expect(effect.code == 42)
}

@Test
func `exit effect zero code`() {
    let effect = Effect.Exit(code: 0)
    #expect(effect.code == 0)
}

@Test(.timeLimit(.minutes(1)))
func `the live handler ends the process with the effect's code`() async {
    await #expect(processExitsWith: .exitCode(3)) {
        await withDependencies {
            $0[Effect.Exit.Handler.Key.self] = Effect.Exit.Handler.Key.liveValue
        } operation: {
            await Effect.Exit.perform(code: 3)
        }
    }
}

@Test(.timeLimit(.minutes(1)))
func `the test handler never ends the process`() async {
    await #expect(processExitsWith: .success) {
        let handled = Task.immediate {
            await withDependencies {
                $0[Effect.Exit.Handler.Key.self] = Effect.Exit.Handler.Key.testValue
            } operation: {
                await Effect.Exit.perform(code: 3)
            }
        }
        handled.cancel()
    }
}
