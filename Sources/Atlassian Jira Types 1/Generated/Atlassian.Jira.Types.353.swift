import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSchemePayload: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var items: [Atlassian.Jira.FieldAssociationItemPayload]?
        public var name: String?
        @Named("onConflict")
        public var onConflict: Atlassian.Jira.FieldSchemePayload.OnConflict?
        public var pcri: String?

        public init(
            description: String? = nil,
            items: [Atlassian.Jira.FieldAssociationItemPayload]? = nil,
            name: String? = nil,
            onConflict: Atlassian.Jira.FieldSchemePayload.OnConflict? = nil,
            pcri: String? = nil
        ) {
            self.description = description
            self.items = items
            self.name = name
            self.onConflict = onConflict
            self.pcri = pcri
        }
    }
}

extension Atlassian.Jira.FieldSchemePayload.OnConflict {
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

extension Atlassian.Jira.FieldSchemePayload {
    public enum OnConflict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fail
        case use
        case new
        case other(String)
    }
}
