import Foundation
import CryptoKit

public struct KeyBundle: Codable, Equatable {
    public let userId: String
    public let identitySigningKey: Data
    public let identityAgreementKey: Data
    public let signedPreKey: Data
    public let signedPreKeySignature: Data
    public let oneTimePreKeys: [String: Data]
}

public struct InitialMessageHeader: Codable, Equatable {
    public let senderId: String
    public let senderIdentityAgreementKey: Data
    public let ephemeralKey: Data
    public let usedOneTimePreKeyId: String?
}

public enum KeyExchangeError: Error {
    case invalidSignature
    case invalidKeyData
    case oneTimePreKeyNotFound
}

public struct LocalKeyMaterial {
    public let userId: String
    let identitySigning: Curve25519.Signing.PrivateKey
    let identityAgreement: Curve25519.KeyAgreement.PrivateKey
    let signedPreKey: Curve25519.KeyAgreement.PrivateKey
    var oneTimePreKeys: [String: Curve25519.KeyAgreement.PrivateKey]

    public static func generate(userId: String, oneTimePreKeyCount: Int = 20) -> LocalKeyMaterial {
        var otks: [String: Curve25519.KeyAgreement.PrivateKey] = [:]
        for _ in 0..<oneTimePreKeyCount {
            otks[UUID().uuidString] = Curve25519.KeyAgreement.PrivateKey()
        }
        return LocalKeyMaterial(
            userId: userId,
            identitySigning: Curve25519.Signing.PrivateKey(),
            identityAgreement: Curve25519.KeyAgreement.PrivateKey(),
            signedPreKey: Curve25519.KeyAgreement.PrivateKey(),
            oneTimePreKeys: otks
        )
    }

    public func publicBundle() throws -> KeyBundle {
        let spkPublic = signedPreKey.publicKey.rawRepresentation
        let signature = try identitySigning.signature(for: spkPublic)
        return KeyBundle(
            userId: userId,
            identitySigningKey: identitySigning.publicKey.rawRepresentation,
            identityAgreementKey: identityAgreement.publicKey.rawRepresentation,
            signedPreKey: spkPublic,
            signedPreKeySignature: signature,
            oneTimePreKeys: oneTimePreKeys.mapValues { $0.publicKey.rawRepresentation }
        )
    }
}

public enum KeyExchange {

    private static let info = Data("EpiBrother-X3DH-v1".utf8)

    public static func initiate(
        senderId: String,
        senderIdentityAgreement: Curve25519.KeyAgreement.PrivateKey,
        recipientBundle: KeyBundle
    ) throws -> (key: SymmetricKey, header: InitialMessageHeader) {
        let signingKey = try wrap { try Curve25519.Signing.PublicKey(rawRepresentation: recipientBundle.identitySigningKey) }
        guard signingKey.isValidSignature(recipientBundle.signedPreKeySignature, for: recipientBundle.signedPreKey) else {
            throw KeyExchangeError.invalidSignature
        }

        let recipientIK = try wrap { try Curve25519.KeyAgreement.PublicKey(rawRepresentation: recipientBundle.identityAgreementKey) }
        let recipientSPK = try wrap { try Curve25519.KeyAgreement.PublicKey(rawRepresentation: recipientBundle.signedPreKey) }

        var otkId: String?
        var recipientOTK: Curve25519.KeyAgreement.PublicKey?
        if let (id, raw) = recipientBundle.oneTimePreKeys.first {
            otkId = id
            recipientOTK = try wrap { try Curve25519.KeyAgreement.PublicKey(rawRepresentation: raw) }
        }

        let ephemeral = Curve25519.KeyAgreement.PrivateKey()

        var material = Data()
        material.append(try dh(senderIdentityAgreement, recipientSPK))
        material.append(try dh(ephemeral, recipientIK))
        material.append(try dh(ephemeral, recipientSPK))
        if let otk = recipientOTK {
            material.append(try dh(ephemeral, otk))
        }

        let header = InitialMessageHeader(
            senderId: senderId,
            senderIdentityAgreementKey: senderIdentityAgreement.publicKey.rawRepresentation,
            ephemeralKey: ephemeral.publicKey.rawRepresentation,
            usedOneTimePreKeyId: otkId
        )
        return (derive(material), header)
    }

    public static func respond(
        material: inout LocalKeyMaterial,
        header: InitialMessageHeader
    ) throws -> SymmetricKey {
        let senderIK = try wrap { try Curve25519.KeyAgreement.PublicKey(rawRepresentation: header.senderIdentityAgreementKey) }
        let senderEK = try wrap { try Curve25519.KeyAgreement.PublicKey(rawRepresentation: header.ephemeralKey) }

        var data = Data()
        data.append(try dh(material.signedPreKey, senderIK))
        data.append(try dh(material.identityAgreement, senderEK))
        data.append(try dh(material.signedPreKey, senderEK))

        if let id = header.usedOneTimePreKeyId {
            guard let otk = material.oneTimePreKeys.removeValue(forKey: id) else {
                throw KeyExchangeError.oneTimePreKeyNotFound
            }
            data.append(try dh(otk, senderEK))
        }
        return derive(data)
    }

    public static func fingerprint(of bundle: KeyBundle) -> String {
        let digest = SHA256.hash(data: bundle.identitySigningKey + bundle.identityAgreementKey)
        return digest.prefix(16).map { String(format: "%02X", $0) }.joined(separator: " ")
    }

    private static func dh(
        _ priv: Curve25519.KeyAgreement.PrivateKey,
        _ pub: Curve25519.KeyAgreement.PublicKey
    ) throws -> Data {
        let secret = try priv.sharedSecretFromKeyAgreement(with: pub)
        return secret.withUnsafeBytes { Data($0) }
    }

    private static func derive(_ material: Data) -> SymmetricKey {
        let input = SymmetricKey(data: Data(repeating: 0xFF, count: 32) + material)
        return HKDF<SHA256>.deriveKey(
            inputKeyMaterial: input,
            salt: Data(repeating: 0, count: 32),
            info: info,
            outputByteCount: 32
        )
    }

    private static func wrap<T>(_ body: () throws -> T) throws -> T {
        do { return try body() } catch { throw KeyExchangeError.invalidKeyData }
    }
}
