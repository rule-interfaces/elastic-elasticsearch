public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElasticElasticsearchContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Forcemerge: Forcemerge.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: ElasticElasticsearchContracts3.Forcemerge.RequestValues.CallAsFunctionQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesForcemergeForceMergeResponseBody
        }
    }
}

extension ElasticElasticsearchContracts3.Forcemerge: HTTP.Interface {}

extension ElasticElasticsearchContracts3.Forcemerge.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "_forcemerge"
        HTTP.Query.form(ElasticElasticsearchContracts3.Forcemerge.RequestValues.CallAsFunctionQuery.self)
    }
}

extension ElasticElasticsearchContracts3.Forcemerge {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts3.Forcemerge.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var allowNoIndices: Bool?
        public var expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm?
        public var flush: Bool?
        public var ignoreUnavailable: Bool?
        public var maxNumSegments: Int64?
        public var onlyExpungeDeletes: Bool?
        public var waitForCompletion: Bool?

        public init(
            allowNoIndices: Bool? = nil,
            expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
            flush: Bool? = nil,
            ignoreUnavailable: Bool? = nil,
            maxNumSegments: Int64? = nil,
            onlyExpungeDeletes: Bool? = nil,
            waitForCompletion: Bool? = nil
        ) {
            self.allowNoIndices = allowNoIndices
            self.expandWildcards = expandWildcards
            self.flush = flush
            self.ignoreUnavailable = ignoreUnavailable
            self.maxNumSegments = maxNumSegments
            self.onlyExpungeDeletes = onlyExpungeDeletes
            self.waitForCompletion = waitForCompletion
        }
    }
}
