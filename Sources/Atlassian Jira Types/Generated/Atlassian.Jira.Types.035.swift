public import Atlassian_Jira_Types_1
public import JSON

extension Atlassian.Jira {
    public enum CustomFieldContextDefaultValue: Hashable, Sendable, JSON.Coded {
        indirect case customFieldContextDefaultValueCascadingOption(Atlassian.Jira.CustomFieldContextDefaultValueCascadingOption)
        indirect case customFieldContextDefaultValueMultipleOption(Atlassian.Jira.CustomFieldContextDefaultValueMultipleOption)
        indirect case customFieldContextDefaultValueSingleOption(Atlassian.Jira.CustomFieldContextDefaultValueSingleOption)
        indirect case customFieldContextSingleUserPickerDefaults(Atlassian.Jira.CustomFieldContextSingleUserPickerDefaults)
        indirect case customFieldContextDefaultValueMultiUserPicker(Atlassian.Jira.CustomFieldContextDefaultValueMultiUserPicker)
        indirect case customFieldContextDefaultValueSingleGroupPicker(Atlassian.Jira.CustomFieldContextDefaultValueSingleGroupPicker)
        indirect case customFieldContextDefaultValueMultipleGroupPicker(Atlassian.Jira.CustomFieldContextDefaultValueMultipleGroupPicker)
        indirect case customFieldContextDefaultValueDate(Atlassian.Jira.CustomFieldContextDefaultValueDate)
        indirect case customFieldContextDefaultValueDateTime(Atlassian.Jira.CustomFieldContextDefaultValueDateTime)
        indirect case customFieldContextDefaultValueUrl(Atlassian.Jira.CustomFieldContextDefaultValueURL)
        indirect case customFieldContextDefaultValueProject(Atlassian.Jira.CustomFieldContextDefaultValueProject)
        indirect case customFieldContextDefaultValueFloat(Atlassian.Jira.CustomFieldContextDefaultValueFloat)
        indirect case customFieldContextDefaultValueLabels(Atlassian.Jira.CustomFieldContextDefaultValueLabels)
        indirect case customFieldContextDefaultValueTextField(Atlassian.Jira.CustomFieldContextDefaultValueTextField)
        indirect case customFieldContextDefaultValueTextArea(Atlassian.Jira.CustomFieldContextDefaultValueTextArea)
        indirect case customFieldContextDefaultValueLongText(Atlassian.Jira.CustomFieldContextDefaultValueLongText)
        indirect case customFieldContextDefaultValueReadOnly(Atlassian.Jira.CustomFieldContextDefaultValueReadOnly)
        indirect case customFieldContextDefaultValueSingleVersionPicker(Atlassian.Jira.CustomFieldContextDefaultValueSingleVersionPicker)
        indirect case customFieldContextDefaultValueMultipleVersionPicker(Atlassian.Jira.CustomFieldContextDefaultValueMultipleVersionPicker)
        indirect case customFieldContextDefaultValueForgeStringField(Atlassian.Jira.CustomFieldContextDefaultValueForgeStringField)
        indirect case customFieldContextDefaultValueForgeMultiStringField(Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiStringField)
        indirect case customFieldContextDefaultValueForgeObjectField(Atlassian.Jira.CustomFieldContextDefaultValueForgeObjectField)
        indirect case customFieldContextDefaultValueForgeDateTimeField(Atlassian.Jira.CustomFieldContextDefaultValueForgeDateTimeField)
        indirect case customFieldContextDefaultValueForgeGroupField(Atlassian.Jira.CustomFieldContextDefaultValueForgeGroupField)
        indirect case customFieldContextDefaultValueForgeMultiGroupField(Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiGroupField)
        indirect case customFieldContextDefaultValueForgeNumberField(Atlassian.Jira.CustomFieldContextDefaultValueForgeNumberField)
        indirect case customFieldContextDefaultValueForgeUserField(Atlassian.Jira.CustomFieldContextDefaultValueForgeUserField)
        indirect case customFieldContextDefaultValueForgeMultiUserField(Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiUserField)
        case other(JSON)
    }
}

