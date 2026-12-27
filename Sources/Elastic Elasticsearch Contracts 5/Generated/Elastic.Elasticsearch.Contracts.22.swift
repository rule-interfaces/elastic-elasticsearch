public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            var buckets: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Buckets { get }
            var categories: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Categories { get }
            var influencers: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Influencers { get }
            var overallBuckets: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.OverallBuckets { get }
            var records: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results.Records { get }
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Results: HTTP.Interface {}
