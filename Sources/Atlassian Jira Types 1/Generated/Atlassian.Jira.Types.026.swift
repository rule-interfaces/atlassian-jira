public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFieldAssociationSchemeResponse: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool?
        public var id: String?

        public init(deleted: Bool? = nil, id: String? = nil) {
            self.deleted = deleted
            self.id = id
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeTrackingProvider: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String?
        public var url: String?

        public init(key: String, name: String? = nil, url: String? = nil) {
            self.key = key
            self.name = name
            self.url = url
        }
    }
}
