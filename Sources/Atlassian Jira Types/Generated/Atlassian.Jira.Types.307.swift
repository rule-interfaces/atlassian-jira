public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira {
    public enum IssueTypeDefaultValuePayload: Hashable, Sendable, JSON.Coded {
        indirect case issueTypeDefaultValueCascadingOptionPayload(Atlassian.Jira.IssueTypeDefaultValueCascadingOptionPayload)
        indirect case issueTypeDefaultValueMultipleOptionPayload(Atlassian.Jira.IssueTypeDefaultValueMultipleOptionPayload)
        indirect case issueTypeDefaultValueSingleOptionPayload(Atlassian.Jira.IssueTypeDefaultValueSingleOptionPayload)
        indirect case issueTypeDefaultValueSingleUserPickerPayload(Atlassian.Jira.IssueTypeDefaultValueSingleUserPickerPayload)
        indirect case issueTypeDefaultValueMultiUserPickerPayload(Atlassian.Jira.IssueTypeDefaultValueMultiUserPickerPayload)
        indirect case issueTypeDefaultValueSingleGroupPickerPayload(Atlassian.Jira.IssueTypeDefaultValueSingleGroupPickerPayload)
        indirect case issueTypeDefaultValueMultipleGroupPickerPayload(Atlassian.Jira.IssueTypeDefaultValueMultipleGroupPickerPayload)
        indirect case issueTypeDefaultValueDatePickerPayload(Atlassian.Jira.IssueTypeDefaultValueDatePickerPayload)
        indirect case issueTypeDefaultValueDateTimePickerPayload(Atlassian.Jira.IssueTypeDefaultValueDateTimePickerPayload)
        indirect case issueTypeDefaultValueUrlPayload(Atlassian.Jira.IssueTypeDefaultValueUrlPayload)
        indirect case issueTypeDefaultValueProjectPayload(Atlassian.Jira.IssueTypeDefaultValueProjectPayload)
        indirect case issueTypeDefaultValueFloatPayload(Atlassian.Jira.IssueTypeDefaultValueFloatPayload)
        indirect case issueTypeDefaultValueLabelsPayload(Atlassian.Jira.IssueTypeDefaultValueLabelsPayload)
        indirect case issueTypeDefaultValueTextFieldPayload(Atlassian.Jira.IssueTypeDefaultValueTextFieldPayload)
        indirect case issueTypeDefaultValueTextAreaPayload(Atlassian.Jira.IssueTypeDefaultValueTextAreaPayload)
        indirect case issueTypeDefaultValueLongTextPayload(Atlassian.Jira.IssueTypeDefaultValueLongTextPayload)
        indirect case issueTypeDefaultValueReadOnlyPayload(Atlassian.Jira.IssueTypeDefaultValueReadOnlyPayload)
        indirect case issueTypeDefaultValueSingleVersionPayload(Atlassian.Jira.IssueTypeDefaultValueSingleVersionPayload)
        indirect case issueTypeDefaultValueMultipleVersionPayload(Atlassian.Jira.IssueTypeDefaultValueMultipleVersionPayload)
        indirect case issueTypeDefaultValueForgeStringFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeStringFieldPayload)
        indirect case issueTypeDefaultValueForgeMultiStringFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeMultiStringFieldPayload)
        indirect case issueTypeDefaultValueForgeObjectFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeObjectFieldPayload)
        indirect case issueTypeDefaultValueForgeDateFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeDateFieldPayload)
        indirect case issueTypeDefaultValueForgeDateTimeFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeDateTimeFieldPayload)
        indirect case issueTypeDefaultValueForgeGroupFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeGroupFieldPayload)
        indirect case issueTypeDefaultValueForgeMultiGroupFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeMultiGroupFieldPayload)
        indirect case issueTypeDefaultValueForgeNumberFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeNumberFieldPayload)
        indirect case issueTypeDefaultValueForgeUserFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeUserFieldPayload)
        indirect case issueTypeDefaultValueForgeMultiUserFieldPayload(Atlassian.Jira.IssueTypeDefaultValueForgeMultiUserFieldPayload)
        case other(JSON)
    }
}