extension Atlassian.Jira.CustomFieldContextDefaultValue {
    public static var coder: Atlassian.Jira.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("option.cascading") {
                    return .customFieldContextDefaultValueCascadingOption(try Atlassian.Jira.CustomFieldContextDefaultValueCascadingOption.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("option.multiple") {
                    return .customFieldContextDefaultValueMultipleOption(try Atlassian.Jira.CustomFieldContextDefaultValueMultipleOption.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("option.single") {
                    return .customFieldContextDefaultValueSingleOption(try Atlassian.Jira.CustomFieldContextDefaultValueSingleOption.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("single.user.select") {
                    return .customFieldContextSingleUserPickerDefaults(try Atlassian.Jira.CustomFieldContextSingleUserPickerDefaults.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("multi.user.select") {
                    return .customFieldContextDefaultValueMultiUserPicker(try Atlassian.Jira.CustomFieldContextDefaultValueMultiUserPicker.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("grouppicker.single") {
                    return .customFieldContextDefaultValueSingleGroupPicker(try Atlassian.Jira.CustomFieldContextDefaultValueSingleGroupPicker.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("grouppicker.multiple") {
                    return .customFieldContextDefaultValueMultipleGroupPicker(try Atlassian.Jira.CustomFieldContextDefaultValueMultipleGroupPicker.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("url") { return .customFieldContextDefaultValueUrl(try Atlassian.Jira.CustomFieldContextDefaultValueURL.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("project") {
                    return .customFieldContextDefaultValueProject(try Atlassian.Jira.CustomFieldContextDefaultValueProject.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("float") { return .customFieldContextDefaultValueFloat(try Atlassian.Jira.CustomFieldContextDefaultValueFloat.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("labels") { return .customFieldContextDefaultValueLabels(try Atlassian.Jira.CustomFieldContextDefaultValueLabels.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("version.single") {
                    return .customFieldContextDefaultValueSingleVersionPicker(try Atlassian.Jira.CustomFieldContextDefaultValueSingleVersionPicker.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("version.multiple") {
                    return .customFieldContextDefaultValueMultipleVersionPicker(try Atlassian.Jira.CustomFieldContextDefaultValueMultipleVersionPicker.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.group") {
                    return .customFieldContextDefaultValueForgeGroupField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeGroupField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.group.list") {
                    return .customFieldContextDefaultValueForgeMultiGroupField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiGroupField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.number") {
                    return .customFieldContextDefaultValueForgeNumberField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeNumberField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.user") {
                    return .customFieldContextDefaultValueForgeUserField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeUserField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.user.list") {
                    return .customFieldContextDefaultValueForgeMultiUserField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiUserField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("datepicker") { return .customFieldContextDefaultValueDate(try Atlassian.Jira.CustomFieldContextDefaultValueDate.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("datetimepicker") {
                    return .customFieldContextDefaultValueDateTime(try Atlassian.Jira.CustomFieldContextDefaultValueDateTime.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("textfield") {
                    return .customFieldContextDefaultValueTextField(try Atlassian.Jira.CustomFieldContextDefaultValueTextField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("textarea") {
                    return .customFieldContextDefaultValueTextArea(try Atlassian.Jira.CustomFieldContextDefaultValueTextArea.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("longtext") {
                    return .customFieldContextDefaultValueLongText(try Atlassian.Jira.CustomFieldContextDefaultValueLongText.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("readonly") {
                    return .customFieldContextDefaultValueReadOnly(try Atlassian.Jira.CustomFieldContextDefaultValueReadOnly.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.string") {
                    return .customFieldContextDefaultValueForgeStringField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeStringField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.string.list") {
                    return .customFieldContextDefaultValueForgeMultiStringField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiStringField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.object") {
                    return .customFieldContextDefaultValueForgeObjectField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeObjectField.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("forge.datetime") {
                    return .customFieldContextDefaultValueForgeDateTimeField(try Atlassian.Jira.CustomFieldContextDefaultValueForgeDateTimeField.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customFieldContextDefaultValueCascadingOption(let value): try Atlassian.Jira.CustomFieldContextDefaultValueCascadingOption.coder.json(value)
                case .customFieldContextDefaultValueMultipleOption(let value): try Atlassian.Jira.CustomFieldContextDefaultValueMultipleOption.coder.json(value)
                case .customFieldContextDefaultValueSingleOption(let value): try Atlassian.Jira.CustomFieldContextDefaultValueSingleOption.coder.json(value)
                case .customFieldContextSingleUserPickerDefaults(let value): try Atlassian.Jira.CustomFieldContextSingleUserPickerDefaults.coder.json(value)
                case .customFieldContextDefaultValueMultiUserPicker(let value): try Atlassian.Jira.CustomFieldContextDefaultValueMultiUserPicker.coder.json(value)
                case .customFieldContextDefaultValueSingleGroupPicker(let value): try Atlassian.Jira.CustomFieldContextDefaultValueSingleGroupPicker.coder.json(value)
                case .customFieldContextDefaultValueMultipleGroupPicker(let value): try Atlassian.Jira.CustomFieldContextDefaultValueMultipleGroupPicker.coder.json(value)
                case .customFieldContextDefaultValueDate(let value): try Atlassian.Jira.CustomFieldContextDefaultValueDate.coder.json(value)
                case .customFieldContextDefaultValueDateTime(let value): try Atlassian.Jira.CustomFieldContextDefaultValueDateTime.coder.json(value)
                case .customFieldContextDefaultValueUrl(let value): try Atlassian.Jira.CustomFieldContextDefaultValueURL.coder.json(value)
                case .customFieldContextDefaultValueProject(let value): try Atlassian.Jira.CustomFieldContextDefaultValueProject.coder.json(value)
                case .customFieldContextDefaultValueFloat(let value): try Atlassian.Jira.CustomFieldContextDefaultValueFloat.coder.json(value)
                case .customFieldContextDefaultValueLabels(let value): try Atlassian.Jira.CustomFieldContextDefaultValueLabels.coder.json(value)
                case .customFieldContextDefaultValueTextField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueTextField.coder.json(value)
                case .customFieldContextDefaultValueTextArea(let value): try Atlassian.Jira.CustomFieldContextDefaultValueTextArea.coder.json(value)
                case .customFieldContextDefaultValueLongText(let value): try Atlassian.Jira.CustomFieldContextDefaultValueLongText.coder.json(value)
                case .customFieldContextDefaultValueReadOnly(let value): try Atlassian.Jira.CustomFieldContextDefaultValueReadOnly.coder.json(value)
                case .customFieldContextDefaultValueSingleVersionPicker(let value): try Atlassian.Jira.CustomFieldContextDefaultValueSingleVersionPicker.coder.json(value)
                case .customFieldContextDefaultValueMultipleVersionPicker(let value): try Atlassian.Jira.CustomFieldContextDefaultValueMultipleVersionPicker.coder.json(value)
                case .customFieldContextDefaultValueForgeStringField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeStringField.coder.json(value)
                case .customFieldContextDefaultValueForgeMultiStringField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiStringField.coder.json(value)
                case .customFieldContextDefaultValueForgeObjectField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeObjectField.coder.json(value)
                case .customFieldContextDefaultValueForgeDateTimeField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeDateTimeField.coder.json(value)
                case .customFieldContextDefaultValueForgeGroupField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeGroupField.coder.json(value)
                case .customFieldContextDefaultValueForgeMultiGroupField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiGroupField.coder.json(value)
                case .customFieldContextDefaultValueForgeNumberField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeNumberField.coder.json(value)
                case .customFieldContextDefaultValueForgeUserField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeUserField.coder.json(value)
                case .customFieldContextDefaultValueForgeMultiUserField(let value): try Atlassian.Jira.CustomFieldContextDefaultValueForgeMultiUserField.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
