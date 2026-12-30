public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedProjectCategory: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: String?
        public var name: String?
        public var `self`: String?

        public init(description: String? = nil, id: String? = nil, name: String? = nil, self _self: String? = nil) {
            self.description = description
            self.id = id
            self.name = name
            self.`self` = _self
        }
    }
}
