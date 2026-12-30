import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSimpleCondition: Hashable, Sendable, JSON.Coded {
        @Named("nodeType")
        public var nodeType: String
        public var type: String
        public var configuration: JSON?

        public init(nodeType: String, type: String, configuration: JSON? = nil) {
            self.nodeType = nodeType
            self.type = type
            self.configuration = configuration
        }
    }
}
