public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchOperation: Hashable, Sendable, JSON.Coded {
        public var op: Atlassian.Jira.PatchOperation.Op
        public var path: String
        public var from: String?
        public var value: JSON?

        public init(op: Atlassian.Jira.PatchOperation.Op, path: String, from: String? = nil, value: JSON? = nil) {
            self.op = op
            self.path = path
            self.from = from
            self.value = value
        }
    }
}

extension Atlassian.Jira.PatchOperation.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "remove": .remove
            case "replace": .replace
            case "move": .move
            case "copy": .copy
            case "test": .test
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .remove: "remove"
        case .replace: "replace"
        case .move: "move"
        case .copy: "copy"
        case .test: "test"
        case .other(let value): value
        }
    }
}

extension Atlassian.Jira.PatchOperation {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case remove
        case replace
        case move
        case copy
        case test
        case other(String)
    }
}
