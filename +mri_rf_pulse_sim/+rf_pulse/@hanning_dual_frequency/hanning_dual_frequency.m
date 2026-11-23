classdef hanning_dual_frequency < mri_rf_pulse_sim.rf_pulse.hanning
% Soustelle L, Troalen T, Hertanu A, Ranjeva JP, Guye M, Varma G, Alsop DC,
% Duhamel G, Girard OM. Quantitative magnetization transfer MRI unbiased by
% on-resonance saturation and dipolar order contributions. Magn Reson Med.
% 2023 Sep;90(3):875-893. doi: 10.1002/mrm.29678. Epub 2023 May 8. PMID:
% 37154400.
    
    properties (GetAccess = public, SetAccess = public)
        frequency_offcet mri_rf_pulse_sim.ui_prop.scalar                   % [Hz] frequency offcet
    end % props
    
    methods (Access = public)

        % constructor
        function self = hanning_dual_frequency()
            self.frequency_offcet = mri_rf_pulse_sim.ui_prop.scalar(parent=self, name='frequency_offcet' , value=1000, unit='Hz');
            self.n_points.set(256);
            self.generate_hanning_dual_frequency();
        end % fcn

        function generate_hanning_dual_frequency(self)
            self.generate_hanning();
            self.B1 = self.B1 .* sin(2*pi*self.frequency_offcet*self.time) * 2;
        end % fcn

        function generate(self) % #abstract
            self.generate_hanning_dual_frequency();
        end % fcn
        
        function txt = summary(self) % #abstract
            txt = sprintf('[%s]  flip_angle=%s  frequency_offcet=%s',...
                mfilename, self.flip_angle.repr, self.frequency_offcet.repr);
        end % fcn
        
        function init_specific_gui(self, container) % #abstract
            mri_rf_pulse_sim.ui_prop.scalar.add_uicontrol_multi_scalar(...
                container,...
                [self.flip_angle self.frequency_offcet],...
                [0 0 1 1]...
                );
        end % fcn

    end % meths

end % class
