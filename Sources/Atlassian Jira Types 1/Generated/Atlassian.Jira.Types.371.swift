import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishedWorkflowId: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("entityId")
        public var entityId: String?

        public init(name: String, entityId: String? = nil) {
            self.name = name
            self.entityId = entityId
        }
    }
}
