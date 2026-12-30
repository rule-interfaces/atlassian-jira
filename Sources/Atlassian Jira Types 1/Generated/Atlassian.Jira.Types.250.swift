import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDateFieldRequest: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.CreateDateFieldRequest.TypeValue
        @Named("dateCustomFieldId")
        public var dateCustomFieldId: Int64?

        public init(type: Atlassian.Jira.CreateDateFieldRequest.TypeValue, dateCustomFieldId: Int64? = nil) {
            self.type = type
            self.dateCustomFieldId = dateCustomFieldId
        }
    }
}

extension Atlassian.Jira.CreateDateFieldRequest.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DueDate": .dueDate
            case "TargetStartDate": .targetStartDate
            case "TargetEndDate": .targetEndDate
            case "DateCustomField": .dateCustomField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dueDate: "DueDate"
        case .targetStartDate: "TargetStartDate"
        case .targetEndDate: "TargetEndDate"
        case .dateCustomField: "DateCustomField"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.CreateDateFieldRequest {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dueDate
        case targetStartDate
        case targetEndDate
        case dateCustomField
        case other(String)
    }
}
