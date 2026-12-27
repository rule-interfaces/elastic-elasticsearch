public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Eql.Search {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Eql.Search {
    public var status: Elastic.Elasticsearch.Path.Eql.Search.Status { .init(contract: contract) }
}
