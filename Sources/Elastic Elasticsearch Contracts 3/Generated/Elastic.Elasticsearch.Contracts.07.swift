public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Migration: Migration.Interface, Sendable {
        public protocol Interface {
            var reindex: ElasticElasticsearchContracts3.Migration.Reindex { get }
            var deprecations: ElasticElasticsearchContracts3.Migration.Deprecations { get }
            var systemFeatures: ElasticElasticsearchContracts3.Migration.SystemFeatures { get }
        }
    }
}

extension ElasticElasticsearchContracts3.Migration: HTTP.Interface {}
