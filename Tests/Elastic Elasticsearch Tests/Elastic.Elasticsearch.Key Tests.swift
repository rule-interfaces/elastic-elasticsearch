import Elastic_Elasticsearch
import Testing

@Suite struct `Elastic.Elasticsearch.Key Tests` {}

extension `Elastic.Elasticsearch.Key Tests` {
    @Test
    func `a key made from a text describes itself as that text`() {
        let text: Swift.String = "key"
        let key = Elastic.Elasticsearch.Key(text)

        #expect(key.description == text)
        #expect(key == Elastic.Elasticsearch.Key(rawValue: text))
    }
}
