import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypePayload: Hashable, Sendable, JSON.Coded {
        @Named("avatarId")
        public var avatarId: Int64?
        public var description: String?
        @Named("hierarchyLevel")
        public var hierarchyLevel: Int32?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.IssueTypePayload.OnConflict?
        public var pcri: String?

        public init(
            avatarId: Int64? = nil,
            description: String? = nil,
            hierarchyLevel: Int32? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.IssueTypePayload.OnConflict? = nil,
            pcri: String? = nil
        ) {
            self.avatarId = avatarId
            self.description = description
            self.hierarchyLevel = hierarchyLevel
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
        }
    }
}

extension Atlassian.Jira.IssueTypePayload.OnConflict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FAIL": .fail
            case "USE": .use
            case "NEW": .new
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fail: "FAIL"
        case .use: "USE"
        case .new: "NEW"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.IssueTypePayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}
