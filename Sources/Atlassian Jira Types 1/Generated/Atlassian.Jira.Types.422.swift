public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditUserAvatarUrls: Hashable, Sendable, JSON.Coded {
        @Named("16x16")
        public var _16X16: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("24x24")
        public var _24X24: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("32x32")
        public var _32X32: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("48x48")
        public var _48X48: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            _16X16: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            _24X24: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            _32X32: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            _48X48: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self._16X16 = _16X16
            self._24X24 = _24X24
            self._32X32 = _32X32
            self._48X48 = _48X48
        }
    }
}
