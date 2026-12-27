public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.AsyncSearch {
    public struct Status: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.AsyncSearch {
    public var status: Elastic.Elasticsearch.Path.AsyncSearch.Status { .init(contract: contract) }
}
