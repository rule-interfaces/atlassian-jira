public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Component: Hashable, Sendable, JSON.Coded {
        public var ari: String?
        public var description: String?
        public var id: String?
        public var metadata: [String: String]?
        public var name: String?
        public var `self`: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(
            ari: String? = nil,
            description: String? = nil,
            id: String? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            self _self: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.ari = ari
            self.description = description
            self.id = id
            self.metadata = metadata
            self.name = name
            self.`self` = _self
            self.additional = additional
        }
    }
}
