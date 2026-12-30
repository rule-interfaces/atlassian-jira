import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuggestedIssue: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var img: String?
        public var key: String?
        @Named("keyHtml")
        public var keyHtml: String?
        public var summary: String?
        @Named("summaryText")
        public var summaryText: String?

        public init(id: Int64? = nil, img: String? = nil, key: String? = nil, keyHtml: String? = nil, summary: String? = nil, summaryText: String? = nil) {
            self.id = id
            self.img = img
            self.key = key
            self.keyHtml = keyHtml
            self.summary = summary
            self.summaryText = summaryText
        }
    }
}
