public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Icon: Hashable, Sendable, JSON.Coded {
        public var link: String?
        public var title: String?
        public var url16x16: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(link: String? = nil, title: String? = nil, url16x16: String? = nil, additional: [String: JSON] = [:]) {
            self.link = link
            self.title = title
            self.url16x16 = url16x16
            self.additional = additional
        }
    }
}
