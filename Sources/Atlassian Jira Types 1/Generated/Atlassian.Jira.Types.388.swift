public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MandatoryFieldValueForADF: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.MandatoryFieldValueForADF.TypeValue
        public var value: JSON
        public var retain: Bool?

        public init(type: Atlassian.Jira.MandatoryFieldValueForADF.TypeValue, value: JSON, retain: Bool? = nil) {
            self.type = type
            self.value = value
            self.retain = retain
        }
    }
}

extension Atlassian.Jira.MandatoryFieldValueForADF.TypeValue {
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

extension Atlassian.Jira.MandatoryFieldValueForADF {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adf
        case raw
        case other(String)
    }
}
