public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rollup: Rollup.Interface, Sendable {
        public protocol Interface {
            var job: ElasticElasticsearchContracts6.Rollup.Job { get }
            var data: ElasticElasticsearchContracts6.Rollup.Data { get }
        }
    }
}

extension ElasticElasticsearchContracts6.Rollup: HTTP.Interface {}
