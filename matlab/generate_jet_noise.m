function generate_jet_noise(output_h5, n_samples, sample_rate, n_channels, random_seed)
%GENERATE_JET_NOISE Create synthetic multichannel jet-noise and store in HDF5.
%   generate_jet_noise(output_h5, n_samples, sample_rate, n_channels, random_seed)

    arguments
        output_h5 (1, :) char
        n_samples (1, 1) {mustBeInteger, mustBePositive}
        sample_rate (1, 1) {mustBePositive}
        n_channels (1, 1) {mustBeInteger, mustBePositive}
        random_seed (1, 1) {mustBeInteger, mustBeNonnegative}
    end

    rng(double(random_seed), 'twister');

    % Pseudo-random baseline signal (Gaussian) for all channels
    time_data = randn(n_samples, n_channels, 'single');

    if isfile(output_h5)
        delete(output_h5);
    end

    chunk_rows = min(n_samples, 4096);
    h5create(output_h5, '/time_data', [n_samples, n_channels], ...
        'Datatype', 'single', ...
        'ChunkSize', [chunk_rows, n_channels]);
    h5write(output_h5, '/time_data', time_data);

    % Acoular-required metadata
    h5writeatt(output_h5, '/time_data', 'sample_rate', double(sample_rate));
end
