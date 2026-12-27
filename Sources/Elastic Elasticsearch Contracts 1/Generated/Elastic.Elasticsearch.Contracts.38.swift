import Coder_Macros
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts1.Ccr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForgetFollower: ForgetFollower.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Ccr.ForgetFollower.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.ForgetFollower: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Ccr.ForgetFollower.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_ccr/forget_follower"
        HTTP.Query.form(ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts1.Ccr.ForgetFollower {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var timeout: String?

        public init(timeout: String? = nil) {
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.ForgetFollower.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var followerCluster: String?
        public var followerIndex: String?
        public var followerIndexUuid: String?
        public var leaderRemoteCluster: String?

        public init(followerCluster: String? = nil, followerIndex: String? = nil, followerIndexUuid: String? = nil, leaderRemoteCluster: String? = nil) {
            self.followerCluster = followerCluster
            self.followerIndex = followerIndex
            self.followerIndexUuid = followerIndexUuid
            self.leaderRemoteCluster = leaderRemoteCluster
        }
    }
}

extension ElasticElasticsearchContracts1.Ccr.ForgetFollower {
    public enum Reply {}
}

extension ElasticElasticsearchContracts1.Ccr.ForgetFollower.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("_shards")
        public var shards: Elastic.Elasticsearch.ShardStatistics

        public init(shards: Elastic.Elasticsearch.ShardStatistics) {
            self.shards = shards
        }
    }
}
