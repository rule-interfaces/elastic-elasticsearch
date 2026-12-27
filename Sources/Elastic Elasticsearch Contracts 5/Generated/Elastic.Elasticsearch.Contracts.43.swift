public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ml: Ml.Interface, Sendable {
        public protocol Interface {
            var trainedModels: ElasticElasticsearchContracts5.Ml.TrainedModels { get }
            var anomalyDetectors: ElasticElasticsearchContracts5.Ml.AnomalyDetectors { get }
            var calendars: ElasticElasticsearchContracts5.Ml.Calendars { get }
            var dataFrame: ElasticElasticsearchContracts5.Ml.DataFrame { get }
            var datafeeds: ElasticElasticsearchContracts5.Ml.Datafeeds { get }
            var deleteExpiredData: ElasticElasticsearchContracts5.Ml.DeleteExpiredData { get }
            var filters: ElasticElasticsearchContracts5.Ml.Filters { get }
            var memory: ElasticElasticsearchContracts5.Ml.Memory { get }
            var info: ElasticElasticsearchContracts5.Ml.Info { get }
            var setUpgradeMode: ElasticElasticsearchContracts5.Ml.SetUpgradeMode { get }
        }
    }
}

extension ElasticElasticsearchContracts5.Ml: HTTP.Interface {}
