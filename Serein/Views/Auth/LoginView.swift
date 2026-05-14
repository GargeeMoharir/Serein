//
//  LoginView.swift
//  Serein
//
//  Created by Gargee Moharir on 14/05/26.
//

import SwiftUI

struct LoginView: View {
    
    // MARK: - State
    
    @AppStorage("isAuthenticated") private var isAuthenticated: Bool = false
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isPasswordVisible: Bool = false
    @State private var isLoading: Bool = false
    @State private var showEmailError: Bool = false
    @State private var showPasswordError: Bool = false
    @State private var appearAnimation: Bool = false
    
    @EnvironmentObject var authManager: AuthManeger
    
    @FocusState private var focusedField: LoginField?
    
    enum LoginField: Hashable {
        case email, password
    }
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            
            // Background
            backgroundGradient
            
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    
                    Spacer()
                        .frame(height: 60)
                    
                    // MARK: - Header
                    headerSection
                        .opacity(appearAnimation ? 1 : 0)
                        .offset(y: appearAnimation ? 0 : 20)
                    
                    Spacer()
                        .frame(height: AppSpacing.sectionSpacing)
                    
                    // MARK: - Form Card
                    formCard
                        .opacity(appearAnimation ? 1 : 0)
                        .offset(y: appearAnimation ? 0 : 30)
                    
                    Spacer()
                        .frame(height: AppSpacing.large)
                    
                    // MARK: - Login Button
                    loginButton
                        .opacity(appearAnimation ? 1 : 0)
                        .offset(y: appearAnimation ? 0 : 20)
                    
                    Spacer()
                        .frame(height: AppSpacing.sectionSpacing)
                    
                    // MARK: - Sign Up CTA
                    signupCTA
                        .opacity(appearAnimation ? 1 : 0)
                    
