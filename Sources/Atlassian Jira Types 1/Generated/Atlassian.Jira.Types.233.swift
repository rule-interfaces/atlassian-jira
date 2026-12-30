import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeScheme: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Named("defaultIssueTypeId")
        public var defaultIssueTypeId: String?
        public var description: String?
        @Named("isDefault")
        public var isDefault: Bool?

        public init(id: String, name: String, defaultIssueTypeId: String? = nil, description: String? = nil, isDefault: Bool? = nil) {
            self.id = id
            self.name = name
            self.defaultIssueTypeId = defaultIssueTypeId
            self.description = description
            self.isDefault = isDefault
        }
    }
}
