public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionPayload: Hashable, Sendable, JSON.Coded {
        @Named("addAddonRole")
        public var addAddonRole: Bool?
        public var description: String?
        public var grants: [Atlassian.Jira.PermissionGrantDTO]?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.PermissionPayload.OnConflict?
        public var pcri: String?

        public init(
            addAddonRole: Bool? = nil,
            description: String? = nil,
            grants: [Atlassian.Jira.PermissionGrantDTO]? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.PermissionPayload.OnConflict? = nil,
            pcri: String? = nil
        ) {
            self.addAddonRole = addAddonRole
            self.description = description
            self.grants = grants
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
        }
    }
}

extension Atlassian.Jira.PermissionPayload.OnConflict {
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

extension Atlassian.Jira.PermissionPayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}
