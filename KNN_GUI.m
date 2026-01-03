function varargout = KNN_GUI(varargin)
% KNN_GUI MATLAB code for KNN_GUI.fig
%      KNN_GUI, by itself, creates a new KNN_GUI or raises the existing
%      singleton*.
%
%      H = KNN_GUI returns the handle to a new KNN_GUI or the handle to
%      the existing singleton*.
%
%      KNN_GUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in KNN_GUI.M with the given input arguments.
%
%      KNN_GUI('Property','Value',...) creates a new KNN_GUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before KNN_GUI_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to KNN_GUI_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help KNN_GUI

% Last Modified by GUIDE v2.5 29-May-2023 19:14:15

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @KNN_GUI_OpeningFcn, ...
                   'gui_OutputFcn',  @KNN_GUI_OutputFcn, ...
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


% --- Executes just before KNN_GUI is made visible.
function KNN_GUI_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to KNN_GUI (see VARARGIN)

% Choose default command line output for KNN_GUI
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes KNN_GUI wait for user response (see UIRESUME)
% uiwait(handles.figure1);

%Data Selection
a=readtable ('diabetes2.csv');
assignin('base' ,'a',a);
%splet the data
P=0.2;
cv=cvpartition(size(a,1),'HoldOut',P);
data_train=a(cv.training,:);
data_test=a(cv.test,:);
x_train=data_train(:,1:8);
y_train=data_train(:,9);
x_test=data_test(:,1:8);
y_test=data_test(:,9);

%standarization of Data
x_train=normalize(x_train);
x_train=table2array(x_train);
x_test=normalize(x_test);
x_test=table2array(x_test);
y_train=table2array(y_train);
y_test=table2array(y_test);

assignin('base' ,'cv',cv);
assignin('base' ,'x_train',x_train);
assignin('base' ,'y_train',y_train);
assignin('base' ,'x_test',x_test);
assignin('base' ,'y_test',y_test);
assignin('base' ,'data_train',data_train)
assignin('base' ,'data_test',data_test)
assignin('base' , 'doesModelLearn' , 0);
assignin('base' , 'baseAttribute' , 1);
assignin('base' , 'userInput' , 0);

% --- Outputs from this function are returned to the command line.
function varargout = KNN_GUI_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function pregnancies_et_Callback(hObject, eventdata, handles)
% hObject    handle to pregnancies_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of pregnancies_et as text
%        str2double(get(hObject,'String')) returns contents of pregnancies_et as a double


% --- Executes during object creation, after setting all properties.
function pregnancies_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to pregnancies_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function glucose_et_Callback(hObject, eventdata, handles)
% hObject    handle to glucose_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of glucose_et as text
%        str2double(get(hObject,'String')) returns contents of glucose_et as a double


% --- Executes during object creation, after setting all properties.
function glucose_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to glucose_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function bloodPressure_et_Callback(hObject, eventdata, handles)
% hObject    handle to bloodPressure_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of bloodPressure_et as text
%        str2double(get(hObject,'String')) returns contents of bloodPressure_et as a double


% --- Executes during object creation, after setting all properties.
function bloodPressure_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to bloodPressure_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function skinThickness_et_Callback(hObject, eventdata, handles)
% hObject    handle to skinThickness_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of skinThickness_et as text
%        str2double(get(hObject,'String')) returns contents of skinThickness_et as a double


% --- Executes during object creation, after setting all properties.
function skinThickness_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to skinThickness_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function insulin_et_Callback(hObject, eventdata, handles)
% hObject    handle to insulin_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of insulin_et as text
%        str2double(get(hObject,'String')) returns contents of insulin_et as a double


% --- Executes during object creation, after setting all properties.
function insulin_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to insulin_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function bmi_et_Callback(hObject, eventdata, handles)
% hObject    handle to bmi_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of bmi_et as text
%        str2double(get(hObject,'String')) returns contents of bmi_et as a double


% --- Executes during object creation, after setting all properties.
function bmi_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to bmi_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function dpf_et_Callback(hObject, eventdata, handles)
% hObject    handle to dpf_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of dpf_et as text
%        str2double(get(hObject,'String')) returns contents of dpf_et as a double


% --- Executes during object creation, after setting all properties.
function dpf_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to dpf_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function age_et_Callback(hObject, eventdata, handles)
% hObject    handle to age_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of age_et as text
%        str2double(get(hObject,'String')) returns contents of age_et as a double


