import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFieldAssociationSchemeByIdResponse: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("fieldsCount")
        public var fieldsCount: Int64?
        public var id: String?
        @Named("isDefault")
        public var isDefault: Bool?
        public var links: Atlassian.Jira.FieldAssociationSchemeLinks?
        public var name: String?

        public init(description: String? = nil, fieldsCount: Int64? = nil, id: String? = nil, isDefault: Bool? = nil, links: Atlassian.Jira.FieldAssociationSchemeLinks? = nil, name: String? = nil) {
            self.description = description
            self.fieldsCount = fieldsCount
            self.id = id
            self.isDefault = isDefault
            self.links = links
            self.name = name
        }
    }
}
