public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts4.Rest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forge: Forge.Interface, Sendable {
        public protocol Interface {
            var v1: AtlassianJiraContracts4.Rest.Forge.V1 { get }
        }
    }
}

extension AtlassianJiraContracts4.Rest.Forge: HTTP.Interface {}
