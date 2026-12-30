import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionOperand: Hashable, Sendable, JSON.Coded {
        public var arguments: [String]
        public var function: String
        @Named("encodedOperand")
        public var encodedOperand: String?

        public init(arguments: [String], function: String, encodedOperand: String? = nil) {
            self.arguments = arguments
            self.function = function
            self.encodedOperand = encodedOperand
        }
    }
}
