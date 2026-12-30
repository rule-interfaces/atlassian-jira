public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictedPermission: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var key: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(id: String? = nil, key: String? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.key = key
            self.additional = additional
        }
    }
}
