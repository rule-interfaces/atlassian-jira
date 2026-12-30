public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFieldAssociationSchemeResponse: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Int64?
        public var links: Atlassian.Jira.CreateFieldAssociationSchemeLinks?
        public var name: String?

        public init(description: String? = nil, id: Int64? = nil, links: Atlassian.Jira.CreateFieldAssociationSchemeLinks? = nil, name: String? = nil) {
            self.description = description
            self.id = id
            self.links = links
            self.name = name
        }
    }
}
