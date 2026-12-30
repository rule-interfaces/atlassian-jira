import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueOperand: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("encodedValue")
        public var encodedValue: String?

        public init(value: String, encodedValue: String? = nil) {
            self.value = value
            self.encodedValue = encodedValue
        }
    }
}
