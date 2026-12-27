#if Dependency
    public import Dependency
    public import Effect
    public import Effect_Exit

    extension Effect.Exit.Handler {

        public enum Key {}
    }

    extension Effect.Exit.Handler.Key: Dependency.Key {

        public static var liveValue: Effect.Exit.Handler { .live }

        public static var testValue: Effect.Exit.Handler {
            Effect.Exit.Handler { _ in
                await unsafe withUnsafeContinuation { (_: UnsafeContinuation<Never, Never>) in }
            }
        }
    }
#endif
