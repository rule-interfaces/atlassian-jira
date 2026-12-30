public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFieldAssociationSchemeResponse: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("fieldsCount")
        public var fieldsCount: Int64?
        public var id: Int64?
        @Named("isDefault")
        public var isDefault: Bool?
        public var links: Atlassian.Jira.FieldAssociationSchemeLinksBean?
        @Named("matchedFilters")
        public var matchedFilters: Atlassian.Jira.FieldAssociationSchemeMatchedFilters?
        public var name: String?

        public init(
            description: String? = nil,
            fieldsCount: Int64? = nil,
            id: Int64? = nil,
            isDefault: Bool? = nil,
            links: Atlassian.Jira.FieldAssociationSchemeLinksBean? = nil,
            matchedFilters: Atlassian.Jira.FieldAssociationSchemeMatchedFilters? = nil,
            name: String? = nil
        ) {
            self.description = description
            self.fieldsCount = fieldsCount
            self.id = id
            self.isDefault = isDefault
            self.links = links
            self.matchedFilters = matchedFilters
            self.name = name
        }
    }
}
