public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElasticElasticsearchContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ccr: Ccr.Interface, Sendable {
        public protocol Interface {
            var autoFollow: ElasticElasticsearchContracts1.Ccr.AutoFollow { get }
            var follow: ElasticElasticsearchContracts1.Ccr.Follow { get }
            var info: ElasticElasticsearchContracts1.Ccr.Info { get }
            var stats: ElasticElasticsearchContracts1.Ccr.Stats { get }
            var forgetFollower: ElasticElasticsearchContracts1.Ccr.ForgetFollower { get }
            var pauseFollow: ElasticElasticsearchContracts1.Ccr.PauseFollow { get }
            var resumeFollow: ElasticElasticsearchContracts1.Ccr.ResumeFollow { get }
            var unfollow: ElasticElasticsearchContracts1.Ccr.Unfollow { get }
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr: HTTP.Interface {}
