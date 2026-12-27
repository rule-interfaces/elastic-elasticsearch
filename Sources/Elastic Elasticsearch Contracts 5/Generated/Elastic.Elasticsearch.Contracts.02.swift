public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            var clear: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache.Clear { get }
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache: HTTP.Interface {}