extension Atlassian.Jira.IssueTypeDefaultValuePayload {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("option.cascading") {
                    return .issueTypeDefaultValueCascadingOptionPayload(try Atlassian.Jira.IssueTypeDefaultValueCascadingOptionPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("option.multiple") {
                    return .issueTypeDefaultValueMultipleOptionPayload(try Atlassian.Jira.IssueTypeDefaultValueMultipleOptionPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("option.single") {
                    return .issueTypeDefaultValueSingleOptionPayload(try Atlassian.Jira.IssueTypeDefaultValueSingleOptionPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("single.user.select") {
                    return .issueTypeDefaultValueSingleUserPickerPayload(try Atlassian.Jira.IssueTypeDefaultValueSingleUserPickerPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("multi.user.select") {
                    return .issueTypeDefaultValueMultiUserPickerPayload(try Atlassian.Jira.IssueTypeDefaultValueMultiUserPickerPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("grouppicker.single") {
                    return .issueTypeDefaultValueSingleGroupPickerPayload(try Atlassian.Jira.IssueTypeDefaultValueSingleGroupPickerPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("grouppicker.multiple") {
                    return .issueTypeDefaultValueMultipleGroupPickerPayload(try Atlassian.Jira.IssueTypeDefaultValueMultipleGroupPickerPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("url") { return .issueTypeDefaultValueUrlPayload(try Atlassian.Jira.IssueTypeDefaultValueUrlPayload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") { return .issueTypeDefaultValueProjectPayload(try Atlassian.Jira.IssueTypeDefaultValueProjectPayload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("float") { return .issueTypeDefaultValueFloatPayload(try Atlassian.Jira.IssueTypeDefaultValueFloatPayload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("labels") { return .issueTypeDefaultValueLabelsPayload(try Atlassian.Jira.IssueTypeDefaultValueLabelsPayload.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("version.single") {
                    return .issueTypeDefaultValueSingleVersionPayload(try Atlassian.Jira.IssueTypeDefaultValueSingleVersionPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("version.multiple") {
                    return .issueTypeDefaultValueMultipleVersionPayload(try Atlassian.Jira.IssueTypeDefaultValueMultipleVersionPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.group") {
                    return .issueTypeDefaultValueForgeGroupFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeGroupFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.group.list") {
                    return .issueTypeDefaultValueForgeMultiGroupFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeMultiGroupFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.number") {
                    return .issueTypeDefaultValueForgeNumberFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeNumberFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.user") {
                    return .issueTypeDefaultValueForgeUserFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeUserFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.user.list") {
                    return .issueTypeDefaultValueForgeMultiUserFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeMultiUserFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("datepicker") {
                    return .issueTypeDefaultValueDatePickerPayload(try Atlassian.Jira.IssueTypeDefaultValueDatePickerPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("datetimepicker") {
                    return .issueTypeDefaultValueDateTimePickerPayload(try Atlassian.Jira.IssueTypeDefaultValueDateTimePickerPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("textfield") {
                    return .issueTypeDefaultValueTextFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueTextFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("textarea") {
                    return .issueTypeDefaultValueTextAreaPayload(try Atlassian.Jira.IssueTypeDefaultValueTextAreaPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("longtext") {
                    return .issueTypeDefaultValueLongTextPayload(try Atlassian.Jira.IssueTypeDefaultValueLongTextPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("readonly") {
                    return .issueTypeDefaultValueReadOnlyPayload(try Atlassian.Jira.IssueTypeDefaultValueReadOnlyPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.string") {
                    return .issueTypeDefaultValueForgeStringFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeStringFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.string.list") {
                    return .issueTypeDefaultValueForgeMultiStringFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeMultiStringFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.object") {
                    return .issueTypeDefaultValueForgeObjectFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeObjectFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.date") {
                    return .issueTypeDefaultValueForgeDateFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeDateFieldPayload.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.datetime") {
                    return .issueTypeDefaultValueForgeDateTimeFieldPayload(try Atlassian.Jira.IssueTypeDefaultValueForgeDateTimeFieldPayload.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .issueTypeDefaultValueCascadingOptionPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueCascadingOptionPayload.coder.json(value)
                case .issueTypeDefaultValueMultipleOptionPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueMultipleOptionPayload.coder.json(value)
                case .issueTypeDefaultValueSingleOptionPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueSingleOptionPayload.coder.json(value)
                case .issueTypeDefaultValueSingleUserPickerPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueSingleUserPickerPayload.coder.json(value)
                case .issueTypeDefaultValueMultiUserPickerPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueMultiUserPickerPayload.coder.json(value)
                case .issueTypeDefaultValueSingleGroupPickerPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueSingleGroupPickerPayload.coder.json(value)
                case .issueTypeDefaultValueMultipleGroupPickerPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueMultipleGroupPickerPayload.coder.json(value)
                case .issueTypeDefaultValueDatePickerPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueDatePickerPayload.coder.json(value)
                case .issueTypeDefaultValueDateTimePickerPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueDateTimePickerPayload.coder.json(value)
                case .issueTypeDefaultValueUrlPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueUrlPayload.coder.json(value)
                case .issueTypeDefaultValueProjectPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueProjectPayload.coder.json(value)
                case .issueTypeDefaultValueFloatPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueFloatPayload.coder.json(value)
                case .issueTypeDefaultValueLabelsPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueLabelsPayload.coder.json(value)
                case .issueTypeDefaultValueTextFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueTextFieldPayload.coder.json(value)
                case .issueTypeDefaultValueTextAreaPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueTextAreaPayload.coder.json(value)
                case .issueTypeDefaultValueLongTextPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueLongTextPayload.coder.json(value)
                case .issueTypeDefaultValueReadOnlyPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueReadOnlyPayload.coder.json(value)
                case .issueTypeDefaultValueSingleVersionPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueSingleVersionPayload.coder.json(value)
                case .issueTypeDefaultValueMultipleVersionPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueMultipleVersionPayload.coder.json(value)
                case .issueTypeDefaultValueForgeStringFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeStringFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeMultiStringFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeMultiStringFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeObjectFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeObjectFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeDateFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeDateFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeDateTimeFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeDateTimeFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeGroupFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeGroupFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeMultiGroupFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeMultiGroupFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeNumberFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeNumberFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeUserFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeUserFieldPayload.coder.json(value)
                case .issueTypeDefaultValueForgeMultiUserFieldPayload(let value): try Atlassian.Jira.IssueTypeDefaultValueForgeMultiUserFieldPayload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
