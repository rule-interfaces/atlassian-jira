public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AtlassianJiraContracts2.Forge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Panel: Panel.Interface, Sendable {
        public protocol Interface {
            var action: AtlassianJiraContracts2.Forge.Panel.Action { get }
        }
    }
}

extension AtlassianJiraContracts2.Forge.Panel: HTTP.Interface {}
