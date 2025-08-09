# Compound Interest Calculator

## Project Description

The Compound Interest Calculator is a smart contract built on the Aptos blockchain that implements precise compound interest calculations. This decentralized application allows users to create investment scenarios and automatically calculate the final amount based on principal, interest rate, time periods, and compounding frequency. The contract uses integer arithmetic with precision scaling to ensure accurate calculations while maintaining blockchain efficiency.

## Project Vision

Our vision is to democratize financial planning and investment calculations by providing a transparent, immutable, and accessible compound interest calculator on the blockchain. We aim to:

- **Transparency**: All calculations are performed on-chain, ensuring complete transparency in the compound interest computation process
- **Accessibility**: Provide easy access to financial calculations for users regardless of their technical background
- **Decentralization**: Remove dependency on centralized financial calculators and create a trustless system
- **Educational Tool**: Serve as a learning platform for understanding compound interest and its long-term wealth-building potential
- **Financial Inclusion**: Enable anyone with blockchain access to perform sophisticated financial calculations

## Key Features

### 🔢 **Precise Compound Interest Calculation**
- Implements the standard compound interest formula: A = P(1 + r/n)^(nt)
- Uses integer arithmetic with precision scaling to avoid floating-point errors
- Supports various compounding frequencies (daily, monthly, quarterly, annually)

### 💼 **Investment Tracking**
- Each user can create and store their investment scenario on-chain
- Persistent storage of principal amount, interest rate, time periods, and results
- Immutable record of investment calculations for future reference

### 🛡️ **Input Validation**
- Comprehensive error handling for invalid parameters
- Rate validation (0-100% maximum)
- Time period and frequency validation to prevent calculation errors

### 📊 **Flexible Parameters**
- **Principal Amount**: Any positive integer value
- **Interest Rate**: Specified in basis points (e.g., 500 = 5%)
- **Time Periods**: Number of years for compound calculation
- **Compound Frequency**: How often interest compounds per year

### 🔍 **Query Functionality**
- Retrieve stored investment details and calculated results
- Access historical calculations for analysis and comparison

## Future Scope

### Phase 1: Enhanced Calculations
- **Multiple Investment Support**: Allow users to create and manage multiple investment scenarios
- **Advanced Compounding**: Support for continuous compounding calculations
- **Inflation Adjustment**: Incorporate inflation rates for real return calculations

### Phase 2: Portfolio Management
- **Portfolio Aggregation**: Combine multiple investments into portfolios
- **Risk Assessment**: Add risk metrics and volatility calculations
- **Performance Tracking**: Historical performance analysis and projections

### Phase 3: DeFi Integration
- **Yield Farming Calculator**: Calculate returns from DeFi protocols
- **Staking Rewards**: Integrate with Aptos staking mechanisms
- **Token Integration**: Support for various cryptocurrency investments

### Phase 4: Advanced Features
- **Interactive UI**: Web interface for easy interaction with the smart contract
- **Notification System**: Alert users about investment milestones
- **Comparative Analysis**: Compare different investment strategies
- **Export Functionality**: Generate reports and export data

### Phase 5: Community Features
- **Investment Sharing**: Share investment strategies with the community
- **Educational Content**: Built-in tutorials and financial literacy resources
- **Social Features**: Discussion forums and expert advice integration

## Contract Details
0x203a7f541b053c71485ba0330447fc274504eedb83608bda550352b967d36393

<img width="1915" height="989" alt="image" src="https://github.com/user-attachments/assets/96ba9fe7-a9d1-4896-9179-e7d01bd0e20f" />
