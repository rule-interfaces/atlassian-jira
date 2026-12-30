import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectArchetype: Hashable, Sendable, JSON.Coded {
        @Named("realType")
        public var realType: Atlassian.Jira.ProjectArchetype.RealType?
        public var style: Atlassian.Jira.ProjectArchetype.Style?
        public var type: Atlassian.Jira.ProjectArchetype.TypeValue?

        public init(realType: Atlassian.Jira.ProjectArchetype.RealType? = nil, style: Atlassian.Jira.ProjectArchetype.Style? = nil, type: Atlassian.Jira.ProjectArchetype.TypeValue? = nil) {
            self.realType = realType
            self.style = style
            self.type = type
        }
    }
}

extension Atlassian.Jira.ProjectArchetype.RealType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUSINESS": .business
            case "SOFTWARE": .software
            case "PRODUCT_DISCOVERY": .productDiscovery
            case "SERVICE_DESK": .serviceDesk
            case "CUSTOMER_SERVICE": .customerService
            case "OPS": .ops
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "BUSINESS"
        case .software: "SOFTWARE"
        case .productDiscovery: "PRODUCT_DISCOVERY"
        case .serviceDesk: "SERVICE_DESK"
        case .customerService: "CUSTOMER_SERVICE"
        case .ops: "OPS"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectArchetype.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "classic": .classic
            case "next-gen": .nextGen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .classic: "classic"
        case .nextGen: "next-gen"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectArchetype.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUSINESS": .business
            case "SOFTWARE": .software
            case "PRODUCT_DISCOVERY": .productDiscovery
            case "SERVICE_DESK": .serviceDesk
            case "CUSTOMER_SERVICE": .customerService
            case "OPS": .ops
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .business: "BUSINESS"
        case .software: "SOFTWARE"
        case .productDiscovery: "PRODUCT_DISCOVERY"
        case .serviceDesk: "SERVICE_DESK"
        case .customerService: "CUSTOMER_SERVICE"
        case .ops: "OPS"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.ProjectArchetype {
    public enum RealType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case software
        case productDiscovery
        case serviceDesk
        case customerService
        case ops
        case other(String)
    }
}

extension Atlassian.Jira.ProjectArchetype {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case classic
        case nextGen
        case other(String)
    }
}

extension Atlassian.Jira.ProjectArchetype {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case business
        case software
        case productDiscovery
        case serviceDesk
        case customerService
        case ops
        case other(String)
    }
}
