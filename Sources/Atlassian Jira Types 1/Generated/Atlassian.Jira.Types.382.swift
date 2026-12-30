import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransitionLinks: Hashable, Sendable, JSON.Coded {
        @Named("fromPort")
        public var fromPort: Int32?
        @Named("fromStatusReference")
        public var fromStatusReference: String?
        @Named("toPort")
        public var toPort: Int32?

        public init(fromPort: Int32? = nil, fromStatusReference: String? = nil, toPort: Int32? = nil) {
            self.fromPort = fromPort
            self.fromStatusReference = fromStatusReference
            self.toPort = toPort
        }
    }
}
