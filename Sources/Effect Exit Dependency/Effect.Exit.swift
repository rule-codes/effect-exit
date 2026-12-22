#if Dependency
    public import Effect
    public import Effect_Dependency
    public import Effect_Exit

    extension Effect.Exit: Effect.Handled {
        public typealias HandlerKey = Handler.Key
    }

    extension Effect.Exit {

        @inlinable
        public static func perform(code: Int32) async -> Never {
            await Effect.perform(Effect.Exit(code: code))
        }
    }
#endif
