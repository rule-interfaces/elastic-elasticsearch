public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts5.Ml.TrainedModels {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployment: Deployment.Interface, Sendable {
        public protocol Interface {
            var cache: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Cache { get }
            var start: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Start { get }
            var stop: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Stop { get }
            var update: ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment.Update { get }
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.TrainedModels.Deployment: HTTP.Interface {}
