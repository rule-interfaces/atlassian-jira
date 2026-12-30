import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFieldContextProjectMapping: Hashable, Sendable, JSON.Coded {
        @Named("contextId")
        public var contextId: String
        @Named("isGlobalContext")
        public var isGlobalContext: Bool?
        @Named("projectId")
        public var projectId: String?

        public init(contextId: String, isGlobalContext: Bool? = nil, projectId: String? = nil) {
            self.contextId = contextId
            self.isGlobalContext = isGlobalContext
            self.projectId = projectId
        }
    }
}
