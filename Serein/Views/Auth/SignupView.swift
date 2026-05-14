//
//  SignupView.swift
//  Serein
//
//  Created by Gargee Moharir on 14/05/26.
//

import SwiftUI

struct SignupView: View {
    
    // MARK: - State
    
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var authManager: AuthManeger
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var isConfirmPasswordVisible: Bool = false
    @State private var isLoading: Bool = false
    @State private var appearAnimation: Bool = false
    
    // Validation states
    @State private var showEmailError: Bool = false
    @State private var showPasswordLengthError: Bool = false
    @State private var showPasswordMismatchError: Bool = false
    @State private var showEmptyFieldError: Bool = false
    
    @FocusState private var focusedField: SignupField?
    
    enum SignupField: Hashable {
        case email, password, confirmPassword
    }
    
    // MARK: - Computed Properties
    
    private var passwordsMatch: Bool {
        !password.isEmpty && !confirmPassword.isEmpty && password == confirmPassword
    }
    
    private var passwordMeetsLength: Bool {
        password.count >= 8
    }
    
    private var isFormValid: Bool {
        isValidEmail(email) && passwordMeetsLength && passwordsMatch
    }
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            
            // Background
            backgroundGradient
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    
                    Spacer()
                        .frame(height: 20)
                    
                    // MARK: - Header
                    headerSection
                        .opacity(appearAnimation ? 1 : 0)
                        .offset(y: appearAnimation ? 0 : 20)
                    
                    Spacer()
                        .frame(height: AppSpacing.extraLarge)
                    
                    // MARK: - Form Card
                    formCard
                        .opacity(appearAnimation ? 1 : 0)
                        .offset(y: appearAnimation ? 0 : 30)
                    
                    Spacer()
                        .frame(height: AppSpacing.large)
                    
                    // MARK: - Password Strength Indicators
                    passwordRequirements
                        .opacity(appearAnimation ? 1 : 0)
                        .offset(y: appearAnimation ? 0 : 15)
                    
                    Spacer()
                        .frame(height: AppSpacing.large)
                    
                    // MARK: - Create Account Button
                    createAccountButton
                        .opacity(appearAnimation ? 1 : 0)
                        .offset(y: appearAnimation ? 0 : 20)
                    
                    Spacer()
                        .frame(height: AppSpacing.extraLarge)
                    
                    // MARK: - Login CTA
                    loginCTA
                        .opacity(appearAnimation ? 1 : 0)
                    