                    Spacer()
                        .frame(height: AppSpacing.extraLarge)
                }
                .padding(.horizontal, AppSpacing.screenPadding)
            }
        }
        .ignoresSafeArea(.container, edges: .top)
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
            
            // Soft decorative orbs
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.primaryPeach.opacity(0.15),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 0,
                        endRadius: 200
                    )
                )
                .frame(width: 400, height: 400)
                .offset(x: -100, y: -200)
            
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.softRose.opacity(0.1),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 0,
                        endRadius: 180
                    )
                )
                .frame(width: 360, height: 360)
                .offset(x: 140, y: 100)
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        VStack(spacing: AppSpacing.medium) {
            
            // App Icon
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.primaryPeach.opacity(0.25),
                                Color.softRose.opacity(0.15)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 90, height: 90)
                
                Image(systemName: "leaf.fill")
                    .font(.system(size: 38, weight: .light))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.primaryPeach, Color.softRose],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(spacing: AppSpacing.small) {
                Text("Welcome Back")
                    .font(AppTypography.largeTitle)
                    .foregroundStyle(Color.textPrimary)
                
                Text("Sign in to continue your journey")
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }
    
    // MARK: - Form Card
    
    private var formCard: some View {
        VStack(spacing: AppSpacing.large) {
            
            // Email Field
            VStack(alignment: .leading, spacing: AppSpacing.small) {
                Text("Email")
                    .font(AppTypography.caption)
                    .foregroundStyle(Color.textSecondary)
                    .textCase(.uppercase)
                    .tracking(1)
                
                HStack(spacing: AppSpacing.medium) {
                    Image(systemName: "envelope")
                        .font(.system(size: 16))
                        .foregroundStyle(
                            focusedField == .email
                                ? Color.primaryPeach
                                : Color.textSecondary.opacity(0.6)
                        )
                    
                    TextField("you@example.com", text: $email)
                        .font(AppTypography.body)
                        .foregroundStyle(Color.textPrimary)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .autocorrectionDisabled()
                        .focused($focusedField, equals: .email)
                        .submitLabel(.next)
                        .onSubmit {
                            focusedField = .password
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
                            showEmailError
                                ? Color.danger.opacity(0.6)
                                : (focusedField == .email
                                    ? Color.primaryPeach.opacity(0.5)
                                    : Color.border),
                            lineWidth: 1
                        )
                )
                .animation(.easeInOut(duration: 0.2), value: focusedField)
                .animation(.easeInOut(duration: 0.2), value: showEmailError)
                
                // Email validation hint
                if showEmailError {
                    HStack(spacing: 4) {
                        Image(systemName: "exclamationmark.circle.fill")
                            .font(.system(size: 11))
                        Text("Please enter a valid email address")
                            .font(AppTypography.caption)
                    }
                    .foregroundStyle(Color.danger)
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }
            }
            
            // Password Field
            VStack(alignment: .leading, spacing: AppSpacing.small) {
                Text("Password")
                    .font(AppTypography.caption)
                    .foregroundStyle(Color.textSecondary)
                    .textCase(.uppercase)
                    .tracking(1)
                
                HStack(spacing: AppSpacing.medium) {
                    Image(systemName: "lock")
                        .font(.system(size: 16))
                        .foregroundStyle(
                            focusedField == .password
                                ? Color.primaryPeach
                                : Color.textSecondary.opacity(0.6)
                        )
                    
                    Group {
                        if isPasswordVisible {
                            TextField("Enter your password", text: $password)
                        } else {
                            SecureField("Enter your password", text: $password)
                        }
                    }
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textPrimary)
                    .textContentType(.password)
                    .focused($focusedField, equals: .password)
                    .submitLabel(.done)
                    .onSubmit {
                        focusedField = nil
                        validateAndLogin()
                    }
                    
                    Button {
                        isPasswordVisible.toggle()
                    } label: {
                        Image(systemName: isPasswordVisible ? "eye.slash" : "eye")
                            .font(.system(size: 15))
                            .foregroundStyle(Color.textSecondary.opacity(0.6))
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
                            showPasswordError
                                ? Color.danger.opacity(0.6)
                                : (focusedField == .password
                                    ? Color.primaryPeach.opacity(0.5)
                                    : Color.border),
                            lineWidth: 1
                        )
                )
                .animation(.easeInOut(duration: 0.2), value: focusedField)
                .animation(.easeInOut(duration: 0.2), value: showPasswordError)
                
                // Password validation hint
                if showPasswordError {
                    HStack(spacing: 4) {
                        Image(systemName: "exclamationmark.circle.fill")
                            .font(.system(size: 11))
                        Text("Password cannot be empty")
                            .font(AppTypography.caption)
                    }
                    .foregroundStyle(Color.danger)
                    .transition(.opacity.combined(with: .move(edge: .top)))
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
    
    // MARK: - Login Button
    
    private var loginButton: some View {
        Button {
            validateAndLogin()
        } label: {
            HStack(spacing: AppSpacing.small) {
                if isLoading {
                    ProgressView()
                        .tint(.white)
                        .scaleEffect(0.9)
                } else {
                    Text("Sign In")
                        .font(AppTypography.heading)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                LinearGradient(
                    colors: [Color.primaryPeach, Color.softRose],
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius))
            .shadow(
                color: Color.softRose.opacity(0.3),
                radius: 12,
                x: 0,
                y: 6
            )
        }
        .disabled(isLoading)
        .scaleEffect(isLoading ? 0.98 : 1.0)
        .animation(.spring(response: 0.3), value: isLoading)
    }
    
    // MARK: - Sign Up CTA
    
    private var signupCTA: some View {
        NavigationLink {
            SignupView()
        } label: {
            HStack(spacing: 4) {
                Text("Don't have an account?")
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.textSecondary)
                
                Text("Create Account")
                    .font(AppTypography.subheadline)
                    .fontWeight(.semibold)
                    .foregroundStyle(Color.primaryPeach)
            }
        }
    }
    
    // MARK: - Validation (Visual Only)
    
    private func validateAndLogin() {
        withAnimation(.easeInOut(duration: 0.25)) {
            showEmailError = !isValidEmail(email)
            showPasswordError = password.isEmpty
        }
        
        // If valid, show loading state placeholder (UI only)
        if !showEmailError && !showPasswordError {

            isLoading = true

            Task {

                do {

                    try await authManager.login(

                        email: email,
                        password: password

                    )

                    await MainActor.run {

                        isLoading = false

                        isAuthenticated = true

                    }

                } catch {

                    print(error)

                    await MainActor.run {

                        isLoading = false

                    }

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
        LoginView()
    }
}
