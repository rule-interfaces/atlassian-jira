public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResolutionId: Hashable, Sendable, JSON.Coded {
        public var id: String
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(id: String, additional: [String: JSON] = [:]) {
            self.id = id
            self.additional = additional
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenableField: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
