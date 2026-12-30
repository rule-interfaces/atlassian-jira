import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCustomFieldContext: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var id: String?
        @Named("issueTypeIds")
        public var issueTypeIds: [String]?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(name: String, description: String? = nil, id: String? = nil, issueTypeIds: [String]? = nil, projectIds: [String]? = nil) {
            self.name = name
            self.description = description
            self.id = id
            self.issueTypeIds = issueTypeIds
            self.projectIds = projectIds
        }
    }
}
