public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriorityId: Hashable, Sendable, JSON.Coded {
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
    public struct SuggestedMappingsForPrioritiesRequest: Hashable, Sendable, JSON.Coded {
        public var add: [Int64]?
        public var remove: [Int64]?

        public init(add: [Int64]? = nil, remove: [Int64]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}
