%% 3. training accuracy

diabetes_training = readtable('diabetes-training.csv');

X_train = diabetes_training(:, 1:end-1);
Y_real_train = table2array(diabetes_training(:, end)); 

Y_pred_train = trainedModel.predictFcn(X_train);

correct_predictions = sum(Y_pred_train == Y_real_train);
total_samples = length(Y_real_train);
accuracy_train = (correct_predictions / total_samples) * 100;

fprintf('Training Accuracy (Calculated): %.2f%%\n', accuracy_train);

%% 4. test accuracy

diabetes_validation = readtable('diabetes-validation.csv');

X_test = diabetes_validation(:, 1:end-1);
Y_real_test = table2array(diabetes_validation(:, end)); 

Y_pred_test = trainedModel.predictFcn(X_test);

correct_predictions_test = sum(Y_pred_test == Y_real_test);
total_samples_test = length(Y_real_test);
accuracy_test = (correct_predictions_test / total_samples_test) * 100;

fprintf('Test Accuracy (Calculated): %.2f%%\n', accuracy_test);