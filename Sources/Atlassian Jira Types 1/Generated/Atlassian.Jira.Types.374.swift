public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStatus: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var properties: [String: JSON]?

        public init(id: String, name: String, properties: [String: JSON]? = nil) {
            self.id = id
            self.name = name
            self.properties = properties
        }
    }
}
