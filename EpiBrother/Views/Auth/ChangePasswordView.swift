//
//  ChangePasswordView.swift
//  EpiBrother
//
//  Écran affiché à la première connexion : l'utilisateur doit remplacer
//  le mot de passe initial défini par l'administrateur.
//

import SwiftUI

public struct ChangePasswordView: View {
    @StateObject private var viewModel = ChangePasswordViewModel()

    public init() {}

    public var body: some View {
        NavigationView {
            ZStack {
                Color(.systemGroupedBackground)
                    .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {
                        VStack(spacing: 12) {
                            Image(systemName: "key.fill")
                                .font(.system(size: 40))
                                .foregroundColor(.blue)

                            Text("Changement de mot de passe")
                                .font(.title2.bold())

                            Text("Pour sécuriser votre compte, choisissez un nouveau mot de passe avant votre première utilisation.")
                                .font(.footnote)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 24)
                        }
                        .padding(.top, 30)

                        if let error = viewModel.errorMessage {
                            HStack(spacing: 8) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.red)
                                Text(error)
                                    .font(.footnote)
                                    .foregroundColor(.red)
                                Spacer()
                            }
                            .padding()
                            .background(Color.red.opacity(0.1))
                            .cornerRadius(10)
                            .padding(.horizontal)
                        }

                        VStack(spacing: 16) {
                            SecureFieldView("Mot de passe actuel", text: $viewModel.currentPassword)
                            SecureFieldView("Nouveau mot de passe", text: $viewModel.newPassword)
                            SecureFieldView("Confirmer le nouveau mot de passe", text: $viewModel.confirmPassword)

                            Text("Au moins \(ChangePasswordViewModel.minimumLength) caractères, différent du mot de passe actuel.")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .frame(maxWidth: .infinity, alignment: .leading)

                            Button(action: {
                                Task { await viewModel.submit() }
                            }) {
                                HStack {
                                    if viewModel.isLoading {
                                        ProgressView()
                                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                            .padding(.trailing, 8)
                                    }
                                    Text("Valider")
                                        .fontWeight(.semibold)
                                }
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                            }
                            .disabled(viewModel.isLoading)

                            Button(role: .destructive, action: viewModel.logout) {
                                Label("Se déconnecter", systemImage: "rectangle.portrait.and.arrow.right")
                            }
                            .padding(.top, 4)
                        }
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(16)
                        .padding(.horizontal)
                        .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 5)
                    }
                    .padding(.bottom, 30)
                }
            }
            .navigationBarHidden(true)
        }
    }
}
