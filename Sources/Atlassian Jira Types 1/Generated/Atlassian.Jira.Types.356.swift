import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypeHierarchyPayload: Hashable, Sendable, JSON.Coded {
        @Named("hierarchyLevel")
        public var hierarchyLevel: Int32?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.IssueTypeHierarchyPayload.OnConflict?
        public var pcri: String?

        public init(hierarchyLevel: Int32? = nil, name: String? = nil, onConflict: Atlassian.Jira.IssueTypeHierarchyPayload.OnConflict? = nil, pcri: String? = nil) {
            self.hierarchyLevel = hierarchyLevel
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
        }
    }
}

extension Atlassian.Jira.IssueTypeHierarchyPayload.OnConflict {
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

extension Atlassian.Jira.IssueTypeHierarchyPayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}
