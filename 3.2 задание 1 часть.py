email = " USER@DOMAIN.COM " #сырой mail
cleaned_email = email.strip() #mail с убранными пробелами
normalized_email = cleaned_email.lower() #mail с убранными пробелами и нижним регистром
print(normalized_email)
devided_email = normalized_email.replace("@", " ") #разделение mail'a на user и domain.com
print(devided_email)
user = "user"
domain = "domain.com"
user_domain = f"User: {user}, Domain: {domain}" #f-строка с информацией о юзере и домене
print(user_domain)