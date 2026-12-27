public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Eql: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var eql: Elastic.Elasticsearch.Path.Eql { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Eql {
    public struct Search: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Eql {
    public var search: Elastic.Elasticsearch.Path.Eql.Search { .init(contract: contract) }
}
