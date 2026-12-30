public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest.Forge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var app: AtlassianJiraContracts4.Rest.Forge.V1.App { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.Forge.V1: HTTP.Interface {}
