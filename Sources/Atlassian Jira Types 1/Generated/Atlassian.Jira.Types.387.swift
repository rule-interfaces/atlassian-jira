public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandatoryFieldValue: Hashable, Sendable, JSON.Coded {
        public var value: [String]
        public var retain: Bool?
        public var type: Atlassian.Jira.MandatoryFieldValue.TypeValue?

        public init(value: [String], retain: Bool? = nil, type: Atlassian.Jira.MandatoryFieldValue.TypeValue? = nil) {
            self.value = value
            self.retain = retain
            self.type = type
        }
    }
}

extension Atlassian.Jira.MandatoryFieldValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adf": .adf
            case "raw": .raw
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adf: "adf"
        case .raw: "raw"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.MandatoryFieldValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adf
        case raw
        case other(String)
    }
}
