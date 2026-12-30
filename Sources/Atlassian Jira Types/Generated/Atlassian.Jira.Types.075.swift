public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteObject: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var url: String
        public var icon: Atlassian.Jira.Icon?
        public var status: Atlassian.Jira.Status?
        public var summary: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(title: String, url: String, icon: Atlassian.Jira.Icon? = nil, status: Atlassian.Jira.Status? = nil, summary: String? = nil, additional: [String: JSON] = [:]) {
            self.title = title
            self.url = url
            self.icon = icon
            self.status = status
            self.summary = summary
            self.additional = additional
        }
    }
}
