public import Effect

extension Effect {

    public struct Exit: Effect.`Protocol`, Swift.Hashable, Sendable {

        public let code: Int32

        public init(code: Int32) {
            self.code = code
        }
    }
}

extension Effect.Exit {
    public typealias Value = Never
    public typealias Failure = Never
}
