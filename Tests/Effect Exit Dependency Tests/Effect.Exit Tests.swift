#if Dependency
    import Dependency
    import Effect
    import Effect_Exit
    import Effect_Exit_Dependency
    import Testing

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
#endif
