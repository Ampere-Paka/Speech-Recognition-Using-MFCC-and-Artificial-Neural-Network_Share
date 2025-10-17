function varargout = Gui_Ver3_2(varargin)
% GUI_VER3_2 MATLAB code for Gui_Ver3_2.fig
%      GUI_VER3_2, by itself, creates a new GUI_VER3_2 or raises the existing
%      singleton*.
%
%      H = GUI_VER3_2 returns the handle to a new GUI_VER3_2 or the handle to
%      the existing singleton*.
%
%      GUI_VER3_2('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in GUI_VER3_2.M with the given input arguments.
%
%      GUI_VER3_2('Property','Value',...) creates a new GUI_VER3_2 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before Gui_Ver3_2_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to Gui_Ver3_2_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help Gui_Ver3_2

% Last Modified by GUIDE v2.5 20-Apr-2018 15:51:00

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @Gui_Ver3_2_OpeningFcn, ...
                   'gui_OutputFcn',  @Gui_Ver3_2_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before Gui_Ver3_2 is made visible.
function Gui_Ver3_2_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to Gui_Ver3_2 (see VARARGIN)

% Choose default command line output for Gui_Ver3_2
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes Gui_Ver3_2 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = Gui_Ver3_2_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in Browse.
function Browse_Callback(hObject, eventdata, handles)
% hObject    handle to Browse (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global file path
[file,path] = uigetfile('*.mp3',...
    'Select One or More Files', ...
    'MultiSelect', 'on');

% --- Executes on button press in Record.
function Record_Callback(hObject, eventdata, handles)
% hObject    handle to Record (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global record
record=1;


% --- Executes on button press in Start.
function Start_Callback(hObject, eventdata, handles)
% hObject    handle to Start (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global file 
global record
system =1;
Fs=44100;
%defalt State*********
  system=1;
mute=0;
 arrange=1;
 suffle=0;
 repeatall=0;
 repeat=0;
 norepeat=1;
 play=1;
 pause0=0;
 stop=0;
 next=0;
 back=0;
 volup=0;
 voldown=0;
 track=0;
 sequence0=1;
 sequence=1;
 one=0; two=0; three=0; four=0; five=0; six=0; seven=0; eigth=0; nine=0; ten=0;
 
 %*********************
 %System Loop***************************
  while system==1
     hmfr = dsp.AudioFileReader(file{sequence});
     hap = dsp.AudioPlayer('SampleRate', hmfr.SampleRate);
     record=0;
     %Audio Stream Loop*****************
     while ~isDone(hmfr)
         %Interrupting Function*******************
         if record ==1
             %************************************
                record=audiorecorder(Fs,16,1);
                msgbox('Start speaking ......','Record')
                recordblocking(record,6);
                close;
                msgbox('End of Recording ......','Record');
                close;
                InputData = (getaudiodata(record));
                %***********************************
                %Ac Couping******************
                AcCoupingData=InputData-((1/length(InputData))*(sum(InputData)));
                %******************

                %Pre Emphasis****************
                %HPF First order Filter Hamming Window
                Pre_Emphasis=filter([1 -0.95],1,AcCoupingData);
                %****************************

                %Amplitude Normalize*********
                Amplitude_Normalize=(Pre_Emphasis)/(max(abs(Pre_Emphasis)));
                %****************************

                %Endpoint Dectection*********
                N=200;
                for k=1:(length(Amplitude_Normalize)/N) %Absolute Energy 1 Frame/N=200
                a1(:,1)=Amplitude_Normalize(1+(N*(k-1)):N*k);
                a2 = abs(a1(:,1));
                a3 = sum(a2);
                E{k}=a3;
                E_New(k,1)=E{k};
                end
                %Automatic Threshold********
                ini=(mean(E_New)+median(E_New))/4;
                Theshold(1)=ini;
                for j=1:60
                    logic=((E_New-Theshold(j))./(abs(E_New-Theshold(j)))+1).*(1/2);
                    logic1=zeros(1,length(Amplitude_Normalize));

                    for i=1:length(Amplitude_Normalize)/(N)
                        logic1(((i*N)-N)+1:N*i)=logic(i,1); %Fram Seperateing
                    end

                    I = find(logic1);
                    cnt=1;
                    for i=I(1):I(length(I))
                        x_new(cnt)=Amplitude_Normalize(i);
                        cnt=cnt+1;
                    end
                    Theshold(j+1)=Theshold(j)+0.05;
                    l(j)=length(x_new);
                end

                %Threshold-----------------------------------------------------------
                dL=abs(diff(l));
                I=find(dL==max(dL));
                I=I+1;
                opt_th=Theshold(I);
                if length(opt_th)>1
                opt_th=opt_th(1);
                end
                opt_th;

                % ------------------------------------------------------------------------
                k=1;
                for k=1:(length(Amplitude_Normalize)/N)
                   logic_n = (((E{k}-opt_th)/(abs((E{k}-opt_th)))+1)*(1/2));
                   logic_n1{k} = logic_n;
                end

                k=1;
                for k=1:(length(Amplitude_Normalize)/N) %amplify 120 frame/200values to 24000/1values
                    logic_n_new(1+(N*(k-1)):N*k,1)=logic_n1{k}; %Fram Seperateing
                end 

                k=1;
                for k=1:(length(Amplitude_Normalize)-100) %Output
                    outp{k}=Amplitude_Normalize(k,1)*logic_n_new(k,1);
                    outp_new(k,1)=outp{k};
                end

                j1 = find(abs(outp_new)>0);
                outp_new1 = outp_new(j1);

                %****************************
                %Deature Extraction----------------------------------------------------------------------
                if ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))>=0.5
                    for k=1:(floor(length(outp_new1)/256))
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                    end
                elseif ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))<0.5
                    for k=1:((floor(length(outp_new1)/256))-1)
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                end
                end
                %Hamming Window------------------------------------------------------------
                alpha=0.46;
                N=256;
                y=0:N-1;
                Wh=((1-alpha)-(alpha*cos((2*pi*y)/(N-1))));
                Wh_New=reshape(Wh,length(Wh),1);
                %**************
                for k=1:length(b2)
                    for i=1:N
                        sig_pass_hw(i,1)=b2{k}(i,1)*Wh_New(i,1);
                    end
                %|FFT|
                spt_sig{k}=abs(fftshift(fft(sig_pass_hw))); %s[k]
                end
                %--------------------------------------------------------------------------
                %Mel Scale Filterbank------------------------------------------------------
                fmin=300;
                fmax=44100;
                m1 = 1125*log10(1+fmin/700)/log10(exp(1));
                m2 = 1125*log10(1+fmax/700)/log10(exp(1));
                m = linspace(m1,m2,14);
                % h1 = 700*(exp(m1/1125)-1);
                % h2 = 700*(exp(m2/1125)-1);
                % h = linspace(h1,h2,14);
                h3 = 700*(exp(m/1125)-1);
                f = floor((128+1)*(h3)/Fs);
                for m=2:13
                for k=1:128
                    if k<f(m-1)
                        H(m,k)=0;
                    elseif f(m-1)<=k && k<=f(m)
                        H(m,k)=(2*(k-f(m-1)))/((f(m+1)-f(m-1))*(f(m)-f(m-1)));
                    elseif f(m)<=k && k<=f(m+1)
                        H(m,k)=(2*(f(m+1)-k))/((f(m+1)-f(m-1))*(f(m+1)-f(m)));
                    elseif k>f(m+1)
                        H(m,k)=0;
                    end
                end
                end
                %Pass Filter bank*****
                for i=1:length(spt_sig)
                    for m=2:13
                        for k=1:N/2
                            A{m-1,i}(1,k)=spt_sig{i}(k+N/2,1)*H(m,k);
                        end
                    end
                end
                %Log*****
                for i=1:length(spt_sig)
                    for m=2:13
                        S_mel(m-1,i)=log10(sum(A{m-1,i}));
                    end
                end
                %Mel Frequency Cepstral Coefficient***********
                %Discrete Cosine Transform
                for i=1:length(spt_sig)
                    for m=2:13
                        C_n(m-1,i)=dct(S_mel(m-1,i));
                    end
                end
                %--------------------------------------------------------------------------
                %Feature Selection---------------------------------------------------------
                for m=2:13
                  for i=1:length(spt_sig)
                        C_nn{m-1}(i,1)=C_n(m-1,i);
                  end
                end  
                %**************
                %interpolation -- decimation
                for m=2:13
                    x=1:length(C_nn{m-1});
                    x1=x';
                    for k=1:20;
                        C_nnn{m-1}(k,1)=interp1(x1,(C_nn{m-1}),(length(C_nn{m-1})/20)*k,'spline');
                    end
                end
                C_total=[C_nnn{1}' C_nnn{2}' C_nnn{3}' C_nnn{4}'];
                C=C_total/max(abs(C_total));
         
         load('wij')
         load('wjk')
         load('zeta_i')
         load('zeta_k')
         [rol col]=size(wij);
         N_Hidden=col;
         [rol col1]=size(wjk);
         N_Output=col1;

         for j=1:N_Hidden
             yj(j)=logsig((C*wij(:,j))-zeta_i(j));
         end

         for k=1:N_Output
             yk(k)=logsig(yj*wjk(:,k)-zeta_k(k));
         end
         %**********************************************
         %Function Activating***************************
         disp('Showing')
         if yk(1)==max(yk);
             disp('Play')
             play=1;
         elseif yk(2)==max(yk);
             disp('Pause')
             pause0=1;
         elseif yk(3)==max(yk);
             disp('Stop')
             stop=1;
         elseif yk(4)==max(yk);
             disp('Next')
             next=1;
         elseif yk(5)==max(yk);
             disp('Arrange')
             arrange=1;
             suffle=0;
         elseif yk(6)==max(yk);
             disp('Back')
             back=1;
         elseif yk(7)==max(yk);
             disp('Mute')
             mute=1;
         elseif yk(8)==max(yk);
             disp('NoRepeat')
             norepeat=1;
             repeat=0;
             repeatall=0
         elseif yk(8)==max(yk);
             disp('Repeat')   
             repeat=1;
             norepeat=0;
             repeatall=0;
         elseif yk(10)==max(yk);
             disp('RepeatAll')
             repeatall=1;
             repeat=0;
             norepeat=0;
         elseif yk(11)==max(yk);
             disp('Suffle')
             suffle=1;
             arrange=0;
         elseif yk(12)==max(yk);
             disp('Track')
             track=1;
         elseif yk(13)==max(yk);
             disp('VolDown')
             voldown=1;
             volup=0;
         elseif yk(14)==max(yk);
             disp('Volup')
             volup=1;
             voldown=0;
         end
         %**********************************************
         %Case******************************************
         if play==1 && pause0==1
             pause0=0;
             play=0;
         elseif pause0==1
             while pause0==1
                 pause(0.0000001);
             end
         elseif stop==1                    
             if pause0==1
                 break
                 pause==0;
             end
             break
         elseif next==1
              if pause0==1
                 break
              end
              next=0;
             break
         elseif back==1
              if pause0==1
                 break
              end
             sequence=sequence-2
             back=1;
             break;
         elseif track==1
             break;
         end
         %Volup Case************************************
         if volup==1
             if mute==1
                 audio=audio*10000000000;
                 mute=0;
             end
             %Recording*********************************
             record=audiorecorder(Fs,16,1);
                msgbox('Start speaking ......','Record')
                recordblocking(record,6);
                close;
                msgbox('End of Recording ......','Record');
                close;
                InputData = (getaudiodata(record));
                %***********************************
                %Ac Couping******************
                AcCoupingData=InputData-((1/length(InputData))*(sum(InputData)));
                %******************

                %Pre Emphasis****************
                %HPF First order Filter Hamming Window
                Pre_Emphasis=filter([1 -0.95],1,AcCoupingData);
                %****************************

                %Amplitude Normalize*********
                Amplitude_Normalize=(Pre_Emphasis)/(max(abs(Pre_Emphasis)));
                %****************************

                %Endpoint Dectection*********
                N=200;
                for k=1:(length(Amplitude_Normalize)/N) %Absolute Energy 1 Frame/N=200
                a1(:,1)=Amplitude_Normalize(1+(N*(k-1)):N*k);
                a2 = abs(a1(:,1));
                a3 = sum(a2);
                E{k}=a3;
                E_New(k,1)=E{k};
                end
                %Automatic Threshold********
                ini=(mean(E_New)+median(E_New))/4;
                Theshold(1)=ini;
                for j=1:60
                    logic=((E_New-Theshold(j))./(abs(E_New-Theshold(j)))+1).*(1/2);
                    logic1=zeros(1,length(Amplitude_Normalize));

                    for i=1:length(Amplitude_Normalize)/(N)
                        logic1(((i*N)-N)+1:N*i)=logic(i,1); %Fram Seperateing
                    end

                    I = find(logic1);
                    cnt=1;
                    for i=I(1):I(length(I))
                        x_new(cnt)=Amplitude_Normalize(i);
                        cnt=cnt+1;
                    end
                    Theshold(j+1)=Theshold(j)+0.05;
                    l(j)=length(x_new);
                end

                %Threshold-----------------------------------------------------------
                dL=abs(diff(l));
                I=find(dL==max(dL));
                I=I+1;
                opt_th=Theshold(I);
                if length(opt_th)>1
                opt_th=opt_th(1);
                end
                opt_th;

                % ------------------------------------------------------------------------
                k=1;
                for k=1:(length(Amplitude_Normalize)/N)
                   logic_n = (((E{k}-opt_th)/(abs((E{k}-opt_th)))+1)*(1/2));
                   logic_n1{k} = logic_n;
                end

                k=1;
                for k=1:(length(Amplitude_Normalize)/N) %amplify 120 frame/200values to 24000/1values
                    logic_n_new(1+(N*(k-1)):N*k,1)=logic_n1{k}; %Fram Seperateing
                end 

                k=1;
                for k=1:(length(Amplitude_Normalize)-100) %Output
                    outp{k}=Amplitude_Normalize(k,1)*logic_n_new(k,1);
                    outp_new(k,1)=outp{k};
                end

                j1 = find(abs(outp_new)>0);
                outp_new1 = outp_new(j1);

                %****************************
                %Deature Extraction----------------------------------------------------------------------
                if ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))>=0.5
                    for k=1:(floor(length(outp_new1)/256))
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                    end
                elseif ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))<0.5
                    for k=1:((floor(length(outp_new1)/256))-1)
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                end
                end
                %Hamming Window------------------------------------------------------------
                alpha=0.46;
                N=256;
                y=0:N-1;
                Wh=((1-alpha)-(alpha*cos((2*pi*y)/(N-1))));
                Wh_New=reshape(Wh,length(Wh),1);
                %**************
                for k=1:length(b2)
                    for i=1:N
                        sig_pass_hw(i,1)=b2{k}(i,1)*Wh_New(i,1);
                    end
                %|FFT|
                spt_sig{k}=abs(fftshift(fft(sig_pass_hw))); %s[k]
                end
                %--------------------------------------------------------------------------
                %Mel Scale Filterbank------------------------------------------------------
                fmin=300;
                fmax=44100;
                m1 = 1125*log10(1+fmin/700)/log10(exp(1));
                m2 = 1125*log10(1+fmax/700)/log10(exp(1));
                m = linspace(m1,m2,14);
                % h1 = 700*(exp(m1/1125)-1);
                % h2 = 700*(exp(m2/1125)-1);
                % h = linspace(h1,h2,14);
                h3 = 700*(exp(m/1125)-1);
                f = floor((128+1)*(h3)/Fs);
                for m=2:13
                for k=1:128
                    if k<f(m-1)
                        H(m,k)=0;
                    elseif f(m-1)<=k && k<=f(m)
                        H(m,k)=(2*(k-f(m-1)))/((f(m+1)-f(m-1))*(f(m)-f(m-1)));
                    elseif f(m)<=k && k<=f(m+1)
                        H(m,k)=(2*(f(m+1)-k))/((f(m+1)-f(m-1))*(f(m+1)-f(m)));
                    elseif k>f(m+1)
                        H(m,k)=0;
                    end
                end
                end
                %Pass Filter bank*****
                for i=1:length(spt_sig)
                    for m=2:13
                        for k=1:N/2
                            A{m-1,i}(1,k)=spt_sig{i}(k+N/2,1)*H(m,k);
                        end
                    end
                end
                %Log*****
                for i=1:length(spt_sig)
                    for m=2:13
                        S_mel(m-1,i)=log10(sum(A{m-1,i}));
                    end
                end
                %Mel Frequency Cepstral Coefficient***********
                %Discrete Cosine Transform
                for i=1:length(spt_sig)
                    for m=2:13
                        C_n(m-1,i)=dct(S_mel(m-1,i));
                    end
                end
                %--------------------------------------------------------------------------
                %Feature Selection---------------------------------------------------------
                for m=2:13
                  for i=1:length(spt_sig)
                        C_nn{m-1}(i,1)=C_n(m-1,i);
                  end
                end  
                %**************
                %interpolation -- decimation
                for m=2:13
                    x=1:length(C_nn{m-1});
                    x1=x';
                    for k=1:20;
                        C_nnn{m-1}(k,1)=interp1(x1,(C_nn{m-1}),(length(C_nn{m-1})/20)*k,'spline');
                    end
                end
                C_total=[C_nnn{1}' C_nnn{2}' C_nnn{3}' C_nnn{4}'];
                C=C_total/max(abs(C_total));
                
                load('wij2')
                load('wjk2')
                load('zeta_i2')
                load('zeta_k2')
                [rol2 col2]=size(wij2);
                N_Hidden=col2;
                [rol2 col12]=size(wjk2);
                N_Output=col12;
                x2=C;
                for j=1:N_Hidden
                    yj2(j)=logsig((x2*wij2(:,j))-zeta_i2(j));
                end
                for k=1:N_Output
                    yk2(k)=logsig(yj2*wjk2(:,k)-zeta_k2(k));
                end
                
                disp('Showing')
                if yk2(1)==max(yk2);
                    disp('One')
                    one=1;
                elseif yk2(2)==max(yk2);
                    disp('Two')
                    two=1;
                elseif yk2(3)==max(yk2);
                    disp('Three')
                    three=1;
                elseif yk2(4)==max(yk2);
                    disp('Four')
                    four=1;
                elseif yk2(5)==max(yk2);
                    disp('Five')
                    five=1;
                elseif yk2(6)==max(yk2);
                    disp('Six')
                    six=1;
                elseif yk2(7)==max(yk2);
                    disp('Seven')
                    seven=1;
                elseif yk2(8)==max(yk2);
                    disp('Eight')
                    eigth=1;
                elseif yk2(8)==max(yk2);
                    disp('Nine')
                    nine=1;
                elseif yk2(10)==max(yk2);
                    disp('Ten')
                    ten=1;
                end
                
                if one==1
                    audio=audio*1;
                    one=0;
                elseif two==1
                    audio=audio*1.1;
                    two=0;
                elseif three==1
                    audio=audio*1.2;
                    three=0;
                elseif four==1
                    audio=audio*1.3;
                    four=0;
                elseif five==1
                    audio=audio*1.4;
                    five=0
                elseif six==1
                    audio=audio*1.5;
                    six=0;
                elseif seven==1
                    audio=audio*1.6;
                    seven=0;
                elseif eigth==1
                    audio=audio*1.7;
                    eigth=0;
                elseif nine==1
                    audio=audio*1.8;
                    nine=0;
                elseif ten==1 
                    audio=audio*1.9;
                    ten=0;
                end 
                volup=0;
         end
         if voldown==1
             record=audiorecorder(Fs,16,1);
                msgbox('Start speaking ......','Record')
                recordblocking(record,6);
                close;
                msgbox('End of Recording ......','Record');
                close;
                InputData = (getaudiodata(record));
                %***********************************
                %Ac Couping******************
                AcCoupingData=InputData-((1/length(InputData))*(sum(InputData)));
                %******************

                %Pre Emphasis****************
                %HPF First order Filter Hamming Window
                Pre_Emphasis=filter([1 -0.95],1,AcCoupingData);
                %****************************

                %Amplitude Normalize*********
                Amplitude_Normalize=(Pre_Emphasis)/(max(abs(Pre_Emphasis)));
                %****************************

                %Endpoint Dectection*********
                N=200;
                for k=1:(length(Amplitude_Normalize)/N) %Absolute Energy 1 Frame/N=200
                a1(:,1)=Amplitude_Normalize(1+(N*(k-1)):N*k);
                a2 = abs(a1(:,1));
                a3 = sum(a2);
                E{k}=a3;
                E_New(k,1)=E{k};
                end
                %Automatic Threshold********
                ini=(mean(E_New)+median(E_New))/4;
                Theshold(1)=ini;
                for j=1:60
                    logic=((E_New-Theshold(j))./(abs(E_New-Theshold(j)))+1).*(1/2);
                    logic1=zeros(1,length(Amplitude_Normalize));

                    for i=1:length(Amplitude_Normalize)/(N)
                        logic1(((i*N)-N)+1:N*i)=logic(i,1); %Fram Seperateing
                    end

                    I = find(logic1);
                    cnt=1;
                    for i=I(1):I(length(I))
                        x_new(cnt)=Amplitude_Normalize(i);
                        cnt=cnt+1;
                    end
                    Theshold(j+1)=Theshold(j)+0.05;
                    l(j)=length(x_new);
                end

                %Threshold-----------------------------------------------------------
                dL=abs(diff(l));
                I=find(dL==max(dL));
                I=I+1;
                opt_th=Theshold(I);
                if length(opt_th)>1
                opt_th=opt_th(1);
                end
                opt_th;

                % ------------------------------------------------------------------------
                k=1;
                for k=1:(length(Amplitude_Normalize)/N)
                   logic_n = (((E{k}-opt_th)/(abs((E{k}-opt_th)))+1)*(1/2));
                   logic_n1{k} = logic_n;
                end

                k=1;
                for k=1:(length(Amplitude_Normalize)/N) %amplify 120 frame/200values to 24000/1values
                    logic_n_new(1+(N*(k-1)):N*k,1)=logic_n1{k}; %Fram Seperateing
                end 

                k=1;
                for k=1:(length(Amplitude_Normalize)-100) %Output
                    outp{k}=Amplitude_Normalize(k,1)*logic_n_new(k,1);
                    outp_new(k,1)=outp{k};
                end

                j1 = find(abs(outp_new)>0);
                outp_new1 = outp_new(j1);

                %****************************
                %Deature Extraction----------------------------------------------------------------------
                if ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))>=0.5
                    for k=1:(floor(length(outp_new1)/256))
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                    end
                elseif ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))<0.5
                    for k=1:((floor(length(outp_new1)/256))-1)
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                end
                end
                %Hamming Window------------------------------------------------------------
                alpha=0.46;
                N=256;
                y=0:N-1;
                Wh=((1-alpha)-(alpha*cos((2*pi*y)/(N-1))));
                Wh_New=reshape(Wh,length(Wh),1);
                %**************
                for k=1:length(b2)
                    for i=1:N
                        sig_pass_hw(i,1)=b2{k}(i,1)*Wh_New(i,1);
                    end
                %|FFT|
                spt_sig{k}=abs(fftshift(fft(sig_pass_hw))); %s[k]
                end
                %--------------------------------------------------------------------------
                %Mel Scale Filterbank------------------------------------------------------
                fmin=300;
                fmax=44100;
                m1 = 1125*log10(1+fmin/700)/log10(exp(1));
                m2 = 1125*log10(1+fmax/700)/log10(exp(1));
                m = linspace(m1,m2,14);
                % h1 = 700*(exp(m1/1125)-1);
                % h2 = 700*(exp(m2/1125)-1);
                % h = linspace(h1,h2,14);
                h3 = 700*(exp(m/1125)-1);
                f = floor((128+1)*(h3)/Fs);
                for m=2:13
                for k=1:128
                    if k<f(m-1)
                        H(m,k)=0;
                    elseif f(m-1)<=k && k<=f(m)
                        H(m,k)=(2*(k-f(m-1)))/((f(m+1)-f(m-1))*(f(m)-f(m-1)));
                    elseif f(m)<=k && k<=f(m+1)
                        H(m,k)=(2*(f(m+1)-k))/((f(m+1)-f(m-1))*(f(m+1)-f(m)));
                    elseif k>f(m+1)
                        H(m,k)=0;
                    end
                end
                end
                %Pass Filter bank*****
                for i=1:length(spt_sig)
                    for m=2:13
                        for k=1:N/2
                            A{m-1,i}(1,k)=spt_sig{i}(k+N/2,1)*H(m,k);
                        end
                    end
                end
                %Log*****
                for i=1:length(spt_sig)
                    for m=2:13
                        S_mel(m-1,i)=log10(sum(A{m-1,i}));
                    end
                end
                %Mel Frequency Cepstral Coefficient***********
                %Discrete Cosine Transform
                for i=1:length(spt_sig)
                    for m=2:13
                        C_n(m-1,i)=dct(S_mel(m-1,i));
                    end
                end
                %--------------------------------------------------------------------------
                %Feature Selection---------------------------------------------------------
                for m=2:13
                  for i=1:length(spt_sig)
                        C_nn{m-1}(i,1)=C_n(m-1,i);
                  end
                end  
                %**************
                %interpolation -- decimation
                for m=2:13
                    x=1:length(C_nn{m-1});
                    x1=x';
                    for k=1:20;
                        C_nnn{m-1}(k,1)=interp1(x1,(C_nn{m-1}),(length(C_nn{m-1})/20)*k,'spline');
                    end
                end
                C_total=[C_nnn{1}' C_nnn{2}' C_nnn{3}' C_nnn{4}'];
                C=C_total/max(abs(C_total));
                
                load('wij2')
                load('wjk2')
                load('zeta_i2')
                load('zeta_k2')
                [rol2 col2]=size(wij2);
                N_Hidden=col2;
                [rol2 col12]=size(wjk2);
                N_Output=col12;
                x2=C;
                for j=1:N_Hidden
                    yj2(j)=logsig((x2*wij2(:,j))-zeta_i2(j));
                end
                for k=1:N_Output
                    yk2(k)=logsig(yj2*wjk2(:,k)-zeta_k2(k));
                end
                
                disp('Showing')
                if yk2(1)==max(yk2);
                    disp('One')
                    one=1;
                elseif yk2(2)==max(yk2);
                    disp('Two')
                    two=1;
                elseif yk2(3)==max(yk2);
                    disp('Three')
                    three=1;
                elseif yk2(4)==max(yk2);
                    disp('Four')
                    four=1;
                elseif yk2(5)==max(yk2);
                    disp('Five')
                    five=1;
                elseif yk2(6)==max(yk2);
                    disp('Six')
                    six=1;
                elseif yk2(7)==max(yk2);
                    disp('Seven')
                    seven=1;
                elseif yk2(8)==max(yk2);
                    disp('Eight')
                    eigth=1;
                elseif yk2(8)==max(yk2);
                    disp('Nine')
                    nine=1;
                elseif yk2(10)==max(yk2);
                    disp('Ten')
                    ten=1;
                end
                
                if one==1
                    audio=audio*0.9;
                    one=0;
                elseif two==1
                    audio=audio*0.8;
                    two=0;
                elseif three==1
                    audio=audio*0.7;
                    three=0;
                elseif four==1
                    audio=audio*0.6;
                    four=0;
                elseif five==1
                    audio=audio*0.5;
                    five=0;
                elseif six==1
                     audio=audio*0.4;
                     six=0;
                elseif seven==1
                     audio=audio*0.3;
                     seven=0;
                elseif eigth==1
                     audio=audio*0.2;
                     eigth=0;
                elseif nine==1
                     audio=audio*0.1;
                     nine=0;
                elseif ten==1 
                     audio=audio*0.09;
                     ten=0;
                end 
         end
         end
         %**********************************************
            audio = step(hmfr);
            step(hap, audio);
            pause(0.001);
      end
         %**********************************
      sequenceold=sequence;
      if stop==1
          break
          stop==0
      end
      
      if track==1
          record=audiorecorder(Fs,16,1);
                msgbox('Start speaking ......','Record')
                recordblocking(record,6);
                close;
                msgbox('End of Recording ......','Record');
                close;
                InputData = (getaudiodata(record));
                %***********************************
                %Ac Couping******************
                AcCoupingData=InputData-((1/length(InputData))*(sum(InputData)));
                %******************

                %Pre Emphasis****************
                %HPF First order Filter Hamming Window
                Pre_Emphasis=filter([1 -0.95],1,AcCoupingData);
                %****************************

                %Amplitude Normalize*********
                Amplitude_Normalize=(Pre_Emphasis)/(max(abs(Pre_Emphasis)));
                %****************************

                %Endpoint Dectection*********
                N=200;
                for k=1:(length(Amplitude_Normalize)/N) %Absolute Energy 1 Frame/N=200
                a1(:,1)=Amplitude_Normalize(1+(N*(k-1)):N*k);
                a2 = abs(a1(:,1));
                a3 = sum(a2);
                E{k}=a3;
                E_New(k,1)=E{k};
                end
                %Automatic Threshold********
                ini=(mean(E_New)+median(E_New))/4;
                Theshold(1)=ini;
                for j=1:60
                    logic=((E_New-Theshold(j))./(abs(E_New-Theshold(j)))+1).*(1/2);
                    logic1=zeros(1,length(Amplitude_Normalize));

                    for i=1:length(Amplitude_Normalize)/(N)
                        logic1(((i*N)-N)+1:N*i)=logic(i,1); %Fram Seperateing
                    end

                    I = find(logic1);
                    cnt=1;
                    for i=I(1):I(length(I))
                        x_new(cnt)=Amplitude_Normalize(i);
                        cnt=cnt+1;
                    end
                    Theshold(j+1)=Theshold(j)+0.05;
                    l(j)=length(x_new);
                end

                %Threshold-----------------------------------------------------------
                dL=abs(diff(l));
                I=find(dL==max(dL));
                I=I+1;
                opt_th=Theshold(I);
                if length(opt_th)>1
                opt_th=opt_th(1);
                end
                opt_th;

                % ------------------------------------------------------------------------
                k=1;
                for k=1:(length(Amplitude_Normalize)/N)
                   logic_n = (((E{k}-opt_th)/(abs((E{k}-opt_th)))+1)*(1/2));
                   logic_n1{k} = logic_n;
                end

                k=1;
                for k=1:(length(Amplitude_Normalize)/N) %amplify 120 frame/200values to 24000/1values
                    logic_n_new(1+(N*(k-1)):N*k,1)=logic_n1{k}; %Fram Seperateing
                end 

                k=1;
                for k=1:(length(Amplitude_Normalize)-100) %Output
                    outp{k}=Amplitude_Normalize(k,1)*logic_n_new(k,1);
                    outp_new(k,1)=outp{k};
                end

                j1 = find(abs(outp_new)>0);
                outp_new1 = outp_new(j1);

                %****************************
                %Deature Extraction----------------------------------------------------------------------
                if ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))>=0.5
                    for k=1:(floor(length(outp_new1)/256))
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                    end
                elseif ((length(outp_new1)/256)-(floor(length(outp_new1)/256)))<0.5
                    for k=1:((floor(length(outp_new1)/256))-1)
                        b1(:,1)=outp_new1(1+(256*(k-1)):256*k);
                        b2{(2*k)-1}=b1(:,1);
                        b3(:,1)= outp_new1(128+(256*(k-1)):((256*k)+128)-1);   
                        b2{2*k}=b3(:,1);
                end
                end
                %Hamming Window------------------------------------------------------------
                alpha=0.46;
                N=256;
                y=0:N-1;
                Wh=((1-alpha)-(alpha*cos((2*pi*y)/(N-1))));
                Wh_New=reshape(Wh,length(Wh),1);
                %**************
                for k=1:length(b2)
                    for i=1:N
                        sig_pass_hw(i,1)=b2{k}(i,1)*Wh_New(i,1);
                    end
                %|FFT|
                spt_sig{k}=abs(fftshift(fft(sig_pass_hw))); %s[k]
                end
                %--------------------------------------------------------------------------
                %Mel Scale Filterbank------------------------------------------------------
                fmin=300;
                fmax=44100;
                m1 = 1125*log10(1+fmin/700)/log10(exp(1));
                m2 = 1125*log10(1+fmax/700)/log10(exp(1));
                m = linspace(m1,m2,14);
                % h1 = 700*(exp(m1/1125)-1);
                % h2 = 700*(exp(m2/1125)-1);
                % h = linspace(h1,h2,14);
                h3 = 700*(exp(m/1125)-1);
                f = floor((128+1)*(h3)/Fs);
                for m=2:13
                for k=1:128
                    if k<f(m-1)
                        H(m,k)=0;
                    elseif f(m-1)<=k && k<=f(m)
                        H(m,k)=(2*(k-f(m-1)))/((f(m+1)-f(m-1))*(f(m)-f(m-1)));
                    elseif f(m)<=k && k<=f(m+1)
                        H(m,k)=(2*(f(m+1)-k))/((f(m+1)-f(m-1))*(f(m+1)-f(m)));
                    elseif k>f(m+1)
                        H(m,k)=0;
                    end
                end
                end
                %Pass Filter bank*****
                for i=1:length(spt_sig)
                    for m=2:13
                        for k=1:N/2
                            A{m-1,i}(1,k)=spt_sig{i}(k+N/2,1)*H(m,k);
                        end
                    end
                end
                %Log*****
                for i=1:length(spt_sig)
                    for m=2:13
                        S_mel(m-1,i)=log10(sum(A{m-1,i}));
                    end
                end
                %Mel Frequency Cepstral Coefficient***********
                %Discrete Cosine Transform
                for i=1:length(spt_sig)
                    for m=2:13
                        C_n(m-1,i)=dct(S_mel(m-1,i));
                    end
                end
                %--------------------------------------------------------------------------
                %Feature Selection---------------------------------------------------------
                for m=2:13
                  for i=1:length(spt_sig)
                        C_nn{m-1}(i,1)=C_n(m-1,i);
                  end
                end  
                %**************
                %interpolation -- decimation
                for m=2:13
                    x=1:length(C_nn{m-1});
                    x1=x';
                    for k=1:20;
                        C_nnn{m-1}(k,1)=interp1(x1,(C_nn{m-1}),(length(C_nn{m-1})/20)*k,'spline');
                    end
                end
                C_total=[C_nnn{1}' C_nnn{2}' C_nnn{3}' C_nnn{4}'];
                C=C_total/max(abs(C_total));
                
                load('wij2')
                load('wjk2')
                load('zeta_i2')
                load('zeta_k2')
                [rol2 col2]=size(wij2);
                N_Hidden=col2;
                [rol2 col12]=size(wjk2);
                N_Output=col12;
                x2=C;
                for j=1:N_Hidden
                    yj2(j)=logsig((x2*wij2(:,j))-zeta_i2(j));
                end
                for k=1:N_Output
                    yk2(k)=logsig(yj2*wjk2(:,k)-zeta_k2(k));
                end
                
                disp('Showing')
                if yk2(1)==max(yk2);
                    disp('One')
                    one=1;
                elseif yk2(2)==max(yk2);
                    disp('Two')
                    two=1;
                elseif yk2(3)==max(yk2);
                    disp('Three')
                    three=1;
                elseif yk2(4)==max(yk2);
                    disp('Four')
                    four=1;
                elseif yk2(5)==max(yk2);
                    disp('Five')
                    five=1;
                elseif yk2(6)==max(yk2);
                    disp('Six')
                    six=1;
                elseif yk2(7)==max(yk2);
                    disp('Seven')
                    seven=1;
                elseif yk2(8)==max(yk2);
                    disp('Eight')
                    eigth=1;
                elseif yk2(8)==max(yk2);
                    disp('Nine')
                    nine=1;
                elseif yk2(10)==max(yk2);
                    disp('Ten')
                    ten=1;
                end
                
          if one==1
              sequence==1;
              one=0;
          elseif two==1
              sequence=2;
              two=0;
          elseif three==1
              sequence=3;
              three=0;
          elseif four==1
              sequence=4;
              four=0;
          elseif five==1
              sequence=5;
              five=0;
          elseif six==1
              sequence=6;
              six=0;
          elseif seven==1
              sequence=7;
              seven=0;
          elseif eigth==1
              sequence=8;
              eigth=0;
          elseif nine==1
              sequence=9;
              nine=0;
          elseif ten==1 
              sequence=10;
              ten=0;
          end
          track=0;
      
      elseif arrange==1
          if repeat==1
              sequence=sequence;
          elseif repeat==0
              sequence=sequence+1;
          end
          if sequence<length(file)
            sequence=length(file);
          elseif sequence>length(file)
                if norepeat==1
                     break;
                elseif repeatall==1
                    sequence=sequence0;
                end
          end
      back=0;
      elseif suffle==1
          sequence=rand(length(file));
          if repeat==1
              sequence=sequenceold   ;   
          end
            back=0;
      
      elseif suffle==1 && back==1;
          sequence=sequenceold;
          back==0;
      end
 end
     %*********************************************
