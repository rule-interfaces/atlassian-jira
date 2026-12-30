import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        @Named("issueIdsOrKeys")
        public var issueIdsOrKeys: [String]?
        public var message: String?

        public init(count: Int64? = nil, issueIdsOrKeys: [String]? = nil, message: String? = nil) {
            self.count = count
            self.issueIdsOrKeys = issueIdsOrKeys
            self.message = message
        }
    }
}
