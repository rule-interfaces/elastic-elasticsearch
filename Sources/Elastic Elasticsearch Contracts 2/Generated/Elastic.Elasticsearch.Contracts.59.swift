public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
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

extension ElasticElasticsearchContracts2.Graph {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Explore: Explore.Interface, Sendable {
        public protocol Interface {
            func get(
                index: String,
                _ query: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.GetQuery,
                _ request: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.Get
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Graph.Explore.Reply.Get
            func callAsFunction(
                index: String,
                _ query: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunctionQuery,
                _ request: ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunction
            ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Graph.Explore.Reply.CallAsFunction
        }
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore: HTTP.Interface {}

extension ElasticElasticsearchContracts2.Graph.Explore.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("_inference/{}/{}", "_nodes/{}/{}", "_snapshot/{}/{}", "_synonyms/{}/{}")
        \.index
        "_graph/explore"
        HTTP.Query.form(ElasticElasticsearchContracts2.Graph.Explore.RequestValues.GetQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Graph.Explore.RequestValues.Get.self)
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("_create_from/{}/{}", "_inference/{}/{}", "_scripts/{}/{}", "_snapshot/{}/{}")
        \.index
        "_graph/explore"
        HTTP.Query.form(ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(ElasticElasticsearchContracts2.Graph.Explore.RequestValues.CallAsFunction.self)
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore {
    public enum RequestValues {}
}

extension ElasticElasticsearchContracts2.Graph.Explore.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?

        public init(routing: Elastic.Elasticsearch.TypesRoutingForm? = nil, timeout: String? = nil) {
            self.routing = routing
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var connections: Elastic.Elasticsearch.GraphHop?
        public var controls: Elastic.Elasticsearch.GraphExploreControls?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var vertices: [Elastic.Elasticsearch.GraphVertexDefinition]?

        public init(
            connections: Elastic.Elasticsearch.GraphHop? = nil,
            controls: Elastic.Elasticsearch.GraphExploreControls? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            vertices: [Elastic.Elasticsearch.GraphVertexDefinition]? = nil
        ) {
            self.connections = connections
            self.controls = controls
            self.query = query
            self.vertices = vertices
        }
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var routing: Elastic.Elasticsearch.TypesRoutingForm?
        public var timeout: String?

        public init(routing: Elastic.Elasticsearch.TypesRoutingForm? = nil, timeout: String? = nil) {
            self.routing = routing
            self.timeout = timeout
        }
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var connections: Elastic.Elasticsearch.GraphHop?
        public var controls: Elastic.Elasticsearch.GraphExploreControls?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?
        public var vertices: [Elastic.Elasticsearch.GraphVertexDefinition]?

        public init(
            connections: Elastic.Elasticsearch.GraphHop? = nil,
            controls: Elastic.Elasticsearch.GraphExploreControls? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil,
            vertices: [Elastic.Elasticsearch.GraphVertexDefinition]? = nil
        ) {
            self.connections = connections
            self.controls = controls
            self.query = query
            self.vertices = vertices
        }
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore {
    public enum Reply {}
}

extension ElasticElasticsearchContracts2.Graph.Explore.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var connections: [Elastic.Elasticsearch.GraphConnection]
        public var failures: [Elastic.Elasticsearch.ShardFailure]
        public var timedOut: Bool
        public var took: Int64
        public var vertices: [Elastic.Elasticsearch.GraphVertex]

        public init(connections: [Elastic.Elasticsearch.GraphConnection], failures: [Elastic.Elasticsearch.ShardFailure], timedOut: Bool, took: Int64, vertices: [Elastic.Elasticsearch.GraphVertex]) {
            self.connections = connections
            self.failures = failures
            self.timedOut = timedOut
            self.took = took
            self.vertices = vertices
        }
    }
}

extension ElasticElasticsearchContracts2.Graph.Explore.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var connections: [Elastic.Elasticsearch.GraphConnection]
        public var failures: [Elastic.Elasticsearch.ShardFailure]
        public var timedOut: Bool
        public var took: Int64
        public var vertices: [Elastic.Elasticsearch.GraphVertex]

        public init(connections: [Elastic.Elasticsearch.GraphConnection], failures: [Elastic.Elasticsearch.ShardFailure], timedOut: Bool, took: Int64, vertices: [Elastic.Elasticsearch.GraphVertex]) {
            self.connections = connections
            self.failures = failures
            self.timedOut = timedOut
            self.took = took
            self.vertices = vertices
        }
    }
}
