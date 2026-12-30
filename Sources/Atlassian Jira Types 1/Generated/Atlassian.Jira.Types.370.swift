public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowTransition: Hashable, Sendable, JSON.Coded {
        public var id: Int32
        public var name: String

        public init(id: Int32, name: String) {
            self.id = id
            self.name = name
        }
    }
}
