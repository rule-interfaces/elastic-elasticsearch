public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts2.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Painless: Painless.Interface, Sendable {
        public protocol Interface {
            var execute: ElasticElasticsearchContracts2.Scripts.Painless.Execute { get }
        }
    }
}

extension ElasticElasticsearchContracts2.Scripts.Painless: HTTP.Interface {}
