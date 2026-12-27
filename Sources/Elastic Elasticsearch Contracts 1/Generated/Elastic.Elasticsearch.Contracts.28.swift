public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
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
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSnapshotsSnapshotsRecord]
            func list(
                repository: String,
                _ query: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatSnapshotsSnapshotsRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.Snapshots.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/snapshots"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.ListRepository: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/snapshots"
        \.repository
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ignoreUnavailable: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatSnapshotsColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var masterTimeout: String?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Time?

        public init(
            ignoreUnavailable: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatSnapshotsColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            masterTimeout: String? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Time? = nil
        ) {
            self.ignoreUnavailable = ignoreUnavailable
            self.h = h
            self.s = s
            self.masterTimeout = masterTimeout
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRepositoryQuery: Hashable, Sendable, Form.Coded {
        public var ignoreUnavailable: Bool?
        public var h: Elastic.Elasticsearch.CatTypesCatSnapshotsColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var masterTimeout: String?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Time?

        public init(
            ignoreUnavailable: Bool? = nil,
            h: Elastic.Elasticsearch.CatTypesCatSnapshotsColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            masterTimeout: String? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Time? = nil
        ) {
            self.ignoreUnavailable = ignoreUnavailable
            self.h = h
            self.s = s
            self.masterTimeout = masterTimeout
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.Snapshots.Request.ListRepositoryQuery {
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
