//
//  ChangePasswordViewModel.swift
//  EpiBrother
//

import Foundation
import Combine

@MainActor
public class ChangePasswordViewModel: ObservableObject {
    public static let minimumLength = 12

    @Published public var currentPassword = ""
    @Published public var newPassword = ""
    @Published public var confirmPassword = ""
    @Published public var isLoading = false
    @Published public var errorMessage: String?

    private let authService: AuthService

    public init(authService: AuthService = AuthService.shared) {
        self.authService = authService
    }

    /// Message de validation locale, ou nil si le formulaire est valide.
    public var validationError: String? {
        if currentPassword.isEmpty {
            return "Veuillez saisir votre mot de passe actuel."
        }
        if newPassword.count < Self.minimumLength {
            return "Le nouveau mot de passe doit contenir au moins \(Self.minimumLength) caractères."
        }
        if newPassword == currentPassword {
            return "Le nouveau mot de passe doit être différent de l'actuel."
        }
        if newPassword != confirmPassword {
            return "Les deux mots de passe ne correspondent pas."
        }
        return nil
    }

    public func submit() async {
        if let validationError {
            errorMessage = validationError
            return
        }

        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            _ = try await authService.changePassword(
                currentPassword: currentPassword,
                newPassword: newPassword
            )
            currentPassword = ""
            newPassword = ""
            confirmPassword = ""
        } catch let apiError as APIError {
            errorMessage = apiError.localizedDescription
        } catch {
            errorMessage = "Impossible de changer le mot de passe. Réessayez."
        }
    }

    public func logout() {
        authService.logout()
    }
}
