public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldLastUsed: Hashable, Sendable, JSON.Coded {
        public var type: Atlassian.Jira.FieldLastUsed.TypeValue?
        public var value: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(type: Atlassian.Jira.FieldLastUsed.TypeValue? = nil, value: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.type = type
            self.value = value
        }
    }
}

extension Atlassian.Jira.FieldLastUsed.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRACKED": .tracked
            case "NOT_TRACKED": .notTracked
            case "NO_INFORMATION": .noInformation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tracked: "TRACKED"
        case .notTracked: "NOT_TRACKED"
        case .noInformation: "NO_INFORMATION"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.FieldLastUsed {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tracked
        case notTracked
        case noInformation
        case other(String)
    }
}
