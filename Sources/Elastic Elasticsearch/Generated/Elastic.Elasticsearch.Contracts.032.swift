public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct Render: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var render: Elastic.Elasticsearch.Path.Render { .init(contract: contract) }
}
