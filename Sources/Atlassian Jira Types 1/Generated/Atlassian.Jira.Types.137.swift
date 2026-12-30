import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationMessage: Hashable, Sendable, JSON.Coded {
        public var message: String
        @Named("statusCode")
        public var statusCode: Int64

        public init(message: String, statusCode: Int64) {
            self.message = message
            self.statusCode = statusCode
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectModules: Hashable, Sendable, JSON.Coded {
        public var modules: [JSON]

        public init(modules: [JSON]) {
            self.modules = modules
        }
    }
}
