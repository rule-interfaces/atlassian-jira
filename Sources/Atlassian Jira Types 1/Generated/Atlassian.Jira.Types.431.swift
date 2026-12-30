import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueLayoutItemPayload: Hashable, Sendable, JSON.Coded {
        @Named("itemKey")
        public var itemKey: String?
        public var properties: [String: JSON]?
        @Named("sectionType")
        public var sectionType: Atlassian.Jira.IssueLayoutItemPayload.SectionType?
        public var type: String?

        public init(itemKey: String? = nil, properties: [String: JSON]? = nil, sectionType: Atlassian.Jira.IssueLayoutItemPayload.SectionType? = nil, type: String? = nil) {
            self.itemKey = itemKey
            self.properties = properties
            self.sectionType = sectionType
            self.type = type
        }
    }
}

extension Atlassian.Jira.IssueLayoutItemPayload.SectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "content": .content
            case "primaryContext": .primaryContext
            case "secondaryContext": .secondaryContext
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "content"
        case .primaryContext: "primaryContext"
        case .secondaryContext: "secondaryContext"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.IssueLayoutItemPayload {
    public enum SectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case primaryContext
        case secondaryContext
        case other(String)
    }
}
