public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira {
    public enum MandatoryField: Hashable, Sendable, JSON.Coded {
        indirect case mandatoryFieldValue(Atlassian.Jira.MandatoryFieldValue)
        indirect case mandatoryFieldValueForAdf(Atlassian.Jira.MandatoryFieldValueForADF)
        case other(JSON)
    }
}

extension Atlassian.Jira.MandatoryField {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("adf") { return .mandatoryFieldValueForAdf(try Atlassian.Jira.MandatoryFieldValueForADF.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("raw") { return .mandatoryFieldValue(try Atlassian.Jira.MandatoryFieldValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .mandatoryFieldValue(let value): try Atlassian.Jira.MandatoryFieldValue.coder.json(value)
                case .mandatoryFieldValueForAdf(let value): try Atlassian.Jira.MandatoryFieldValueForADF.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
