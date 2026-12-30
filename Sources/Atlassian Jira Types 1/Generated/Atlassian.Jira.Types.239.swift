public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JqlFunctionPrecomputation: Hashable, Sendable, JSON.Coded {
        public var arguments: [String]?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: String?
        public var field: String?
        @Named("functionKey")
        public var functionKey: String?
        @Named("functionName")
        public var functionName: String?
        public var id: String?
        public var `operator`: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var used: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: String?

        public init(
            arguments: [String]? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: String? = nil,
            field: String? = nil,
            functionKey: String? = nil,
            functionName: String? = nil,
            id: String? = nil,
            operator: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            used: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            value: String? = nil
        ) {
            self.arguments = arguments
            self.created = created
            self.error = error
            self.field = field
            self.functionKey = functionKey
            self.functionName = functionName
            self.id = id
            self.`operator` = `operator`
            self.updated = updated
            self.used = used
            self.value = value
        }
    }
}
