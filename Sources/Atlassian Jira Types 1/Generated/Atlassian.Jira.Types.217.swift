public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LicensedApplication: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var plan: Atlassian.Jira.LicensedApplication.Plan

        public init(id: String, plan: Atlassian.Jira.LicensedApplication.Plan) {
            self.id = id
            self.plan = plan
        }
    }
}

extension Atlassian.Jira.LicensedApplication.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNLICENSED": .unlicensed
            case "FREE": .free
            case "PAID": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unlicensed: "UNLICENSED"
        case .free: "FREE"
        case .paid: "PAID"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.LicensedApplication {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unlicensed
        case free
        case paid
        case other(String)
    }
}
