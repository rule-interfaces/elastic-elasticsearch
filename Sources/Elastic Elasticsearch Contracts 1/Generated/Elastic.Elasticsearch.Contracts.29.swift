public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElasticElasticsearchContracts1.Cat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatTasksTasksRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Tasks: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/tasks"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Tasks {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var actions: [String]?
        public var detailed: Bool?
        public var nodes: [String]?
        public var parentTaskId: String?
        public var h: Elastic.Elasticsearch.CatTypesCatTasksColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var timeout: String?
        public var waitForCompletion: Bool?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Time?

        public init(
            actions: [String]? = nil,
            detailed: Bool? = nil,
            nodes: [String]? = nil,
            parentTaskId: String? = nil,
            h: Elastic.Elasticsearch.CatTypesCatTasksColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            timeout: String? = nil,
            waitForCompletion: Bool? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Time? = nil
        ) {
            self.actions = actions
            self.detailed = detailed
            self.nodes = nodes
            self.parentTaskId = parentTaskId
            self.h = h
            self.s = s
            self.timeout = timeout
            self.waitForCompletion = waitForCompletion
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Tasks.Request.ListQuery {
    public enum Time: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nanos
        case micros
        case ms
        case s
        case m
        case h
        case d
    }
}
