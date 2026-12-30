import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextDefaultValueProject: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("projectId")
        public var projectId: String
        public var type: String

        public init(contextId: String, projectId: String, type: String) {
            self.contextId = contextId
            self.projectId = projectId
            self.type = type
        }
    }
}
