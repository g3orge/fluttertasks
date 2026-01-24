void main() {
  final Form form = Form();
  
  final TextField nameField = TextField('name');
  nameField.addValidator(RequiredValidator('Имя обязательно'));
  nameField.addValidator(MinLengthValidator(3, 'Имя должно быть минимум 3 символа'));
  
  final EmailField emailField = EmailField('email');
  emailField.addValidator(RequiredValidator('Email обязателен'));
  emailField.addValidator(PatternValidator(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$', 'Неверный формат email'));
  
  final NumberField ageField = NumberField('age');
  ageField.addValidator(RequiredValidator('Возраст обязателен'));
  ageField.addValidator(CustomValidator((value) {
    final int? age = int.tryParse(value ?? '');
    if (age == null || age < 18) {
      return 'Возраст должен быть не менее 18 лет';
    }
    return null;
  }));
  
  form.addField(nameField);
  form.addField(emailField);
  form.addField(ageField);
  
  nameField.value = 'oleg';
  emailField.value = 'ivan@example.com';
  ageField.value = '10';
  
  final bool isValid = form.validate();
  print('Форма валидна: $isValid');
  
  if (!isValid) {
    final Map<String, List<String>> errors = form.getErrors();
    for (final MapEntry<String, List<String>> entry in errors.entries) {
      print('${entry.key}: ${entry.value.join(', ')}');
    }
  }
}

abstract class FormField {
  final String name;
  String? value;
  final List<Validator> validators = [];
  
  FormField(this.name);
  
  void addValidator(Validator validator) {
    validators.add(validator);
  }
  
  List<String> validate() {
    final List<String> errors = [];
    
    for (final Validator validator in validators) {
      final String? error = validator.validate(value);
      if (error != null) {
        errors.add(error);
      }
    }
    
    return errors;
  }
}

class TextField extends FormField {
  TextField(super.name);
}

class EmailField extends FormField {
  EmailField(super.name);
}

class NumberField extends FormField {
  NumberField(super.name);
}

abstract class Validator {
  String? validate(String? value);
}

class RequiredValidator extends Validator {
  final String message;
  
  RequiredValidator(this.message);
  
  @override
  String? validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return message;
    }
    return null;
  }
}

class MinLengthValidator extends Validator {
  final int minLength;
  final String message;
  
  MinLengthValidator(this.minLength, this.message);
  
  @override
  String? validate(String? value) {
    if (value != null && value.length < minLength) {
      return message;
    }
    return null;
  }
}

class PatternValidator extends Validator {
  final String pattern;
  final String message;
  
  PatternValidator(this.pattern, this.message);
  
  @override
  String? validate(String? value) {
    if (value != null && !RegExp(pattern).hasMatch(value)) {
      return message;
    }
    return null;
  }
}

class CustomValidator extends Validator {
  final String? Function(String?) validatorFunction;
  
  CustomValidator(this.validatorFunction);
  
  @override
  String? validate(String? value) {
    return validatorFunction(value);
  }
}

class Form {
  final List<FormField> fields = [];
  
  void addField(FormField field) {
    fields.add(field);
  }
  
  bool validate() {
    bool isValid = true;
    
    for (final FormField field in fields) {
      final List<String> errors = field.validate();
      if (errors.isNotEmpty) {
        isValid = false;
      }
    }
    
    return isValid;
  }
  
  Map<String, List<String>> getErrors() {
    final Map<String, List<String>> errors = {};
    
    for (final FormField field in fields) {
      final List<String> fieldErrors = field.validate();
      if (fieldErrors.isNotEmpty) {
        errors[field.name] = fieldErrors;
      }
    }
    
    return errors;
  }
}
