public import Elastic_Elasticsearch_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upgrade: Upgrade.Interface, Sendable {
        public protocol Interface {
            var stats: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Stats { get }
            func callAsFunction(
                jobId: String,
                snapshotId: String,
                _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade: HTTP.Interface {}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_ml/anomaly_detectors"
        \.jobId
        "model_snapshots"
        \.snapshotId
        "_upgrade"
        HTTP.Query.form(ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var waitForCompletion: Bool?
        public var timeout: String?

        public init(waitForCompletion: Bool? = nil, timeout: String? = nil) {
            self.waitForCompletion = waitForCompletion
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade {
    public enum Reply {}
}

extension ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Upgrade.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var node: String
        public var completed: Bool

        public init(node: String, completed: Bool) {
            self.node = node
            self.completed = completed
        }
    }
}