                    Spacer()
                        .frame(height: AppSpacing.extraLarge)
                }
                .padding(.horizontal, AppSpacing.screenPadding)
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 14, weight: .semibold))
                        Text("Back")
                            .font(AppTypography.subheadline)
                    }
                    .foregroundStyle(Color.textSecondary)
                }
            }
        }
        .onTapGesture {
            focusedField = nil
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8).delay(0.1)) {
                appearAnimation = true
            }
        }
    }
    
    // MARK: - Background
    
    private var backgroundGradient: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()
            
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.softRose.opacity(0.12),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 0,
                        endRadius: 200
                    )
                )
                .frame(width: 380, height: 380)
                .offset(x: 120, y: -180)
            
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.primaryPeach.opacity(0.1),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 0,
                        endRadius: 160
                    )
                )
                .frame(width: 320, height: 320)
                .offset(x: -130, y: 200)
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        VStack(spacing: AppSpacing.medium) {
            
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.softRose.opacity(0.2),
                                Color.primaryPeach.opacity(0.15)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 80, height: 80)
                
                Image(systemName: "person.badge.plus")
                    .font(.system(size: 34, weight: .light))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.softRose, Color.primaryPeach],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(spacing: AppSpacing.small) {
                Text("Create Account")
                    .font(AppTypography.largeTitle)
                    .foregroundStyle(Color.textPrimary)
                
                Text("Begin your path to serenity")
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }
    
    // MARK: - Form Card
    
    private var formCard: some View {
        VStack(spacing: AppSpacing.large) {
            
            // Email Field
            authTextField(
                label: "Email",
                icon: "envelope",
                placeholder: "you@example.com",
                text: $email,
                field: .email,
                isSecure: false,
                isVisible: .constant(true),
                showToggle: false,
                errorMessage: showEmailError ? "Please enter a valid email address" : nil
            )
            
            // Password Field
            authTextField(
                label: "Password",
                icon: "lock",
                placeholder: "Minimum 8 characters",
                text: $password,
                field: .password,
                isSecure: true,
                isVisible: $isPasswordVisible,
                showToggle: true,
                errorMessage: showPasswordLengthError ? "Password must be at least 8 characters" : nil
            )
            
            // Confirm Password Field
            VStack(alignment: .leading, spacing: AppSpacing.small) {
                authTextField(
                    label: "Confirm Password",
                    icon: "lock.rotation",
                    placeholder: "Re-enter your password",
                    text: $confirmPassword,
                    field: .confirmPassword,
                    isSecure: true,
                    isVisible: $isConfirmPasswordVisible,
                    showToggle: true,
                    errorMessage: showPasswordMismatchError ? "Passwords do not match" : nil
                )
                
                // Live match indicator
                if !confirmPassword.isEmpty {
                    HStack(spacing: 4) {
                        Image(systemName: passwordsMatch ? "checkmark.circle.fill" : "xmark.circle.fill")
                            .font(.system(size: 11))
                        Text(passwordsMatch ? "Passwords match" : "Passwords do not match")
                            .font(AppTypography.caption)
                    }
                    .foregroundStyle(passwordsMatch ? Color.success : Color.danger)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                    .animation(.easeInOut(duration: 0.2), value: passwordsMatch)
                }
            }
        }
        .padding(AppSpacing.large)
        .background(
            RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius)
                .fill(.ultraThinMaterial)
                .shadow(color: Color.shadow, radius: 20, x: 0, y: 8)
        )
    }
    
    // MARK: - Reusable Auth Text Field
    
    @ViewBuilder
    private func authTextField(
        label: String,
        icon: String,
        placeholder: String,
        text: Binding<String>,
        field: SignupField,
        isSecure: Bool,
        isVisible: Binding<Bool>,
        showToggle: Bool,
        errorMessage: String?
    ) -> some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(label)
                .font(AppTypography.caption)
                .foregroundStyle(Color.textSecondary)
                .textCase(.uppercase)
                .tracking(1)
            
            HStack(spacing: AppSpacing.medium) {
                Image(systemName: icon)
                    .font(.system(size: 16))
                    .foregroundStyle(
                        focusedField == field
                            ? Color.primaryPeach
                            : Color.textSecondary.opacity(0.6)
                    )
                
                Group {
                    if isSecure && !isVisible.wrappedValue {
                        SecureField(placeholder, text: text)
                    } else {
                        TextField(placeholder, text: text)
                    }
                }
                .font(AppTypography.body)
                .foregroundStyle(Color.textPrimary)
                .autocapitalization(.none)
                .autocorrectionDisabled()
                .focused($focusedField, equals: field)
                .submitLabel(field == .confirmPassword ? .done : .next)
                .onSubmit {
                    switch field {
                    case .email:
                        focusedField = .password
                    case .password:
                        focusedField = .confirmPassword
                    case .confirmPassword:
                        focusedField = nil
                        validateAndCreateAccount()
                    }
                }
                
                if showToggle {
                    Button {
                        isVisible.wrappedValue.toggle()
                    } label: {
                        Image(systemName: isVisible.wrappedValue ? "eye.slash" : "eye")
                            .font(.system(size: 15))
                            .foregroundStyle(Color.textSecondary.opacity(0.6))
                    }
                }
            }
            .padding(.horizontal, AppSpacing.medium)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.cardBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(
                        errorMessage != nil
                            ? Color.danger.opacity(0.6)
                            : (focusedField == field
                                ? Color.primaryPeach.opacity(0.5)
                                : Color.border),
                        lineWidth: 1
                    )
            )
            .animation(.easeInOut(duration: 0.2), value: focusedField)
            .animation(.easeInOut(duration: 0.2), value: errorMessage != nil)
            
            if let errorMessage = errorMessage {
                HStack(spacing: 4) {
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.system(size: 11))
                    Text(errorMessage)
                        .font(AppTypography.caption)
                }
                .foregroundStyle(Color.danger)
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
    }
    
    // MARK: - Password Requirements
    
    private var passwordRequirements: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text("Password Requirements")
                .font(AppTypography.caption)
                .foregroundStyle(Color.textSecondary)
                .textCase(.uppercase)
                .tracking(1)
            
            HStack(spacing: AppSpacing.medium) {
                requirementPill(
                    label: "8+ characters",
                    isMet: passwordMeetsLength
                )
                
                requirementPill(
                    label: "Passwords match",
                    isMet: passwordsMatch
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, AppSpacing.extraSmall)
    }
    
    private func requirementPill(label: String, isMet: Bool) -> some View {
        HStack(spacing: 6) {
            Image(systemName: isMet ? "checkmark.circle.fill" : "circle")
                .font(.system(size: 13))
                .foregroundStyle(isMet ? Color.success : Color.textSecondary.opacity(0.4))
            
            Text(label)
                .font(AppTypography.caption)
                .foregroundStyle(isMet ? Color.success : Color.textSecondary.opacity(0.6))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            Capsule()
                .fill(
                    isMet
                        ? Color.success.opacity(0.08)
                        : Color.border.opacity(0.4)
                )
        )
        .animation(.easeInOut(duration: 0.3), value: isMet)
    }
    
    // MARK: - Create Account Button
    
    private var createAccountButton: some View {
        Button {
            validateAndCreateAccount()
        } label: {
            HStack(spacing: AppSpacing.small) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(0.9)
                } else {
                    Text("Create Account")
                        .font(AppTypography.heading)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                LinearGradient(
                    colors: isFormValid
                        ? [Color.primaryPeach, Color.softRose]
                        : [Color.primaryPeach.opacity(0.4), Color.softRose.opacity(0.4)],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
            .shadow(
                color: isFormValid
                    ? Color.softRose.opacity(0.3)
                    : Color.clear,
                radius: 12,
                x: 0,
                y: 6
            )
        }
        .disabled(isLoading)
        .scaleEffect(isLoading ? 0.98 : 1.0)
        .animation(.spring(response: 0.3), value: isLoading)
        .animation(.easeInOut(duration: 0.3), value: isFormValid)
    }
    
    // MARK: - Login CTA
    
    private var loginCTA: some View {
        Button {
            dismiss()
        } label: {
            HStack(spacing: 4) {
                Text("Already have an account?")
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.textSecondary)
                
                Text("Sign In")
                    .font(AppTypography.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.primaryPeach)
            }
        }
    }
    
    // MARK: - Validation (Visual Only)
    
    private func validateAndCreateAccount() {
        withAnimation(.easeInOut(duration: 0.25)) {
            showEmailError = !isValidEmail(email)
            showPasswordLengthError = !passwordMeetsLength
            showPasswordMismatchError = !password.isEmpty && !confirmPassword.isEmpty && !passwordsMatch
            showEmptyFieldError = email.isEmpty || password.isEmpty || confirmPassword.isEmpty
        }
        
        // If valid, show loading state placeholder (UI only)
        Task {

            do {

                try await authManager.signup(

                    email: email,
                    password: password

                )

                await MainActor.run {

                    isLoading = false

                    dismiss()

                }

            } catch {

                print(error)

                await MainActor.run {

                    isLoading = false

                }

            }

        }
    }
    
    private func isValidEmail(_ email: String) -> Bool {
        let trimmed = email.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return false }
        let pattern = #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return trimmed.range(of: pattern, options: .regularExpression) != nil
    }
}

#Preview {
    NavigationStack {
        SignupView()
    }
}
