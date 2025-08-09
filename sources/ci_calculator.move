module SendMessage::CompoundInterest {
    use aptos_framework::signer;
    
    /// Struct representing a compound interest investment
    struct Investment has store, key {
        principal: u64,        // Initial investment amount
        rate: u64,            // Annual interest rate (in basis points, e.g., 500 = 5%)
        time_periods: u64,    // Number of compounding periods
        compound_frequency: u64, // Compounding frequency per year (e.g., 12 for monthly)
        final_amount: u64,    // Calculated compound amount
    }
    
    /// Error codes
    const E_INVALID_RATE: u64 = 1;
    const E_INVALID_TIME: u64 = 2;
    const E_INVALID_FREQUENCY: u64 = 3;
    const E_INVESTMENT_NOT_FOUND: u64 = 4;
    
    /// Function to create a new investment with compound interest calculation
    public fun create_investment(
        investor: &signer, 
        principal: u64, 
        rate: u64, 
        time_periods: u64, 
        compound_frequency: u64
    ) {
        // Validate input parameters
        assert!(rate > 0 && rate <= 10000, E_INVALID_RATE); // Max 100% rate
        assert!(time_periods > 0, E_INVALID_TIME);
        assert!(compound_frequency > 0, E_INVALID_FREQUENCY);
        
        // Calculate compound interest: A = P(1 + r/n)^(nt)
        // Using integer arithmetic with precision scaling
        let rate_per_period = rate * 10000 / compound_frequency; // Scale for precision
        let total_periods = time_periods * compound_frequency;
        
        // Simplified compound calculation for integer arithmetic
        let multiplier = 10000 + rate_per_period; // (1 + r/n) scaled by 10000
        let  final_amount = principal;
        
        // Apply compound formula iteratively
        let i = 0;
        while (i < total_periods) {
            final_amount = (final_amount * multiplier) / 10000;
            i = i + 1;
        };
        
        let investment = Investment {
            principal,
            rate,
            time_periods,
            compound_frequency,
            final_amount,
        };
        
        move_to(investor, investment);
    }
    
    /// Function to get investment details and calculated compound amount
    public fun get_investment_details(investor_address: address): (u64, u64, u64, u64, u64) acquires Investment {
        assert!(exists<Investment>(investor_address), E_INVESTMENT_NOT_FOUND);
        let investment = borrow_global<Investment>(investor_address);
        (
            investment.principal,
            investment.rate,
            investment.time_periods,
            investment.compound_frequency,
            investment.final_amount
        )
    }
}