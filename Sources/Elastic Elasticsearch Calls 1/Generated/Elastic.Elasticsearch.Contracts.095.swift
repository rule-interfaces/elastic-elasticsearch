public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Scripts: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var scripts: Elastic.Elasticsearch.Path.Scripts { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Scripts {
    public struct Painless: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Scripts {
    public var painless: Elastic.Elasticsearch.Path.Scripts.Painless { .init(contract: contract) }
}