% --- Executes during object creation, after setting all properties.
function age_et_CreateFcn(hObject, eventdata, handles)
% hObject    handle to age_et (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in res_btn.
function res_btn_Callback(hObject, eventdata, handles)
% hObject    handle to res_btn (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
isLearned = evalin('base',"doesModelLearn");
if isLearned==false
    msgbox('The model need to learn first ', 'Alert', 'warn');
else
    pregnancies=str2double(get(handles.pregnancies_et,'String'));
    glucose=str2double(get(handles.glucose_et,'String'));
    bloodPressure=str2double(get(handles.bloodPressure_et,'String'));
    skinThickness=str2double(get(handles.skinThickness_et,'String'));
    insulin=str2double(get(handles.insulin_et,'String'));
    bmi=str2double(get(handles.bmi_et,'String'));
    dpf=str2double(get(handles.dpf_et,'String'));
    age=str2double(get(handles.age_et,'String'));
    userInput=[pregnancies,glucose,bloodPressure,skinThickness,insulin,bmi,dpf,age] ;
    knnModel=evalin('base','MdI');
    predictedLabel = predict(knnModel, userInput);
    if predictedLabel ==0
         msgbox("you don't have any disease , don't wory ", 'You Result' );
    else
        msgbox("you havee higt propapility that you are ill and have disease ", 'You Result','warn' );
    end
    assignin('base','userInput',userInput);
    
end


% --- Executes on button press in train_btn.
function train_btn_Callback(hObject, eventdata, handles)
% hObject    handle to train_btn (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
;
x_train=evalin('base','x_train');
y_train=evalin('base','y_train');
x_test=evalin('base','x_test');
y_test=evalin('base','y_test');
%KNN
MdI=fitcknn(x_train,y_train,'NumNeighbors' , 5);
y_predict=predict(MdI,x_test);
assignin('base' ,'MdI',MdI);
assignin('base' ,'y_predict',y_predict);

%result
result=confusionmat(y_test,y_predict)
accuracy=((result(1,1)+result(2,2)))*100/(result(1,1)+result(2,2)+result(1,2)+result(2,1));
assignin('base' ,'result',result);
assignin('base' ,'accuracy',accuracy);
hold off
figure;
	confusionchart(y_test,y_predict);
    %title('accuracy %s' + accuracy);


fprintf('accuracy %d \n ' , accuracy);

assignin('base' , 'doesModelLearn' , 1);






% --- Executes on button press in plot_btn.
function plot_btn_Callback(hObject, eventdata, handles)
% hObject    handle to plot_btn (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Set the size and colors for the dots
dotSize = 10;
correctColor = 'r';
incorrectColor = 'g';
x_train=evalin('base','x_train');
y_train=evalin('base','y_train');
%data_train=evalin('base','data_train');
baseAttribute=evalin('base','baseAttribute');
y_acess=x_train(:,baseAttribute);
% Plot the dots   
figure;
hold on;
for i = 1:length(y_train)
    if y_train(i) == 1
        color = correctColor;
    else
        color = incorrectColor;
    end
    scatter(i, y_acess(i), dotSize, color, 'filled');
end
hold off;

% Set plot properties
xlabel('Patients');
ylabel('Pregnancies');
switch baseAttribute
    case 1
       ylabel('Pregnancies');
    case 2
      ylabel('Glucose');
    case 3
        ylabel('Blood Pressure');
    case 4
       ylabel('Skin Thickness');
    case 5
        ylabel('Insulin');
    case 6
        ylabel('BMI');
    case 7
        ylabel('Diabetes Pedigree Function');
    case 8
        ylabel('Age');
    otherwise
        ylabel('Pregnancies');
end
title('Dot Plot for k-Nearest Neighbors','FontSize' , 16);


% --- Executes on button press in plotResult_btn.
function plotResult_btn_Callback(hObject, eventdata, handles)
% hObject    handle to plotResult_btn (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

userInput=evalin('base','userInput');
if userInput==0
     msgbox('You have to enter all data and test it first ', 'Alert', 'warn');
else
    dotSize = 10;
    correctColor = 'r';
    incorrectColor = 'g';
    x_train=evalin('base','x_train');
    y_train=evalin('base','y_train');
    %data_train=evalin('base','data_train');
    baseAttribute=evalin('base','baseAttribute');
    y_acess=x_train(:,baseAttribute);
    % Plot the dots   
    figure;
    hold on;
    for i = 1:length(y_train)
        if y_train(i) == 1
            color = correctColor;
        else
            color = incorrectColor;
        end
        scatter(i, y_acess(i), dotSize, color, 'filled');
    end


    % Set plot properties
    xlabel('Patients');
    switch baseAttribute
        case 1
           xlabel('Patients');
        case 2
          xlabel('Glucose');
        case 3
            xlabel('Blood Pressure');
        case 4
            xlabel('Skin Thickness');
        case 5
            xlabel('Insulin');
        case 6
            xlabel('BMI');
        case 7
            xlabel('Diabetes Pedigree Function');
        case 8
            xlabel('Age');
        otherwise
            xlabel('Patients');
    end
    knnModel=evalin('base','MdI');
    predictedLabel = predict(knnModel, userInput);
    dotSize = 150;
    if predictedLabel ==0
        scatter(800, userInput(baseAttribute), dotSize, 'pg', 'filled')
        title('Healthy','FontSize' , 16)
        text(785,userInput(baseAttribute),"   " , "EdgeColor" , 'g' , 'LineWidth' , 0.2)

    else
       scatter(800, userInput(baseAttribute), dotSize, 'pr', 'filled');
       title('Inflicted','FontSize' , 16)
       text(785,userInput(baseAttribute),"   " , "EdgeColor" , 'r' , 'LineWidth' , 0.2)

    end
    

    hold off;  
end


% --- Executes on selection change in Mypopupmenu.
function Mypopupmenu_Callback(hObject, eventdata, handles)
% hObject    handle to Mypopupmenu (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
 baseAttribute =get(hObject,'Value');
 
 assignin('base','baseAttribute',baseAttribute);
% Hints: contents = cellstr(get(hObject,'String')) returns Mypopupmenu contents as cell array
%        contents{get(hObject,'Value')} returns selected item from Mypopupmenu


% --- Executes during object creation, after setting all properties.
function Mypopupmenu_CreateFcn(hObject, eventdata, handles)
% hObject    handle to Mypopupmenu (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end
