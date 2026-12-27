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
    public struct CircuitBreaker: CircuitBreaker.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCircuitBreakerCircuitBreakerRecord]
            func list(
                circuitBreakerPatterns: String,
                _ query: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery
            ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCircuitBreakerCircuitBreakerRecord]
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker: HTTP.Interface {}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/circuit_breaker"
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.ListCircuitBreakerPatterns: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_cat/circuit_breaker"
        \.circuitBreakerPatterns
        HTTP.Query.form(ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.self)
    }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker {
    public enum Request {}
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatCircuitBreakerColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var local: Bool?
        public var masterTimeout: String?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatCircuitBreakerColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Time? = nil
        ) {
            self.h = h
            self.s = s
            self.local = local
            self.masterTimeout = masterTimeout
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListCircuitBreakerPatternsQuery: Hashable, Sendable, Form.Coded {
        public var h: Elastic.Elasticsearch.CatTypesCatCircuitBreakerColumnsForm?
        public var s: Elastic.Elasticsearch.NamesForm?
        public var local: Bool?
        public var masterTimeout: String?
        public var format: String?
        public var help: Bool?
        public var v: Bool?
        public var bytes: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Bytes?
        public var time: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Time?

        public init(
            h: Elastic.Elasticsearch.CatTypesCatCircuitBreakerColumnsForm? = nil,
            s: Elastic.Elasticsearch.NamesForm? = nil,
            local: Bool? = nil,
            masterTimeout: String? = nil,
            format: String? = nil,
            help: Bool? = nil,
            v: Bool? = nil,
            bytes: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Bytes? = nil,
            time: ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Time? = nil
        ) {
            self.h = h
            self.s = s
            self.local = local
            self.masterTimeout = masterTimeout
            self.format = format
            self.help = help
            self.v = v
            self.bytes = bytes
            self.time = time
        }
    }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListQuery {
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

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Bytes {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery.Time {
    public var description: String { rawValue }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery {
    public enum Bytes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case b
        case kb
        case mb
        case gb
        case tb
        case pb
    }
}

extension ElasticElasticsearchContracts1.Cat.CircuitBreaker.Request.ListCircuitBreakerPatternsQuery {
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
