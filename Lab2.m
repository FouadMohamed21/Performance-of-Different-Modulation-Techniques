% Parameters
N = 1e6;                       % Number of bits per SNR point
SNR_dB = 0:2:30;               % SNR range: 0 to 30 dB, step = 2 dB
BER = [];  % Initialize BER results 

bits = randi([0 1], 1, N);  % Random bits: 0s and 1s, length N
signal_power = mean(bits .^ 2); % Actual transmitted power 
fprintf('Signal Power = %2d Watt \n', signal_power);
for i = 1:length(SNR_dB)  
    Rx_sequence = awgn(bits, SNR_dB(i), 'measured');
   
    % If Rx_sequence >= 0.5 ? decide '1', else decide '0'
    detected_bits = (Rx_sequence >= 0.5); 
    
    %Count Number of Errors & Calculate BER
    num_errors = sum(xor(bits, detected_bits));  % XOR finds differing bits
    prob_error = num_errors / N;                 % BER = errors / total bits
    BER = [BER, prob_error]; % Save BER for this SNR value
    fprintf('SNR = %2d dB | Errors = %6d | BER = %.2e\n', ...
            SNR_dB(i), num_errors, prob_error);
end
% Plot BER Curve vs SNR 
figure;
semilogy(SNR_dB, BER, 'b-o', 'LineWidth', 2);
grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
title('BER vs SNR over AWGN Channel');
xlim([0 30]);
ylim([1e-6 1]);