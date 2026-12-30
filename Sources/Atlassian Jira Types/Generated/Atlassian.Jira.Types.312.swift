public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLayoutPayload: Hashable, Sendable, JSON.Coded {
        @Named("containerId")
        public var containerId: String?
        @Named("issueLayoutType")
        public var issueLayoutType: Atlassian.Jira.IssueLayoutPayload.IssueLayoutType?
        public var items: [Atlassian.Jira.IssueLayoutItemPayload]?
        public var pcri: String?

        public init(containerId: String? = nil, issueLayoutType: Atlassian.Jira.IssueLayoutPayload.IssueLayoutType? = nil, items: [Atlassian.Jira.IssueLayoutItemPayload]? = nil, pcri: String? = nil) {
            self.containerId = containerId
            self.issueLayoutType = issueLayoutType
            self.items = items
            self.pcri = pcri
        }
    }
}

extension Atlassian.Jira.IssueLayoutPayload.IssueLayoutType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUE_VIEW": .issueView
            case "ISSUE_CREATE": .issueCreate
            case "REQUEST_FORM": .requestForm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issueView: "ISSUE_VIEW"
        case .issueCreate: "ISSUE_CREATE"
        case .requestForm: "REQUEST_FORM"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.IssueLayoutPayload {
    public enum IssueLayoutType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issueView
        case issueCreate
        case requestForm
        case other(String)
    }
}
