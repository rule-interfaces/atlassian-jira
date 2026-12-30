public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuggestedMappingsForProjectsRequest: Hashable, Sendable, JSON.Coded {
        public var add: [Int64]?

        public init(add: [Int64]? = nil) {
            self.add = add
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriorityMapping: Hashable, Sendable, JSON.Coded {
        public var `in`: [String: Int64]?
        public var out: [String: Int64]?

        public init(in: [String: Int64]? = nil, out: [String: Int64]? = nil) {
            self.`in` = `in`
            self.out = out
        }
    }
}
