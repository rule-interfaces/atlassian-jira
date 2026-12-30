import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldAssociationSchemeProjectSearchResult: Hashable, Sendable, JSON.Coded {
        @Named("avatarUrls")
        public var avatarUrls: [String: String]?
        public var deleted: Bool?
        public var id: String?
        public var key: String?
        public var name: String?

        public init(avatarUrls: [String: String]? = nil, deleted: Bool? = nil, id: String? = nil, key: String? = nil, name: String? = nil) {
            self.avatarUrls = avatarUrls
            self.deleted = deleted
            self.id = id
            self.key = key
            self.name = name
        }
    }
}
