public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Render: Render.Interface, Sendable {
        public protocol Interface {
            var template: ElasticElasticsearchContracts6.Render.Template { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Render: HTTP.Interface {}
