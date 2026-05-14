//
//  OTPView.swift
//  Serein
//
//  Created by Gargee Moharir on 14/05/26.

import SwiftUI

struct OTPVerificationView: View {
    
    // MARK: - Properties
    
    let email: String
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var otpFields: [String] = Array(repeating: "", count: 6)
    @State private var isLoading: Bool = false
    @State private var showError: Bool = false
    @State private var errorMessage: String = ""
    @State private var resendCooldown: Int = 30
    @State private var canResend: Bool = false
    
    @FocusState private var focusedIndex: Int?
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            
            backgroundView
            
            VStack(spacing: AppSpacing.sectionSpacing) {
                
                Spacer()
                
                headerSection
                
                otpSection
                
                verifyButton
                
                resendSection
                
                Spacer()
            }
            .padding(.horizontal, AppSpacing.screenPadding)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(Color.textPrimary)
                }
            }
        }
        .onAppear {
            focusedIndex = 0
            startResendTimer()
        }
    }
    
    // MARK: - Background
    
    private var backgroundView: some View {
        ZStack {
            Color.appBackground
                .ignoresSafeArea()
            
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.primaryPeach.opacity(0.12),
                            Color.clear
                        ],
                        center: .center,
                        startRadius: 0,
                        endRadius: 220
                    )
                )
                .frame(width: 420, height: 420)
                .offset(x: -120, y: -240)
            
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
                .frame(width: 320, height: 320)
                .offset(x: 140, y: 120)
        }
    }
    
    // MARK: - Header
    
    private var headerSection: some View {
        VStack(spacing: AppSpacing.medium) {
            
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.primaryPeach.opacity(0.2),
                                Color.softRose.opacity(0.15)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 88, height: 88)
                
                Image(systemName: "message.badge.fill")
                    .font(.system(size: 34, weight: .light))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [Color.primaryPeach, Color.softRose],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
            }
            
            VStack(spacing: AppSpacing.small) {
                
                Text("Verify Your Email")
                    .font(AppTypography.largeTitle)
                    .foregroundStyle(Color.textPrimary)
                
                Text("We sent a 6-digit verification code to")
                    .font(AppTypography.body)
                    .foregroundStyle(Color.textSecondary)
                
                Text(email)
                    .font(AppTypography.subheadline)
                    .foregroundStyle(Color.primaryPeach)
                    .fontWeight(.medium)
            }
            .multilineTextAlignment(.center)
        }
    }
    
    // MARK: - OTP Section
    
    private var otpSection: some View {
        VStack(spacing: AppSpacing.medium) {
            
            HStack(spacing: 12) {
                ForEach(0..<6, id: \.self) { index in
                    otpField(at: index)
                }
            }
            
            if showError {
                HStack(spacing: 6) {
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.system(size: 12))
                    
                    Text(errorMessage)
                        .font(AppTypography.caption)
                }
                .foregroundStyle(Color.danger)
                .transition(.opacity)
            }
        }
    }
    
    // MARK: - OTP Field
    
    private func otpField(at index: Int) -> some View {
        TextField("", text: $otpFields[index])
            .keyboardType(.numberPad)
            .multilineTextAlignment(.center)
            .font(.system(size: 24, weight: .medium))
            .foregroundStyle(Color.textPrimary)
            .frame(width: 52, height: 64)
            .background(
                RoundedRectangle(cornerRadius: 18)
                    .fill(Color.cardBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 18)
                    .stroke(
                        focusedIndex == index
                        ? Color.primaryPeach.opacity(0.5)
                        : Color.border,
                        lineWidth: 1
                    )
            )
            .focused($focusedIndex, equals: index)
            .onChange(of: otpFields[index]) { _, newValue in
                handleOTPChange(newValue, at: index)
            }
    }
    
    // MARK: - Verify Button
    
    private var verifyButton: some View {
        Button {
            verifyOTP()
        } label: {
            HStack(spacing: AppSpacing.small) {
                
                if isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text("Verify")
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
            .clipShape(
                RoundedRectangle(
                    cornerRadius: AppSpacing.cardCornerRadius
                )
            )
            .shadow(
                color: Color.softRose.opacity(0.25),
                radius: 10,
                x: 0,
                y: 5
            )
        }
        .disabled(otpCode.count < 6 || isLoading)
        .opacity(otpCode.count < 6 ? 0.7 : 1)
        .animation(.easeInOut(duration: 0.2), value: otpCode.count)
    }
    
    // MARK: - Resend Section
    
    private var resendSection: some View {
        VStack(spacing: AppSpacing.small) {
            
            if canResend {
                Button {
                    resendOTP()
                } label: {
                    Text("Resend Code")
                        .font(AppTypography.subheadline)
                        .foregroundStyle(Color.primaryPeach)
                        .fontWeight(.medium)
                }
            } else {
                Text("Resend code in \(resendCooldown)s")
                    .font(AppTypography.caption)
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }
    
    // MARK: - Helpers
    
    private var otpCode: String {
        otpFields.joined()
    }
    
    private func handleOTPChange(_ value: String, at index: Int) {
        
        if value.count > 1 {
            otpFields[index] = String(value.prefix(1))
        }
        
        if !value.isEmpty {
            if index < 5 {
                focusedIndex = index + 1
            } else {
                focusedIndex = nil
            }
        } else {
            if index > 0 {
                focusedIndex = index - 1
            }
        }
    }
    
    private func verifyOTP() {
        
        guard otpCode.count == 6 else {
            
            withAnimation {
                showError = true
                errorMessage = "Please enter the complete verification code"
            }
            
            return
        }
        
        showError = false
        isLoading = true
        
        // TODO:
        // Connect backend OTP verification API here later.
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
        }
    }
    
    private func resendOTP() {
        
        canResend = false
        resendCooldown = 30
        
        // TODO:
        // Connect resend OTP backend API here later.
        
        startResendTimer()
    }
    
    private func startResendTimer() {
        
        Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
            
            if resendCooldown > 0 {
                resendCooldown -= 1
            } else {
                canResend = true
                timer.invalidate()
            }
        }
    }
}

#Preview {
    NavigationStack {
        OTPVerificationView(email: "gargee@gmail.com")
    }
}
