public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Application: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(name: String? = nil, type: String? = nil, additional: [String: JSON] = [:]) {
            self.name = name
            self.type = type
            self.additional = additional
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteIssueLinkIdentifies: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var `self`: String?

        public init(id: Int64? = nil, self _self: String? = nil) {
            self.id = id
            self.`self` = _self
        }
    }
}
