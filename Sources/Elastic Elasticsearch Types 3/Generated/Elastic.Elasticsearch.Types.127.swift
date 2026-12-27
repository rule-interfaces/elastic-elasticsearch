public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SslCertificatesCertificateInformation: Hashable, Sendable, JSON.Coded {
        public var alias: Elastic.Elasticsearch.SslCertificatesCertificateInformation.Alias
        public var expiry: Elastic.Elasticsearch.DateTime
        public var format: String
        public var hasPrivateKey: Bool
        public var path: String
        public var serialNumber: String
        public var subjectDn: String
        public var issuer: String?

        public init(
            alias: Elastic.Elasticsearch.SslCertificatesCertificateInformation.Alias,
            expiry: Elastic.Elasticsearch.DateTime,
            format: String,
            hasPrivateKey: Bool,
            path: String,
            serialNumber: String,
            subjectDn: String,
            issuer: String? = nil
        ) {
            self.alias = alias
            self.expiry = expiry
            self.format = format
            self.hasPrivateKey = hasPrivateKey
            self.path = path
            self.serialNumber = serialNumber
            self.subjectDn = subjectDn
            self.issuer = issuer
        }
    }
}

extension Elastic.Elasticsearch.SslCertificatesCertificateInformation.Alias {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SslCertificatesCertificateInformation {
    public enum Alias: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case text2(String)
        case other(JSON)
    }
}
