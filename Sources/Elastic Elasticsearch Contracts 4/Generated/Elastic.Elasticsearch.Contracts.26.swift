public import Elastic_Elasticsearch_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts4.License {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrialStatus: TrialStatus.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts4.License.TrialStatus.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts4.License.TrialStatus: HTTP.Interface {}

extension ElasticElasticsearchContracts4.License.TrialStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_license/trial_status"
    }
}

extension ElasticElasticsearchContracts4.License.TrialStatus {
    public enum Reply {}
}

extension ElasticElasticsearchContracts4.License.TrialStatus.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var eligibleToStartTrial: Bool

        public init(eligibleToStartTrial: Bool) {
            self.eligibleToStartTrial = eligibleToStartTrial
        }
    }
}
