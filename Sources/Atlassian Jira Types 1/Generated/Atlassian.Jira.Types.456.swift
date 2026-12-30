public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeywordOperand: Hashable, Sendable, JSON.Coded {
        public let keyword: Atlassian.Jira.KeywordOperand.Keyword

        public init() {
            self.keyword = .empty
        }

        private init(keyword: Atlassian.Jira.KeywordOperand.Keyword) {
            self.keyword = keyword
        }
    }
}

extension Atlassian.Jira.KeywordOperand.Keyword {
    public var description: String { rawValue }
}

extension Atlassian.Jira.KeywordOperand {
    public enum Keyword: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case empty
    }
}
