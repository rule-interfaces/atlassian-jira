public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowMetadataRestModel: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        public var version: Atlassian.Jira.DocumentVersion

        public init(description: String, id: String, name: String, version: Atlassian.Jira.DocumentVersion) {
            self.description = description
            self.id = id
            self.name = name
            self.version = version
        }
    }
}
