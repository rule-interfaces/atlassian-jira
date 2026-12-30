public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFieldAssociationSchemeLinks: Hashable, Sendable, JSON.Coded {
        public var associations: String?
        public var projects: String?

        public init(associations: String? = nil, projects: String? = nil) {
            self.associations = associations
            self.projects = projects
        }
    }
}
